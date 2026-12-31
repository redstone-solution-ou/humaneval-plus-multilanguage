source ./solution.sh

# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 got
  # The sentinel "x" keeps the trailing newlines of the output.
  got=$(fix_spaces "$text"; printf x)
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got output %q, expected %q\n' "$c" "$got" "$expected"$'\n'
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Example' $'Example'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'Mudasir Hanif ' $'Mudasir_Hanif_'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'Yellow Yellow  Dirty  Fellow' $'Yellow_Yellow__Dirty__Fellow'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'Exa   mple' $'Exa-mple'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'   Exa 1 2 2 mple' $'-Exa_1_2_2_mple'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'Hello,   world!' $'Hello,-world!'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'happy 123' $'happy_123'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'Hey    there!' $'Hey-there!'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'  spaces  every  where  ' $'__spaces__every__where__'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'NoSpacesHere' $'NoSpacesHere'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'This is  a  test' $'This_is__a__test'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'Testing     1  2   3' $'Testing-1__2-3'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'Hello World' $'Hello_World'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'Hello   World' $'Hello-World'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'   Hello World' $'-Hello_World'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'This is  a  tesst' $'This_is__a__tesst'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'This is  a  tes' $'This_is__a__tes'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'This is  a This is  a  tes test' $'This_is__a_This_is__a__tes_test'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'Hello r  World' $'Hello_r__World'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'This is  a Hello r  World tsesst' $'This_is__a_Hello_r__World_tsesst'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'This is  a This is  a  tes test  spaceNoSpacesHere ' $'This_is__a_This_is__a__tes_test__spaceNoSpacesHere_'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'Thish is  a  tesst' $'Thish_is__a__tesst'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'HelloNoSpacesHere,   world!' $'HelloNoSpacesHere,-world!'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'Hey   e there!' $'Hey-e_there!'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'happy 123  spaces  every  where  ' $'happy_123__spaces__every__where__'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'  spaces  eveThis is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'Hello r  Word' $'Hello_r__Word'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'This is  a sst' $'This_is__a_sst'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r  WorldHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r__WorldHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'  spaces  eveery  where  ' $'__spaces__eveery__where__'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'happy1233' $'happy1233'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHeNoSpacesHerello r  WorldHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHeNoSpacesHerello_r__WorldHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'happy 123 p spaces  every  where  ' $'happy_123_p_spaces__every__where__'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'  spaces  eveThis is  a This This is  a This is  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'Thish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttesst' $'Thish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttesst'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'Helleo World' $'Helleo_World'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'happyw 123 p spacees  every  where  ' $'happyw_123_p_spacees__every__where__'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'Thish is  a  tesHey    there!st' $'Thish_is__a__tesHey-there!st'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'happyw 123 p spacees  This is  a sstevery  wher  ' $'happyw_123_p_spacees__This_is__a_sstevery__wher__'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'  spaces  every  w here  ' $'__spaces__every__w_here__'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'Th is is  a This is  a  tes test' $'Th_is_is__a_This_is__a__tes_test'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'This is   a This is  a  tes test  spacoeNoSpacesHere ' $'This_is-a_This_is__a__tes_test__spacoeNoSpacesHere_'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'  spaces  eveThis is  a This  This is  a This is happy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This__This_is__a_This_is_happy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'Thihappyw 123 p spacees  This is  a sstevery  wher  s is  a Hello r  Woreld tsesst' $'Thihappyw_123_p_spacees__This_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHtry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHtry__where__'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'happThis is  a  tessty' $'happThis_is__a__tessty'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes test' $'This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_test'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'This is Thish is  a  tesHey    there!st a This is  a  tes test  spaceNoSpacesHere ' $'This_is_Thish_is__a__tesHey-there!st_a_This_is__a__tes_test__spaceNoSpacesHere_'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'Thish is  asst' $'Thish_is__asst'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'  spaces  everThis is  a This is  a  tes testy  where  ' $'__spaces__everThis_is__a_This_is__a__tes_testy__where__'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'This is  This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes testa  tes' $'This_is__This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_testa__tes'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'  spaces  eveThis tis  a This This is  a This is  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ' $'__spaces__eveThis_tis__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $' happyw 123 p spacees  every  where  ' $'_happyw_123_p_spacees__every__where__'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'happyw 123 p spacees  This is  a sstevery  whser  ' $'happyw_123_p_spacees__This_is__a_sstevery__whser__'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'haappy1233' $'haappy1233'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'Testing   Hey   e there!  1  2   3' $'Testing-Hey-e_there!__1__2-3'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'Hello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where   Word' $'Hello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where-Word'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'Testing   s  1  2   3' $'Testing-s__1__2-3'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'Th is is  a This is  a  tes teHello,   world!st' $'Th_is_is__a_This_is__a__tes_teHello,-world!st'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'' $''
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'ThThis is  a Hello r  World tsesstis is  a sst' $'ThThis_is__a_Hello_r__World_tsesstis_is__a_sst'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'This is  This is  a T  spaces  eveThisThh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes testa  tes' $'This_is__This_is__a_T__spaces__eveThisThh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_testa__tes'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'This is  sst' $'This_is__sst'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'NoSere' $'NoSere'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'ThTthis is  a Hello r  World tsesstis is  a sst' $'ThTthis_is__a_Hello_r__World_tsesstis_is__a_sst'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'This is  a This is  a  tes test  spaceNioSpacesHere ' $'This_is__a_This_is__a__tes_test__spaceNioSpacesHere_'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'This iis  a sst' $'This_iis__a_sst'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'Thihappyw 123 p spacees  Thi s is  a sstevery  wher  s is  a Hello r  Woreld tsesst' $'Thihappyw_123_p_spacees__Thi_s_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'This is  a This istest' $'This_is__a_This_istest'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  ' $'Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'Hello r  Worlld' $'Hello_r__Worlld'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'Testing This is  a sst  e there!  1  2   3' $'Testing_This_is__a_sst__e_there!__1__2-3'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'ere!st' $'ere!st'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'This is  a This is  a  t  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  est' $'This_is__a_This_is__a__t__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__est'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'Hhappy 123 p spaces  every  where  ello r  Word' $'Hhappy_123_p_spaces__every__where__ello_r__Word'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'He  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  llo,   wod!' $'He__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__llo,-wod!'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'rCMrcvK' $'rCMrcvK'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'This sis  a  tes' $'This_sis__a__tes'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testr  where  ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testr__where__'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'  spaThis  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ' $'__spaThis__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'Th is is  a This is  aHey   e there!  tes test' $'Th_is_is__a_This_is__aHey-e_there!__tes_test'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'Thish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  is  a  tesHey    there!st' $'Thish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__is__a__tesHey-there!st'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'Hello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word' $'Hello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'Th is is  a This is  a  tes teTHello,   world!st' $'Th_is_is__a_This_is__a__tes_teTHello,-world!st'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'ThTthis sis  a Hello r ' $'ThTthis_sis__a_Hello_r_'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'Thihappyw 123 p  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHtry  where   spacees  This is  a sstevery  wher  s is  a Hello r  Woreld tsesst' $'Thihappyw_123_p__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHtry__where-spacees__This_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'  spaces  everThis is  a This is  a  tes tThish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  is  a  tesHey    there!stesty where  ' $'__spaces__everThis_is__a_This_is__a__tes_tThish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__is__a__tesHey-there!stesty_where__'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'NoSer' $'NoSer'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'Thish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  ishappy 123 p spaces  every  where    a  tesHey    there!st' $'Thish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__ishappy_123_p_spaces__every__where-a__tesHey-there!st'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'Hello rr  Word' $'Hello_rr__Word'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'Hello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word' $'Hello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'HeThis is  a This istestlWlo World' $'HeThis_is__a_This_istestlWlo_World'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'NoS' $'NoS'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'Testing   Hey   e there!  1  2 This is  a This is  a  tes test  spaceNoSpacesHere   3' $'Testing-Hey-e_there!__1__2_This_is__a_This_is__a__tes_test__spaceNoSpacesHere-3'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where ' $'__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where_'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'NSooSerre' $'NSooSerre'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'Hello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World happy 12Testing   s  1  2   33  spaces  every  where  tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word' $'Hello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_happy_12Testing-s__1__2-33__spaces__every__where__tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'This is  This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tesHello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word testry  where  his is  a  tes testa  tes' $'This_is__This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tesHello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word_testry__where__his_is__a__tes_testa__tes'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'Helo r  Worlld' $'Helo_r__Worlld'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $' happyw 123 p spacees  every  whhere  ' $'_happyw_123_p_spacees__every__whhere__'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'HTh is is  a This is  a  tehappy 123  spaces  everyHello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where   Wordo,   world!stey   !' $'HTh_is_is__a_This_is__a__tehappy_123__spaces__everyHello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where-Wordo,-world!stey-!'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'Thish isThis is  a Hello r  World tsTesting 3 a  This is  a ssttesst' $'Thish_isThis_is__a_Hello_r__World_tsTesting_3_a__This_is__a_ssttesst'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'   Exa 1 2 2\nmple\tExample   3' $'-Exa_1_2_2\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'   A-B-*_--C   ' $'-A-B-*_--C-'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'---a-a-a---b-b-b-c-c-c---' $'---a-a-a---b-b-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'Big gaps    between words    in this sentence' $'Big_gaps-between_words-in_this_sentence'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'          ' $'-'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'    ' $'-'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'         ' $'-'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'Exa 1 2 2 mple' $'Exa_1_2_2_mple'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'Example  1' $'Example__1'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'    Example   2' $'-Example-2'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'    Example   2    Example   2' $'-Example-2-Example-2'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'  E  Example   2' $'__E__Example-2'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'this' $'this'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'----a-a-a---b-b-b-c-c-c---' $'----a-a-a---b-b-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'     ' $'-'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'his' $'his'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'words' $'words'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'ExampleEthisxa3e  1' $'ExampleEthisxa3e__1'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'Exx1' $'Exx1'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'  his   ' $'__his-'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'gaps' $'gaps'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'ggaps' $'ggaps'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'ggga' $'ggga'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'  his    ' $'__his-'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'   Ex     2\nmple\tExample   3' $'-Ex-2\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'---a-a-a---b-b-b-c-c-c---     ' $'---a-a-a---b-b-b-c-c-c----'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Example    Example   2    Example   2  1' $'Example-Example-2-Example-2__1'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'A-B-*_--C' $'A-B-*_--C'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'EEx' $'EEx'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'Exa' $'Exa'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'   A-B-*_-E-C   Ex     2\nmple\tExample   3' $'-A-B-*_-E-C-Ex-2\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'---a-ac-c---      ' $'---a-ac-c----'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'ExampleEthisxa3e' $'ExampleEthisxa3e'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'  his     ' $'__his-'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'2' $'2'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'in' $'in'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'  E  Egapsxample   2' $'__E__Egapsxample-2'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'  ExampleE  Expample   2' $'__ExampleE__Expample-2'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'   Exa 1 2 Exa2\nmple\tExample   3' $'-Exa_1_2_Exa2\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'  E  Ega psxample   2---sa-ac-c---' $'__E__Ega_psxample-2---sa-ac-c---'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'ExampleeEthisxa3e' $'ExampleeEthisxa3e'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'zPb' $'zPb'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3e' $'ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3e'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'hsis' $'hsis'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'  E  Example  2' $'__E__Example__2'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'   A-B-*_-E-C   Ex     2\nmple\tExample  m 3' $'-A-B-*_-E-C-Ex-2\nmple\tExample__m_3'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'EExample  1Ex' $'EExample__1Ex'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'  his    EExample' $'__his-EExample'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'psxample' $'psxample'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'ExampleEthitsxa3e' $'ExampleEthitsxa3e'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'1' $'1'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'----a-aa-a---b-b-b-c-c-c---' $'----a-aa-a---b-b-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'---a--a-a---b-b-b-c-c-c---' $'---a--a-a---b-b-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'hsExampleEthisxa3es' $'hsExampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'Expample' $'Expample'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'his  ExampleE  Expample   2' $'his__ExampleE__Expample-2'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'sentence' $'sentence'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'Exa2' $'Exa2'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'   Exa 1 2 2\nmple\tExample   2---sa-ac-c---' $'-Exa_1_2_2\nmple\tExample-2---sa-ac-c---'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'   Exa 1 2 Exa2\nmple\tEx3' $'-Exa_1_2_Exa2\nmple\tEx3'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'   ' $'-'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'   Exa 1 2 2\nmple\tExample 3' $'-Exa_1_2_2\nmple\tExample_3'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'ExampleEtEhisxa3e  1' $'ExampleEtEhisxa3e__1'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'    E  Ega psxample   2---sa-ac-c--- A-B-*_-E-C   Ex     2\nmple\tExample   3' $'-E__Ega_psxample-2---sa-ac-c---_A-B-*_-E-C-Ex-2\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'hsE2xampleEthisxa3es' $'hsE2xampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'Example    Example   2    Examle   2  1' $'Example-Example-2-Examle-2__1'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'  hExampleEthitssxa3eis    EExample' $'__hExampleEthitssxa3eis-EExample'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'          EEx' $'-EEx'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'thits' $'thits'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'----a-a-a---b-b-b-c-c-c---ExampleEtEhisxa3e' $'----a-a-a---b-b-b-c-c-c---ExampleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'---a-ac-c---' $'---a-ac-c---'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'      psxample EEx' $'-psxample_EEx'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'E' $'E'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'    his    A-B-*_--C   ' $'-his-A-B-*_--C-'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'TnYIFZqaAz' $'TnYIFZqaAz'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'between' $'between'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'zEx3Pbb' $'zEx3Pbb'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'gs' $'gs'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'      ' $'-'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'---a--a-a---b-b-b-c-c--c---' $'---a--a-a---b-b-b-c-c--c---'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'   Ex     2\nmple\tExample   3i' $'-Ex-2\nmple\tExample-3i'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'   Exa mpleample   3' $'-Exa_mpleample-3'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'  hismpleample     ' $'__hismpleample-'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'thitts' $'thitts'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'ExampleEt  E  Ega psxample   2---sa-ac-c---h-isxa3e' $'ExampleEt__E__Ega_psxample-2---sa-ac-c---h-isxa3e'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'  ' $'__'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'  his  hismpleample ' $'__his__hismpleample_'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'---a--a-a---b-b-b--c-c-c---' $'---a--a-a---b-b-b--c-c-c---'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'word' $'word'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'thi  E   Exa 1 2 2\nmple\tExample 3  2' $'thi__E-Exa_1_2_2\nmple\tExample_3__2'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'---a-ac-   A-B-*_-E-C   Ex     2\nmple\tExample   3c---' $'---a-ac--A-B-*_-E-C-Ex-2\nmple\tExample-3c---'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'Exampl   eEthishiExamlesxa3e  1' $'Exampl-eEthishiExamlesxa3e__1'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $' Exx1   ' $'_Exx1-'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'ggap' $'ggap'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'  hExampleEthitssxa3eis    EExampple' $'__hExampleEthitssxa3eis-EExampple'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'E  x3' $'E__x3'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'  his  h  hismpleample     ismpleample ' $'__his__h__hismpleample-ismpleample_'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'R' $'R'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'   Ex     2\nmple\tExample   ExampleEi' $'-Ex-2\nmple\tExample-ExampleEi'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'ExampleEtEhisxa3e  1gggaps' $'ExampleEtEhisxa3e__1gggaps'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'hsExmampleEthisxa3es' $'hsExmampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'ExaxmpleEthitsxa3e' $'ExaxmpleEthitsxa3e'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'   Exa 1ExampleEtEhisxe  1gggaps   3' $'-Exa_1ExampleEtEhisxe__1gggaps-3'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'gss' $'gss'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'           ' $'-'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'hhis' $'hhis'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'gggga' $'gggga'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'Exampl' $'Exampl'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'ExampleEtExampl   eEthishiExamlesxa3e  1' $'ExampleEtExampl-eEthishiExamlesxa3e__1'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'    his    A-B-*           _--C   ' $'-his-A-B-*-_--C-'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'ExampleEtExampl' $'ExampleEtExampl'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'hhi---a-a-a---b-b-b-c-c-c---s' $'hhi---a-a-a---b-b-b-c-c-c---s'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'---a--a-a---b-b-b-c-c--' $'---a--a-a---b-b-b-c-c--'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'Big gaps    between words    i2---sa-ac-c---n this sentence' $'Big_gaps-between_words-i2---sa-ac-c---n_this_sentence'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'Exam    Example   2pleEtEhisxa3e  1' $'Exam-Example-2pleEtEhisxa3e__1'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'2---sa-ac-c---' $'2---sa-ac-c---'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'11' $'11'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'dwords' $'dwords'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'betweeExampleEthisxa3e  1n' $'betweeExampleEthisxa3e__1n'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'hhi---a-a-a---  E  Ega psxample   2---sa-ac-c---b-b-b-c-c-c---s' $'hhi---a-a-a---__E__Ega_psxample-2---sa-ac-c---b-b-b-c-c-c---s'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'E  E2---sa-ac-c---b-b-b-c-c-c---sx' $'E__E2---sa-ac-c---b-b-b-c-c-c---sx'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'hhi-    his    A-B-*           _--C   --a-a-a---' $'hhi--his-A-B-*-_--C---a-a-a---'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'hsExampthitsleEthisxa3es' $'hsExampthitsleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'ismpleample' $'ismpleample'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'hhi---a-a-a---' $'hhi---a-a-a---'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'hsExampleEtheisxa3es' $'hsExampleEtheisxa3es'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'   Exa mp  leample   3' $'-Exa_mp__leample-3'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'ExampleEt  E  Ega psxample   2---sa-ac-c---h-isx' $'ExampleEt__E__Ega_psxample-2---sa-ac-c---h-isx'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'EleEatEhisxa3e  1' $'EleEatEhisxa3e__1'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'  hs' $'__hs'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'---a--a-a---b-      psxample EExb-b-c-c--' $'---a--a-a---b--psxample_EExb-b-c-c--'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'s' $'s'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'ExExamplampleEthisxa3e' $'ExExamplampleEthisxa3e'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'   his  h  hismpleample     ismpleample ' $'-his__h__hismpleample-ismpleample_'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'---a-ac-ca---' $'---a-ac-ca---'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'  hExa  hsmpleEthitssxa3eis    EExample' $'__hExa__hsmpleEthitssxa3eis-EExample'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'A-B-*_  hExampleEthitssxa3eis    EExampple-E-C' $'A-B-*___hExampleEthitssxa3eis-EExampple-E-C'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'ExExamplampleEt  E  Example   2hisxggggaa3e' $'ExExamplampleEt__E__Example-2hisxggggaa3e'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'---a-a-a----c---     ' $'---a-a-a----c----'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'Exampitsxa3e' $'Exampitsxa3e'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'----a-a-a---b-hsmpleEthitssxa3eisb-b-c-c-c---' $'----a-a-a---b-hsmpleEthitssxa3eisb-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'thtis' $'thtis'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'---a-ac-c-thitts-' $'---a-ac-c-thitts-'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'hihis' $'hihis'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'---a-a  ExampleE  Expample   2  3c---' $'---a-a__ExampleE__Expample-2__3c---'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'wo' $'wo'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'Exaword' $'Exaword'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'thhisis' $'thhisis'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'hhi-' $'hhi-'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample-C   ' $'-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample-C-'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'zPPb' $'zPPb'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'EExampple-E-C' $'EExampple-E-C'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'E  c-c-c---sx' $'E__c-c-c---sx'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'i2---sa-ac-c---n' $'i2---sa-ac-c---n'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'    his   Exx1   --C   ' $'-his-Exx1---C-'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'ExampleEtEhisxa3e' $'ExampleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'hhi---a-a-a---c-c---s' $'hhi---a-a-a---c-c---s'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'Exmpl' $'Exmpl'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'3' $'3'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'Rhsis' $'Rhsis'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'sjRboRkSy' $'sjRboRkSy'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'2---sa-ac-c---h-isx' $'2---sa-ac-c---h-isx'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'mples' $'mples'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'Exa3c---leEtEhisxa3e' $'Exa3c---leEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'hsE    his   Exx1   --C   xmampleEthisxa3es' $'hsE-his-Exx1---C-xmampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'i2---sa-a-c-c---n' $'i2---sa-a-c-c---n'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'   Exa 1 2 Exa2\nmpl' $'-Exa_1_2_Exa2\nmpl'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'thi' $'thi'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'hsExampleExthisxa3es' $'hsExampleExthisxa3es'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'hh' $'hh'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'hhhis' $'hhhis'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'hsE    his   Exx1   --C   xmampleEthis   Exa mp  leample   3xa3es' $'hsE-his-Exx1---C-xmampleEthis-Exa_mp__leample-3xa3es'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'EExample-C' $'EExample-C'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'2  2   ' $'2__2-'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'2---sa-ac-c---h-isxa3e' $'2---sa-ac-c---h-isxa3e'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'3xa3es' $'3xa3es'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'his  ExampleE  E3thitssxa3eisxpample   2' $'his__ExampleE__E3thitssxa3eisxpample-2'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'Exam' $'Exam'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'---a-ac-   A-B-*m_-E-C   Ex     2\nmple\tExample   3c---' $'---a-ac--A-B-*m_-E-C-Ex-2\nmple\tExample-3c---'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'2----sa-ac-c---' $'2----sa-ac-c---'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'thhiss' $'thhiss'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'wodhhi-s' $'wodhhi-s'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'FoFlZTDagW' $'FoFlZTDagW'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceample 3' $'-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceample_3'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'ExampleEtExpampl' $'ExampleEtExpampl'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'   Exa 1 2 2\nmple\tExa---a-ac-mple 3' $'-Exa_1_2_2\nmple\tExa---a-ac-mple_3'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'   Exa mp  leample   3Example  1' $'-Exa_mp__leample-3Example__1'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'Exa---a-ac-mple' $'Exa---a-ac-mple'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'sgs' $'sgs'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'---a-thits-a-a---b-b-' $'---a-thits-a-a---b-b-'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'xmampleEthisxa3es2  ExaxmpleEthitsxa3e3c---' $'xmampleEthisxa3es2__ExaxmpleEthitsxa3e3c---'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'his  ExampleE     2' $'his__ExampleE-2'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'  ---a-ac-c---       Example   2' $'__---a-ac-c----Example-2'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'3c---' $'3c---'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'ggagp' $'ggagp'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'EFoFlZTDagWE' $'EFoFlZTDagWE'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'hs' $'hs'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $' p ExaxmpleE  Expample   2' $'_p_ExaxmpleE__Expample-2'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'111' $'111'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'ggagExampleEtEhisexa3gep' $'ggagExampleEtEhisexa3gep'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'   Exal mp  leample   3' $'-Exal_mp__leample-3'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'gapshhi---a-a-a---  E  Ega psxample   2---sa-ac-c---b-b-b-c-c-c---s' $'gapshhi---a-a-a---__E__Ega_psxample-2---sa-ac-c---b-b-b-c-c-c---s'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'ga Exx1   s' $'ga_Exx1-s'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'---a-a-a----c---' $'---a-a-a----c---'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'wwo' $'wwo'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'   Exa 1ExampleEtEhmisxe  ggaps   3' $'-Exa_1ExampleEtEhmisxe__ggaps-3'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'A-B-*' $'A-B-*'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'    Example   2    Example words  2' $'-Example-2-Example_words__2'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $' Ex3  Ex     2\nmple\tExample   3i' $'_Ex3__Ex-2\nmple\tExample-3i'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'thhi' $'thhi'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'iin' $'iin'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'--a-a-a---' $'--a-a-a---'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'his  ExapmpleE  E3thitssxa3eisxpample   2' $'his__ExapmpleE__E3thitssxa3eisxpample-2'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'---a-ac-c-a---' $'---a-ac-c-a---'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'jgOtGgdMm' $'jgOtGgdMm'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'ExampleEt  E  Ega pshhi---a-a-a---b-b-b-c-c-c---sxample   2---sa-ac-c--11-h-isx' $'ExampleEt__E__Ega_pshhi---a-a-a---b-b-b-c-c-c---sxample-2---sa-ac-c--11-h-isx'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'1gggaps' $'1gggaps'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'-E  c-c-c---sxxample EExb-b-c-c--' $'-E__c-c-c---sxxample_EExb-b-c-c--'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'hhi-hhh' $'hhi-hhh'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'   Exa 1gaps   3' $'-Exa_1gaps-3'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'hsExampleExthi  hssxa3es' $'hsExampleExthi__hssxa3es'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'----a--a-a---b-b-b-c-c--c---' $'----a--a-a---b-b-b-c-c--c---'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $' p Exax  Expample   2' $'_p_Exax__Expample-2'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'ExExameplampleEthisxa3e' $'ExExameplampleEthisxa3e'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'thi  E   Exa 1 2 2\nmple\tExampExampleEtle 3  2' $'thi__E-Exa_1_2_2\nmple\tExampExampleEtle_3__2'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'hsmpleeEthishiExamlesxa3eEthitssxa3eis' $'hsmpleeEthishiExamlesxa3eEthitssxa3eis'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'---a-a-aExampleEt  E -c---hisxa3e--c---' $'---a-a-aExampleEt__E_-c---hisxa3e--c---'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'  hExampxleEtEhisxa3e  1ile' $'__hExampxleEtEhisxa3e__1ile'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'EleEatEhisxa3e' $'EleEatEhisxa3e'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'ExampleEi' $'ExampleEi'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'wo_--C' $'wo_--C'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'Exampl   eEthish iExamlesxa3e  1' $'Exampl-eEthish_iExamlesxa3e__1'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'c-c-c---sxxample' $'c-c-c---sxxample'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'   Exple   3' $'-Exple-3'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'  his ' $'__his_'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'   hi s  h  hismpleample     ismpleample ' $'-hi_s__h__hismpleample-ismpleample_'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'gapshhi---a-a-a---  E  Ega psxample   2---sa-ac-c----b-b-b-c-c-c---s' $'gapshhi---a-a-a---__E__Ega_psxample-2---sa-ac-c----b-b-b-c-c-c---s'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'  E  Ega psxa   Ex     2\nmple\tExample   3mple   2---sa-ac-c---' $'__E__Ega_psxa-Ex-2\nmple\tExample-3mple-2---sa-ac-c---'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'A-B-*_' $'A-B-*_'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'     his   Exx1   --C       ' $'-his-Exx1---C-'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'sentenceample' $'sentenceample'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'ggs' $'ggs'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'    Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3' $'-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'c-c-c----sx' $'c-c-c----sx'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'hsmpleEthitssxa3eis' $'hsmpleEthitssxa3eis'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'  his  hi2hisxggggaa3e ' $'__his__hi2hisxggggaa3e_'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'----a-ac-c-thitts-' $'----a-ac-c-thitts-'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'2   2   ' $'2-2-'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'Ex3ampleEtEhisxa3e  1' $'Ex3ampleEtEhisxa3e__1'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'his  Exam   A-B-*_-E-C   Ex     2\nmple\tExample  m 3pleE  mE3thitssxa3eisxpample   2' $'his__Exam-A-B-*_-E-C-Ex-2\nmple\tExample__m_3pleE__mE3thitssxa3eisxpample-2'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'   Ex     2\nmple---a-a-a----c---\tExample  eEi' $'-Ex-2\nmple---a-a-a----c---\tExample__eEi'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceeample 3' $'-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceeample_3'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'-E' $'-E'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'---a--a-a---b-b-Example  1-c--c---' $'---a--a-a---b-b-Example__1-c--c---'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'  E  Ega psxample   2---sa-ac-c-  E  Example   2--' $'__E__Ega_psxample-2---sa-ac-c-__E__Example-2--'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $' Exx   Ex     2\nmple\tExamhhple   3i1   ' $'_Exx-Ex-2\nmple\tExamhhple-3i1-'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'hsExampleExthi  hssxA-B-*_--Ca3es' $'hsExampleExthi__hssxA-B-*_--Ca3es'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'    his    A-B-*          3i1 _--C   ' $'-his-A-B-*-3i1__--C-'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'E2---sa-ac-c---b-b-b-c-c-c---sx' $'E2---sa-ac-c---b-b-b-c-c-c---sx'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'  E 2 Example   2' $'__E_2_Example-2'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'A-B*--*_--C' $'A-B*--*_--C'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'gapshhi---a-a-a---' $'gapshhi---a-a-a---'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'thi  E   Exa 1 2 2\nmple\tExampExamplE  c-c-c---sxeEtle 3  2' $'thi__E-Exa_1_2_2\nmple\tExampExamplE__c-c-c---sxeEtle_3__2'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'cc-cggs-c---sxxcample' $'cc-cggs-c---sxxcample'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'hhi---a-a-a---b-b-b--c-c-c---s' $'hhi---a-a-a---b-b-b--c-c-c---s'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'sggs' $'sggs'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'  EExb-b-c-c--  Example   2' $'__EExb-b-c-c--__Example-2'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'ss' $'ss'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'   Eexa 1 2 2\nmple\tExample 3' $'-Eexa_1_2_2\nmple\tExample_3'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'gapshhi---a-2---sa-ac-c---hisxa3e---' $'gapshhi---a-2---sa-ac-c---hisxa3e---'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'mple---a-a-a----c---' $'mple---a-a-a----c---'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'xmampleEthisxa3es' $'xmampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'ggss' $'ggss'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'E E x3' $'E_E_x3'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'sjRboRkS' $'sjRboRkS'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'  his   hi2hisxgEleEatEhisxa3egggaa3e ' $'__his-hi2hisxgEleEatEhisxa3egggaa3e_'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'EEE' $'EEE'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'ExampleEtExampl   eEthishiExamlesxa3e  e1' $'ExampleEtExampl-eEthishiExamlesxa3e__e1'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'hhh' $'hhh'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'   his     ' $'-his-'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'22--' $'22--'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'   3' $'-3'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'---a--a-a---b-b-b-c-bismpleample' $'---a--a-a---b-b-b-c-bismpleample'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'c-c-c---sxxamplthi  E   Exa 1 2 2\nmple\tExampExampleEtle 3  2e' $'c-c-c---sxxamplthi__E-Exa_1_2_2\nmple\tExampExampleEtle_3__2e'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'   A-B-*_-E-C   Ex     2\nmple\tExamp1gggapsle  m 3' $'-A-B-*_-E-C-Ex-2\nmple\tExamp1gggapsle__m_3'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'Examle' $'Examle'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'    Example   2    Example words  22' $'-Example-2-Example_words__22'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'tshitts' $'tshitts'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'2---sssa-ac-c---h-isxa3e' $'2---sssa-ac-c---h-isxa3e'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'his  ExExampl   eEthishiExamlesxa3e  1ampleE  Expample   2' $'his__ExExampl-eEthishiExamlesxa3e__1ampleE__Expample-2'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'Examhhple' $'Examhhple'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'hsE' $'hsE'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'hisExampBig gaps    between words    in this sentenceleEthisxa3es' $'hisExampBig_gaps-between_words-in_this_sentenceleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'ExampleEtEhisx' $'ExampleEtEhisx'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'senteExamplnce' $'senteExamplnce'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $' p ExaxmpleE  Expample a  2' $'_p_ExaxmpleE__Expample_a__2'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'dwoc-c-c---sxeEtlerds' $'dwoc-c-c---sxeEtlerds'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'Exal' $'Exal'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'hsmpleeEthishiExame1lesxa3eEthitssxa3eis' $'hsmpleeEthishiExame1lesxa3eEthitssxa3eis'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'E sc-c-c---sx' $'E_sc-c-c---sx'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'worrd' $'worrd'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'Exam    Example   2pleEA-B-*_-E-CtEhisxa3e  1' $'Exam-Example-2pleEA-B-*_-E-CtEhisxa3e__1'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'Eexa' $'Eexa'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'betweeExasxa3e  1n' $'betweeExasxa3e__1n'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'sss' $'sss'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'ExampleEtEhis3xa3e' $'ExampleEtEhis3xa3e'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'   A-B-*_-E-C   Ex     2\nmple\tExampsenteExamplnce1gggapsle  m 3' $'-A-B-*_-E-C-Ex-2\nmple\tExampsenteExamplnce1gggapsle__m_3'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'2---sa-ac-c-Exax--' $'2---sa-ac-c-Exax--'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'Eampl' $'Eampl'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'IclExampleEthisxa3e  1' $'IclExampleEthisxa3e__1'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'---a--a-a---b-b--Example  1-c--c---' $'---a--a-a---b-b--Example__1-c--c---'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'bet3e  1n' $'bet3e__1n'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'---a-a--a----c---' $'---a-a--a----c---'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'hsExampleExthi ExampleEi hssxA-B-*_--Ca3es' $'hsExampleExthi_ExampleEi_hssxA-B-*_--Ca3es'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'EExx' $'EExx'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'IclExample' $'IclExample'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'fwlMxhGm' $'fwlMxhGm'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $' sentenceleEthisxa3esc-c---' $'_sentenceleEthisxa3esc-c---'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'hjnY' $'hjnY'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'2   2' $'2-2'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'2hsExampleExtEleEatEhisxa3e  1hi2--' $'2hsExampleExtEleEatEhisxa3e__1hi2--'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'ga' $'ga'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'    Example   2    Exampxle   2' $'-Example-2-Exampxle-2'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'ExamxpbetweeExasxa3e  1nl' $'ExamxpbetweeExasxa3e__1nl'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'---a-thits-a-a- sentenceleEthisxa3esc-c-----b-b-' $'---a-thits-a-a-_sentenceleEthisxa3esc-c-----b-b-'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'ybsTcN' $'ybsTcN'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'dw   his     ords' $'dw-his-ords'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'2---sa-ac--c---' $'2---sa-ac--c---'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'htsExampthitsleEthisxa3es' $'htsExampthitsleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'hsihis' $'hsihis'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'ihihis' $'ihihis'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'  E  ExaExx2' $'__E__ExaExx2'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'---a-thits-a-a- sentenceleEthisxa3esc-c-----bggagp-b-' $'---a-thits-a-a-_sentenceleEthisxa3esc-c-----bggagp-b-'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'EExampple' $'EExampple'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'Exmp---a--a-a---b-b-Examplel' $'Exmp---a--a-a---b-b-Examplel'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $' sRentenceleEthisxa3esc-c--' $'_sRentenceleEthisxa3esc-c--'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'-   ' $'--'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'ExampleEmtExampl   eEthishiExamlesxa3e  e1' $'ExampleEmtExampl-eEthishiExamlesxa3e__e1'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'  ExampleE  Expamplp2' $'__ExampleE__Expamplp2'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'---a-thits-a-a- sentenceleEthisxa3esc-c-----his  ExampleE  Expample   2b-b-' $'---a-thits-a-a-_sentenceleEthisxa3esc-c-----his__ExampleE__Expample-2b-b-'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'Exampthhisisa3e' $'Exampthhisisa3e'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'--C' $'--C'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'KsMcxuu' $'KsMcxuu'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'ce-c-c---sxxample' $'ce-c-c---sxxample'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'22  2   ' $'22__2-'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'_--C' $'_--C'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'EExpampl' $'EExpampl'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'xmamspleEthisxae3es' $'xmamspleEthisxae3es'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'-ExapmpleEc-thitts-' $'-ExapmpleEc-thitts-'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'his  Exam   A-B-*_-E-C   Ex     2\nmple\tExample  m 3pleE  mE3thitssxa3ei   2' $'his__Exam-A-B-*_-E-C-Ex-2\nmple\tExample__m_3pleE__mE3thitssxa3ei-2'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'ple' $'ple'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'3Example    Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3' $'3Example-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'ExampleEtExampl   eEthishiExamlesxa3e p e1' $'ExampleEtExampl-eEthishiExamlesxa3e_p_e1'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'1gapszzPPb' $'1gapszzPPb'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'DQaiLlVsgN' $'DQaiLlVsgN'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample  hismpleample     -C   ' $'-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample__hismpleample--C-'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'ExamplhsEteEthitsxa3e' $'ExamplhsEteEthitsxa3e'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'ExampleEt  E  Ega psxample   2---sa-abetweeExasxa3e  1n-isx' $'ExampleEt__E__Ega_psxample-2---sa-abetweeExasxa3e__1n-isx'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'Ku   A-B-*_-E-C    Ex     2\nmple\tExample   3Mcxuu' $'Ku-A-B-*_-E-C-Ex-2\nmple\tExample-3Mcxuu'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'ssgs' $'ssgs'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'---a-thits-a-a- sentenceleEt p ExaxmpleE  Expample a  2-b-b-' $'---a-thits-a-a-_sentenceleEt_p_ExaxmpleE__Expample_a__2-b-b-'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'ExaxmpleEthitsxa3e3c---' $'ExaxmpleEthitsxa3e3c---'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'ExampleEt   E  Ega pshhi---a-a-a---b-ggsb-b-c-c-c---sxample   2---sa-ac-c--11-h-isx' $'ExampleEt-E__Ega_pshhi---a-a-a---b-ggsb-b-c-c-c---sxample-2---sa-ac-c--11-h-isx'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'sentenceleEthisxa3esc-c---' $'sentenceleEthisxa3esc-c---'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'thmple' $'thmple'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'ssss' $'ssss'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'cc-cggss-c---sxxcample' $'cc-cggss-c---sxxcample'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'Ku   A-B-*_-E-C    Ex     2\nmple\tExample   cc-cggs-c---sxxcample3Mcxuu' $'Ku-A-B-*_-E-C-Ex-2\nmple\tExample-cc-cggs-c---sxxcample3Mcxuu'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'  hExampleEthitssxa3eis Ex3ampleEtEhisxa3e  1   EExample' $'__hExampleEthitssxa3eis_Ex3ampleEtEhisxa3e__1-EExample'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'sentenceleEthisxa3esc-c-----his' $'sentenceleEthisxa3esc-c-----his'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'3Mcxu     u' $'3Mcxu-u'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'gsss' $'gsss'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'   A-B-*_-E-C   Ex    hismpleamplegapsle  m 3' $'-A-B-*_-E-C-Ex-hismpleamplegapsle__m_3'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'---a-thits-a-a  his    ---b-b-' $'---a-thits-a-a__his----b-b-'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'zExmplPb' $'zExmplPb'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'EExammle' $'EExammle'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'---a-a  ExampleE  Exp-ample   2  3c---' $'---a-a__ExampleE__Exp-ample-2__3c---'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'EF2---sa-ac-c--11-h-isxoFlZTDagWE' $'EF2---sa-ac-c--11-h-isxoFlZTDagWE'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'  his EF2---sa-ac-c--11-h-isxoFlZTDagWE' $'__his_EF2---sa-ac-c--11-h-isxoFlZTDagWE'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'hExampleEthitssxa3eis' $'hExampleEthitssxa3eis'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'hsExampaleEtheisxa3es' $'hsExampaleEtheisxa3es'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'h' $'h'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'T' $'T'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'_wo_--C' $'_wo_--C'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'2hsExampleExtEleEatEh-isxa3e  1hi2--' $'2hsExampleExtEleEatEh-isxa3e__1hi2--'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'A-B---C' $'A-B---C'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'2hsExampleExtEleEatEh-is-' $'2hsExampleExtEleEatEh-is-'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'   Ex     2ple   3i' $'-Ex-2ple-3i'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'his  ExampleE      2' $'his__ExampleE-2'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'  his   ExampExampleEtle EExample' $'__his-ExampExampleEtle_EExample'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'mE3thitssxa3eisxpample' $'mE3thitssxa3eisxpample'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssx   A-B-*_-E-C   Ex     2\nmple\tExample  m 3a3eis    EExample-C   ' $'-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssx-A-B-*_-E-C-Ex-2\nmple\tExample__m_3a3eis-EExample-C-'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'c-c-c---sxxamplthi  E   Exa2 2\nmple\tExampExampleEtle 3  2e' $'c-c-c---sxxamplthi__E-Exa2_2\nmple\tExampExampleEtle_3__2e'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'    his   Exx1 Exa2--C   ' $'-his-Exx1_Exa2--C-'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'2pleEtEhisxa3e' $'2pleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'xal' $'xal'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'    Example   2     Example words  22' $'-Example-2-Example_words__22'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'Examxpbetw--CeeExasxa3e  1nl' $'Examxpbetw--CeeExasxa3e__1nl'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'hhi---a-a-a---b-b-bKu-c-c-c---s' $'hhi---a-a-a---b-b-bKu-c-c-c---s'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'2----sa-aciin-c---' $'2----sa-aciin-c---'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'rpfY' $'rpfY'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'c-c-c---sxeEtle' $'c-c-c---sxeEtle'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'---a--a-a---b-b-Example' $'---a--a-a---b-b-Example'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'----a-aa-a2-b-b-c-c-c---' $'----a-aa-a2-b-b-c-c-c---'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'Examxpbetweel' $'Examxpbetweel'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'ExampExamplE' $'ExampExamplE'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'wodhhi-ws' $'wodhhi-ws'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'1ileExBig' $'1ileExBig'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $' ExampleEtEhisx  Exa mp  leample   3' $'_ExampleEtEhisx__Exa_mp__leample-3'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'2hsExampleEis-' $'2hsExampleEis-'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'zExmbplPb' $'zExmbplPb'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'2  2---a-a--a----c---   ' $'2__2---a-a--a----c----'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e' $'----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'2---sa-abetweeExasxa3e' $'2---sa-abetweeExasxa3e'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'Ega' $'Ega'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $' ExampleEtEhis  his   ExampExampleEtle EExamplex  Exa mp  lmeample   3' $'_ExampleEtEhis__his-ExampExampleEtle_EExamplex__Exa_mp__lmeample-3'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'---a--ba-a---b-b-b-c-bismpleample' $'---a--ba-a---b-b-b-c-bismpleample'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'beteweeExasxa3e  1n' $'beteweeExasxa3e__1n'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'Exa1ExampleEtEhmisxemple  1' $'Exa1ExampleEtEhmisxemple__1'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'hhi----a-thits-a-a- sentenceleEthisxa3esc-c-----bggagp-b-hhh' $'hhi----a-thits-a-a-_sentenceleEthisxa3esc-c-----bggagp-b-hhh'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'3pleE' $'3pleE'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'wordss' $'wordss'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'---a-a' $'---a-a'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'Exa3c--i-leEtEhisxa3e' $'Exa3c--i-leEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'EExam  E  ExaExx2ple  1Ex' $'EExam__E__ExaExx2ple__1Ex'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'hhihh' $'hhihh'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'---a---b-b-b-c-c-c---ExampleEtEhisxa3e' $'---a---b-b-b-c-c-c---ExampleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'plethmple' $'plethmple'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'xalxmamspleEhhhi---a-a-a---b-b-b--c-c-c---sthisxae3es' $'xalxmamspleEhhhi---a-a-a---b-b-b--c-c-c---sthisxae3es'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'g    his    A-B-*_--C   gs' $'g-his-A-B-*_--C-gs'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'hiss' $'hiss'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'n' $'n'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'gsentencele-a---' $'gsentencele-a---'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'PzPPb' $'PzPPb'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'2---sa-ac---c---' $'2---sa-ac---c---'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'3Example' $'3Example'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'  hjnYExample' $'__hjnYExample'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'--CC' $'--CC'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'---a--a-a---b-' $'---a--a-a---b-'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'--CExampleEmtExamplC' $'--CExampleEmtExamplC'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'Examxpbe2   2tw--CeeExasxa3e  1nl' $'Examxpbe2-2tw--CeeExasxa3e__1nl'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'22EExample-C--' $'22EExample-C--'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'     his   Exx1   --C       d' $'-his-Exx1---C-d'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'EExc-c-c---sxeEtlepampl' $'EExc-c-c---sxeEtlepampl'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3eE' $'ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3eE'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'1   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceample 3aps' $'1-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceample_3aps'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'hExampxleEtEhisxa3e' $'hExampxleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'sentenceleEthicsxa3esc-c---' $'sentenceleEthicsxa3esc-c---'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'mplees' $'mplees'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'   Ex     2\nmple\tExample   ExmampleEi' $'-Ex-2\nmple\tExample-ExmampleEi'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'         Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3      ' $'-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3-'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'gW' $'gW'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'htsExampthitsleEthisxahhi---a-a-a---b-b-bKu-c-c-c---s3es' $'htsExampthitsleEthisxahhi---a-a-a---b-b-bKu-c-c-c---s3es'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'i2---s-a-a-c-c---n' $'i2---s-a-a-c-c---n'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'sentenceleEt3mplehicsxa3esc-c---' $'sentenceleEt3mplehicsxa3esc-c---'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'---a--a-a---b-b-b-c-c----' $'---a--a-a---b-b-b-c-c----'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'  his  h  hismplhsExampleExthi ExampleEi hssxA-B-*_--Ca3eseample     ismpleample ' $'__his__h__hismplhsExampleExthi_ExampleEi_hssxA-B-*_--Ca3eseample-ismpleample_'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'wordrd' $'wordrd'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'thitExampExampleEtles' $'thitExampExampleEtles'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'   A-B-*_-E- C   Ex     2\nmple\t    E  Ega psxample   2---sa-ac-c--- A-B-*_-E-C   Ex     2\nmple\tExample   3ampsenteExamplnce1gggapsle  m 3' $'-A-B-*_-E-_C-Ex-2\nmple\t-E__Ega_psxample-2---sa-ac-c---_A-B-*_-E-C-Ex-2\nmple\tExample-3ampsenteExamplnce1gggapsle__m_3'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'  E  xaExx2' $'__E__xaExx2'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'xaE sentenceleEthisxa3esc-c---' $'xaE_sentenceleEthisxa3esc-c---'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'zP----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e' $'zP----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'tsthitts' $'tsthitts'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'3apswd' $'3apswd'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'ExExamplampleEt  E  Example   2hisxggaa3e' $'ExExamplampleEt__E__Example-2hisxggaa3e'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'thitteEthishts' $'thitteEthishts'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'A-B-*m_-E-C' $'A-B-*m_-E-C'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'sentenceleEthisxaa3es' $'sentenceleEthisxaa3es'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3e-C' $'ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3e-C'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'3thitssx' $'3thitssx'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'---E  c-c-c---sxxample EExb-b-c-c----a-a-a---b-b-b-c-c-c---ExamapleEtEhisxa3e' $'---E__c-c-c---sxxample_EExb-b-c-c----a-a-a---b-b-b-c-c-c---ExamapleEtEhisxa3e'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'    Examp2pleEtEhisxa3eExample   2' $'-Examp2pleEtEhisxa3eExample-2'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'s3thitssxa3eis' $'s3thitssxa3eis'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'    his    A-BA-B-*_  hExampleEthitssxa3eis    EExampple-E-C-*           _--C   ' $'-his-A-BA-B-*___hExampleEthitssxa3eis-EExampple-E-C-*-_--C-'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'  hExampleEthitssxahsE2xampleEthisxa3es3eis    EExam' $'__hExampleEthitssxahsE2xampleEthisxa3es3eis-EExam'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'1ampleE' $'1ampleE'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'mE3tshitssxa3eisxpample' $'mE3tshitssxa3eisxpample'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'2---sa-ac-c--  Exx1   -h-isxa3e' $'2---sa-ac-c--__Exx1--h-isxa3e'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'   shis     ' $'-shis-'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'A-B-*mA_-E-C' $'A-B-*mA_-E-C'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'ExExamplampleEt  E  Example   2hisx' $'ExExamplampleEt__E__Example-2hisx'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'ithits' $'ithits'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'---a--a-a---b-   Ex     2\nmple\tExample   ExmampleEib-b--c-c-c---' $'---a--a-a---b--Ex-2\nmple\tExample-ExmampleEib-b--c-c-c---'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'hismpleamplegapsle' $'hismpleamplegapsle'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'nn' $'nn'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'hsE    his   Exx1   --CE   xmampleEthisxa3es' $'hsE-his-Exx1---CE-xmampleEthisxa3es'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'Exeamggapsle' $'Exeamggapsle'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $' s ExampleeEthisxa3e' $'_s_ExampleeEthisxa3e'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'ExampsenteExamplnce1gggapsle' $'ExampsenteExamplnce1gggapsle'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'bExametweeExasxa3e  1n' $'bExametweeExasxa3e__1n'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'---a--a-a---b-   Ex     2\nmple\tExample   ExmampleEib-b--cc-c-c---' $'---a--a-a---b--Ex-2\nmple\tExample-ExmampleEib-b--cc-c-c---'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'E1ExampleEtEhisxeaEzExmplPbEEE' $'E1ExampleEtEhisxeaEzExmplPbEEE'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'   Exa 1ExampleEtEEhmisxe  ggaps   3' $'-Exa_1ExampleEtEEhmisxe__ggaps-3'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'gaTnYIFZqaAzpshhi---a-a-a---' $'gaTnYIFZqaAzpshhi---a-a-a---'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'2-    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample-C   --sa-ac---c---' $'2--his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample-C---sa-ac---c---'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'    his    A-BA-B-*_  hEx  hExampleEthitssxa3eis    EExamppleampleEthitssxa3eis    EExampple-E-C-*           _--C   ' $'-his-A-BA-B-*___hEx__hExampleEthitssxa3eis-EExamppleampleEthitssxa3eis-EExampple-E-C-*-_--C-'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'cc-cggss-c---sxxcgapshhi---a-2---sa-ac-c---hisxa3e----ample' $'cc-cggss-c---sxxcgapshhi---a-2---sa-ac-c---hisxa3e----ample'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'   A-B-*_-E-C   Ex     2\nmple\tExample  E  c-c-c---sx3' $'-A-B-*_-E-C-Ex-2\nmple\tExample__E__c-c-c---sx3'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'ExpampA-B-*_le' $'ExpampA-B-*_le'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'2hsExampleExtEleEasRentenceleEthisxa3esc-c--tE2   2h-is-' $'2hsExampleExtEleEasRentenceleEthisxa3esc-c--tE2-2h-is-'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'sRentenceleEthisxa3esc-c--' $'sRentenceleEthisxa3esc-c--'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'thitExmE3thitssxa3eisxpampleampExampleEtles' $'thitExmE3thitssxa3eisxpampleampExampleEtles'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'hisExampBig gaps    between words    in this sentenceleEthisxa3 es' $'hisExampBig_gaps-between_words-in_this_sentenceleEthisxa3_es'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'   Ex     22\nmple\tExample   3' $'-Ex-22\nmple\tExample-3'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'Exa-E' $'Exa-E'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'hhis2---sa-ac-c---h-isx' $'hhis2---sa-ac-c---h-isx'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'2---sa-ac-c-i--h-isxa3e' $'2---sa-ac-c-i--h-isxa3e'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $' ' $'_'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $' a b c ' $'_a_b_c_'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $' a  b  c ' $'_a__b__c_'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'        ' $'-'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $' a   b c  ' $'_a-b_c__'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'ABC' $'ABC'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'1 2 3' $'1_2_3'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'\xe7\x99\xbe\xe5\xba\xa6\xe6\x98\xaf\xe4\xb8\xad\xe5\x9b\xbd\xe6\x9c\x80\xe5\xa4\xa7\xe7\x9a\x84\xe6\x90\x9c\xe7\xb4\xa2\xe5\xbc\x95\xe6\x93\x8e' $'\xe7\x99\xbe\xe5\xba\xa6\xe6\x98\xaf\xe4\xb8\xad\xe5\x9b\xbd\xe6\x9c\x80\xe5\xa4\xa7\xe7\x9a\x84\xe6\x90\x9c\xe7\xb4\xa2\xe5\xbc\x95\xe6\x93\x8e'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'Big gaps    between words    in thce' $'Big_gaps-between_words-in_thce'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'Big gaps    between words    in this sen3tence' $'Big_gaps-between_words-in_this_sen3tence'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'  Big gaps    between words    in thce      ' $'__Big_gaps-between_words-in_thce-'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'        mple' $'-mple'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'  Big        ' $'__Big-'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'mple' $'mple'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'  Big gaps    between words    Big gaps    between words    in this sen3tencein thce          ' $'__Big_gaps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'  Big            Example   2' $'__Big-Example-2'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'Exa 1 2 2 mplle' $'Exa_1_2_2_mplle'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'   gaps' $'-gaps'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'wor  Big gaps    between words    Big gaps    between words    in this sen3tencein thce          ds' $'wor__Big_gaps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-ds'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'thce' $'thce'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'mmple' $'mmple'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'   Example  1 ' $'-Example__1_'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'    Example 2' $'-Example_2'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'sen3tence' $'sen3tence'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'mmpleExample  1' $'mmpleExample__1'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'  Big            ExamExaple   2' $'__Big-ExamExaple-2'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'Big' $'Big'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'     Example   2   ' $'-Example-2-'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'Exa 1 2 2 mpsen3tencee' $'Exa_1_2_2_mpsen3tencee'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'ExamExaple' $'ExamExaple'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'Exxa' $'Exxa'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'   A-BExample   ' $'-A-BExample-'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $' Big gaps    between words    in thce  ' $'_Big_gaps-between_words-in_thce__'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'Big gap        mples    between words    in thce' $'Big_gap-mples-between_words-in_thce'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'     gaps A-B-*_--C   ' $'-gaps_A-B-*_--C-'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'sen3tencein' $'sen3tencein'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'se3n3tence' $'se3n3tence'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'Big gaps    between words     in this sen3tence' $'Big_gaps-between_words-in_this_sen3tence'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'mmpleExample' $'mmpleExample'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'mplExa 1 2 2 mpsen3tenceees' $'mplExa_1_2_2_mpsen3tenceees'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'Exa 1 2 2 mpl  Big            ExamExaple   2e' $'Exa_1_2_2_mpl__Big-ExamExaple-2e'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'mmpleE1' $'mmpleE1'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'   A-B-*_--C  Big gaps    between words    in this sen3tence- ' $'-A-B-*_--C__Big_gaps-between_words-in_this_sen3tence-_'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'   A-gapsB-*_--C   ' $'-A-gapsB-*_--C-'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'t Big gaps    between words    in thce  his' $'t_Big_gaps-between_words-in_thce__his'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'Exa 1 2 2 mpExample  1sen3tencee' $'Exa_1_2_2_mpExample__1sen3tencee'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'  Big gaps    between words    in thce      fKqrpAGA' $'__Big_gaps-between_words-in_thce-fKqrpAGA'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'EExample  1' $'EExample__1'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'  Big gaps    between words   o in thce      ' $'__Big_gaps-between_words-o_in_thce-'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'th   Exa 1 2 2\nmple\tExample   3s' $'th-Exa_1_2_2\nmple\tExample-3s'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'BiBg' $'BiBg'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'mfKqrpAGApleE1' $'mfKqrpAGApleE1'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'EExampEle  1' $'EExampEle__1'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'BWnXAhX' $'BWnXAhX'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'                    ' $'-'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'sen3tenncein' $'sen3tenncein'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'EExa' $'EExa'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'Ex     mmpleE1   ample  1' $'Ex-mmpleE1-ample__1'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'mpsen3tenceees' $'mpsen3tenceees'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $' Big gap        mples    between words    in thce' $'_Big_gap-mples-between_words-in_thce'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'   A-gaps-B-*_*--C   ' $'-A-gaps-B-*_*--C-'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'  Big gaps    between words   o in thce          ' $'__Big_gaps-between_words-o_in_thce-'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'Ex    Example 2xa' $'Ex-Example_2xa'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'EExample' $'EExample'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'   A-gaps-B-*_*s--C   ' $'-A-gaps-B-*_*s--C-'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'         sen3tenncein' $'-sen3tenncein'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'   le   ' $'-le-'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'Exa 1 2 2 m' $'Exa_1_2_2_m'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'tthhce' $'tthhce'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'Exa 1 2 2 mpsent3tencee' $'Exa_1_2_2_mpsent3tencee'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'Exa 1 2  2 m' $'Exa_1_2__2_m'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'   A-B-*_--C   mplExa' $'-A-B-*_--C-mplExa'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'A-gapsB-*_--C' $'A-gapsB-*_--C'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'BWnXAh' $'BWnXAh'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'fKqrpAGA' $'fKqrpAGA'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'Exa 1 2 2 mp' $'Exa_1_2_2_mp'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'Big gaps    bet ween words    in this sentence' $'Big_gaps-bet_ween_words-in_this_sentence'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'se3n3ntence' $'se3n3ntence'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'EExa 1 2 2 mpsent3tencee2xa' $'EExa_1_2_2_mpsent3tencee2xa'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'    ExampleEx    Example 2xa 2' $'-ExampleEx-Example_2xa_2'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'   A-B--*_--C   mplExa' $'-A-B--*_--C-mplExa'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'se3n           3tence' $'se3n-3tence'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'Exa 1 2 2 mpl  Big            ExamExa 1 2 2 me' $'Exa_1_2_2_mpl__Big-ExamExa_1_2_2_me'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'ample' $'ample'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'th   Exae 1 2 2\nmple\tExample   3s' $'th-Exae_1_2_2\nmple\tExample-3s'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'BBig' $'BBig'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'   A-x   ' $'-A-x-'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'   A-gapsB- ' $'-A-gapsB-_'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'ExxEa' $'ExxEa'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'     gEExampleaps A-B-*_--C   ' $'-gEExampleaps_A-B-*_--C-'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'sen3tence-' $'sen3tence-'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'Bg' $'Bg'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'    2' $'-2'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'ExxA-xEa' $'ExxA-xEa'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'                   ' $'-'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'mplExa' $'mplExa'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $' Big gaps    between words   Big         in thce  ' $'_Big_gaps-between_words-Big-in_thce__'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'ttse3n           3tencehhce' $'ttse3n-3tencehhce'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'EEpxample' $'EEpxample'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'A-gapsB-**_--C' $'A-gapsB-**_--C'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'pBig gap        mples    between wo rds    in thce' $'pBig_gap-mples-between_wo_rds-in_thce'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'  Big            Exaple   2' $'__Big-Exaple-2'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'m' $'m'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'sce' $'sce'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'EEpxampl' $'EEpxampl'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'xExxEA-xEa' $'xExxEA-xEa'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'2xa' $'2xa'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'ExamExaplae' $'ExamExaplae'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'mmpleEmexample  Big gaps    between words   o in thce          1' $'mmpleEmexample__Big_gaps-between_words-o_in_thce-1'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'Big 3tenceds    in thce' $'Big_3tenceds-in_thce'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'gap' $'gap'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'   A-B-*---a-a-a---b-b-b-c-c-c---_--C   ' $'-A-B-*---a-a-a---b-b-b-c-c-c---_--C-'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'ExamEA-gapsB-*_---Caple' $'ExamEA-gapsB-*_---Caple'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'isenn3tenncein ' $'isenn3tenncein_'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'   le    ' $'-le-'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'me' $'me'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'ggasen3tenceinp' $'ggasen3tenceinp'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'Ex    Examplxe 2xa' $'Ex-Examplxe_2xa'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'BWnnX' $'BWnnX'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'EEpxampl     ' $'EEpxampl-'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'tthhcewords' $'tthhcewords'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'A-_B--*_--C' $'A-_B--*_--C'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'    le    ' $'-le-'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'EEx  a' $'EEx__a'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'     gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps A-B-*_--C   ' $'-gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps_A-B-*_--C-'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'bet' $'bet'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'  Big   Exa 1 2 2\nmple\tExample   3        ' $'__Big-Exa_1_2_2\nmple\tExample-3-'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'mpl   A-x   ' $'mpl-A-x-'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'thh' $'thh'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'   x Example   2' $'-x_Example-2'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'mplExa 1 2 2 mpsen3tenEExceees' $'mplExa_1_2_2_mpsen3tenEExceees'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'A-gapsB--**_--C' $'A-gapsB--**_--C'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'  Big gaps    between words    A-xin thce      fKqrpAGA' $'__Big_gaps-between_words-A-xin_thce-fKqrpAGA'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'   x Example   2gap' $'-x_Example-2gap'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'A-gapsB-' $'A-gapsB-'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'mm' $'mm'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'Big gaps    bet ween words    in this senbtence' $'Big_gaps-bet_ween_words-in_this_senbtence'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'3tenceds' $'3tenceds'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'2e' $'2e'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'     gaps A-B-*_--C  msen3tenceinp thce' $'-gaps_A-B-*_--C__msen3tenceinp_thce'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'     gaps A-B-*_--C  msen3tenceinp thcae' $'-gaps_A-B-*_--C__msen3tenceinp_thcae'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'mpscelle' $'mpscelle'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'se3n' $'se3n'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'Exaa' $'Exaa'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'    A-gapsB- ' $'-A-gapsB-_'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'EEExa 1 2 2 mpl  Big            ExamExaple   2e' $'EEExa_1_2_2_mpl__Big-ExamExaple-2e'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'ExamExbetweenlae' $'ExamExbetweenlae'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'   Exa 1 2 2\nmple\tE  Big gaps    between words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-between_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'isenn3tenncein' $'isenn3tenncein'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'     ExampleEx    Example 2xa 2' $'-ExampleEx-Example_2xa_2'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'BWn  Big        XAh' $'BWn__Big-XAh'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'ExampleEx' $'ExampleEx'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'ggasen3tenceinpsce' $'ggasen3tenceinpsce'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'Big gaps    bet ween words    in this senbtenc   A-gapsB- e' $'Big_gaps-bet_ween_words-in_this_senbtenc-A-gapsB-_e'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'   x ExamEEpxample 2' $'-x_ExamEEpxample_2'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'  in thce          ' $'__in_thce-'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'2Big gaps    between words    in thcee' $'2Big_gaps-between_words-in_thcee'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'tbet' $'tbet'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'sen3tencte' $'sen3tencte'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'A-gapsB--**_--C Big gap        mples    between words    in thce' $'A-gapsB--**_--C_Big_gap-mples-between_words-in_thce'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'Big gaps    between wocrds     in this sen3tence' $'Big_gaps-between_wocrds-in_this_sen3tence'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'  Big   1 2 2\nmple\tExample   3 ' $'__Big-1_2_2\nmple\tExample-3_'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'sen3tenecein' $'sen3tenecein'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'2xExa 1 2 2 mpsen3tenceea' $'2xExa_1_2_2_mpsen3tenceea'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'A-gaps-B-*_*--C' $'A-gaps-B-*_*--C'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'isennmpsen3tencee3tenncein ' $'isennmpsen3tencee3tenncein_'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'mpsen3tenceeees' $'mpsen3tenceeees'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'mpsent3tencee2xa' $'mpsent3tencee2xa'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'A-gapsB--**_--C Big gap        mples    between words    in thceEExample' $'A-gapsB--**_--C_Big_gap-mples-between_words-in_thceEExample'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'betmples' $'betmples'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'  Big ga ps    between words    Big gaps    between words    in this sen3tencein thce          ' $'__Big_ga_ps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'Exa 1 2 2 mpsen32tencee' $'Exa_1_2_2_mpsen32tencee'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'Big gaps    between words   ' $'Big_gaps-between_words-'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'pBiggap' $'pBiggap'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'mpsen3tenEExceees' $'mpsen3tenEExceees'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'rds' $'rds'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'BiBgg' $'BiBgg'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'mmpleExample  ExampleEx1' $'mmpleExample__ExampleEx1'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'mmpl  Big gaps    between words   o in thce          eExample  1' $'mmpl__Big_gaps-between_words-o_in_thce-eExample__1'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'   ExampExaplele  1 ' $'-ExampExaplele__1_'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'Big gaps  A-gapsB--**_--C Big gap        mples    between words    in thce  between words   ' $'Big_gaps__A-gapsB--**_--C_Big_gap-mples-between_words-in_thce__between_words-'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'Exa 1 2 2  ampsen3tencee' $'Exa_1_2_2__ampsen3tencee'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'mplle' $'mplle'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'se3n   A-gapsB- -C   ' $'se3n-A-gapsB-_-C-'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'Big gaps    between words    in this sen3tenwce' $'Big_gaps-between_words-in_this_sen3tenwce'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'tthhwords' $'tthhwords'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'pBig gap        mples in thce' $'pBig_gap-mples_in_thce'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'am    A-gapsB- ExamExaple' $'am-A-gapsB-_ExamExaple'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'BWnXsenbtenceAhX' $'BWnXsenbtenceAhX'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'CWSrjljyFR' $'CWSrjljyFR'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'Big gaps    bet weens    in this senbtenc   A-gapsBmplExa 1 2 2 mpsen3tenEExceees- e' $'Big_gaps-bet_weens-in_this_senbtenc-A-gapsBmplExa_1_2_2_mpsen3tenEExceees-_e'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'amplmmpleExample  ExampleEx1' $'amplmmpleExample__ExampleEx1'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'ttse3n           3tencehhce    Example   2' $'ttse3n-3tencehhce-Example-2'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'gaa' $'gaa'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'    Ethcele  1 ' $'-Ethcele__1_'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'    Example  2' $'-Example__2'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'th   Exa 1 2 2\nm3s' $'th-Exa_1_2_2\nm3s'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words    in thceeen words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words-in_thceeen_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'e' $'e'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'   ExampExaplelea  1 ' $'-ExampExaplelea__1_'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'A-gapsB--**_--C Big gap        mples    between words n   in thce' $'A-gapsB--**_--C_Big_gap-mples-between_words_n-in_thce'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'sen3tenc  Big gaps    between words   o in thce          te' $'sen3tenc__Big_gaps-between_words-o_in_thce-te'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'weens' $'weens'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'   A-B--*_--C   mExampleplExa' $'-A-B--*_--C-mExampleplExa'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'mExampleplExa' $'mExampleplExa'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'th   Exa 1 2 2\nmple\tExample   3smp' $'th-Exa_1_2_2\nmple\tExample-3smp'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'wse3n3ntenceor' $'wse3n3ntenceor'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'eExample' $'eExample'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'Exa    ExampExaplele  1 1 2 2  ampsen3tencee' $'Exa-ExampExaplele__1_1_2_2__ampsen3tencee'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'isennmpsen3tencee3tennceinbet' $'isennmpsen3tencee3tennceinbet'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'se3n   A-gap -C 3  ' $'se3n-A-gap_-C_3__'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'mmpleExample gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps ExampleEx1' $'mmpleExample_gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps_ExampleEx1'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'bets' $'bets'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'mp' $'mp'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'   A-Bb-c-c-c---_--C   ' $'-A-Bb-c-c-c---_--C-'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'EEpx' $'EEpx'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'   A-B-- *_--C    mplExa' $'-A-B--_*_--C-mplExa'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'ExamEA-gapsB-*_a--m-Cap' $'ExamEA-gapsB-*_a--m-Cap'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'  Bi           Exaple   2' $'__Bi-Exaple-2'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'pBig gap   *_--C     mples    between wo rds    in thce' $'pBig_gap-*_--C-mples-between_wo_rds-in_thce'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'BWnX         Ah' $'BWnX-Ah'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'xExxEA-xEaExae' $'xExxEA-xEaExae'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'sen3tenc' $'sen3tenc'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'mmpleExample p 1' $'mmpleExample_p_1'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'tthh' $'tthh'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'isennmpsen3teEExampEle    Example  2ncee3tennceinbet' $'isennmpsen3teEExampEle-Example__2ncee3tennceinbet'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'  a                 ' $'__a-'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'  Big gaps    between wordae      fKqrpAGA' $'__Big_gaps-between_wordae-fKqrpAGA'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'BWnX         mmpleExample p 1Ah' $'BWnX-mmpleExample_p_1Ah'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'     Ethcele  1 ' $'-Ethcele__1_'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'ebS' $'ebS'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'A-gaps-B-*_*s--C' $'A-gaps-B-*_*s--C'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'eaxa' $'eaxa'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'rrds' $'rrds'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'sece-' $'sece-'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'pBig gap   *_--C     mples    bet   A-gaps-B-*_*--C   ween wo rds    in thce' $'pBig_gap-*_--C-mples-bet-A-gaps-B-*_*--C-ween_wo_rds-in_thce'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'A**_--C Big g ap        mples    bempl   A-x   hce' $'A**_--C_Big_g_ap-mples-bempl-A-x-hce'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'t Biig gaps    between wordshis    in thce  his' $'t_Biig_gaps-between_wordshis-in_thce__his'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'ExamExaEple' $'ExamExaEple'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'     Example   2mpsen3tenceea   ' $'-Example-2mpsen3tenceea-'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'BWnXAxExxEA-xEaExaeX     Ethcele  1 ' $'BWnXAxExxEA-xEaExaeX-Ethcele__1_'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'ps' $'ps'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'a' $'a'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'isennmpsen3tencee3tennceintbet' $'isennmpsen3tencee3tennceintbet'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'ExampExaplelea' $'ExampExaplelea'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xExxEA-xEaExae   in thceeen words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xExxEA-xEaExae-in_thceeen_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'pmp' $'pmp'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'n           3tencehhce' $'n-3tencehhce'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'rNfUBspa' $'rNfUBspa'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'     Epxample   2   ' $'-Epxample-2-'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'wocrds' $'wocrds'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $' Ex    Examplxe 2xaA-B-*_--C   mplExa' $'_Ex-Examplxe_2xaA-B-*_--C-mplExa'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'rNfteUBspa' $'rNfteUBspa'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'Bigmpsent3tencee    in this sentence' $'Bigmpsent3tencee-in_this_sentence'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'esen3tencempsen3tenEExceee3s-' $'esen3tencempsen3tenEExceee3s-'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'        mpl  Big            ExamExaple   2e' $'-mpl__Big-ExamExaple-2e'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'EEEpx' $'EEEpx'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'t Biig gaps    between wordshis    in thce t his' $'t_Biig_gaps-between_wordshis-in_thce_t_his'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'   x xample 2' $'-x_xample_2'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'betmeples' $'betmeples'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'th   Exa 1 2 2\nm3sBig gaps    between words    in thce' $'th-Exa_1_2_2\nm3sBig_gaps-between_words-in_thce'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'te' $'te'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'  Big            ExamExaple   2ExamExbetweenlae' $'__Big-ExamExaple-2ExamExbetweenlae'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'XRSIx' $'XRSIx'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'BWnXAXhX' $'BWnXAXhX'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'     A-gapsB-    ExamEEpxamplemplExa' $'-A-gapsB--ExamEEpxamplemplExa'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'  Big   1 2 2\nmple\tEx2ample   3 ' $'__Big-1_2_2\nmple\tEx2ample-3_'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'A-gapsB-B*_--C' $'A-gapsB-B*_--C'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'th   Big     gaps    bet ween words    in this senbtenc   A-gapsB- eExa 1 2 2\nmple\tEx  3smp' $'th-Big-gaps-bet_ween_words-in_this_senbtenc-A-gapsB-_eExa_1_2_2\nmple\tEx__3smp'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'mpsece-lExa' $'mpsece-lExa'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'tth' $'tth'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'  mpsent3tencee                 ' $'__mpsent3tencee-'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'ExagmEA-gapsB-*_---Caple' $'ExagmEA-gapsB-*_---Caple'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'ggasen3tenp' $'ggasen3tenp'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'mmpleEsen3tenc  Big gaps    between words   o in thce          temexample  Big gaps    between words   o in thce          1' $'mmpleEsen3tenc__Big_gaps-between_words-o_in_thce-temexample__Big_gaps-between_words-o_in_thce-1'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'m3sBig' $'m3sBig'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'Exa 1 2 ' $'Exa_1_2_'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'BWnXhceAh' $'BWnXhceAh'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'smpl   A---a-a-a---b-b-b-c-c-c----x   ece-' $'smpl-A---a-a-a---b-b-b-c-c-c----x-ece-'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'XBWX' $'XBWX'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'A-B-*_-C' $'A-B-*_-C'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'  Big gaps    betwneen words   o in thce      ' $'__Big_gaps-betwneen_words-o_in_thce-'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'  a                  ' $'__a-'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'sp' $'sp'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'mpsen3tenEExceees-' $'mpsen3tenEExceees-'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'EExampEle' $'EExampEle'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'BWnXAXhEEpxamplX' $'BWnXAXhEEpxamplX'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'3tencehhce' $'3tencehhce'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'   A-B--*mm_--C   mExampleplExa' $'-A-B--*mm_--C-mExampleplExa'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'     gaps-- C  msen3tenceinp thcae' $'-gaps--_C__msen3tenceinp_thcae'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'Exa 1 2 2 m psen3tencee' $'Exa_1_2_2_m_psen3tencee'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'lmmple' $'lmmple'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'secn3tExa 1 2 2 mpsent3tenceeencte' $'secn3tExa_1_2_2_mpsent3tenceeencte'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'Exaisennmpsen3tencee3tennceinbet1 2 ' $'Exaisennmpsen3tencee3tennceinbet1_2_'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xExxEA-xEaEhxae   in thceeen words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xExxEA-xEaEhxae-in_thceeen_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'    Examaple  2' $'-Examaple__2'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'tben            3tencehhcebt' $'tben-3tencehhcebt'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'betmEx    Example 2xaples' $'betmEx-Example_2xaples'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'ebBig gaps    between words     in this sen3tenceetween' $'ebBig_gaps-between_words-in_this_sen3tenceetween'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'A-B-*---a-a-a---b-b-b-c-c-c---_--C' $'A-B-*---a-a-a---b-b-b-c-c-c---_--C'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'senbtenc' $'senbtenc'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'BWn i Big         XAh' $'BWn_i_Big-XAh'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'mmpleEsen3tenc' $'mmpleEsen3tenc'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'Examplxe' $'Examplxe'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'th   Exa 1 2 2\nmple\tExampale   3smp' $'th-Exa_1_2_2\nmple\tExampale-3smp'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'tthhX' $'tthhX'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'sen3tenwce' $'sen3tenwce'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'EExEampEle' $'EExEampEle'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'mpsen33tenceees' $'mpsen33tenceees'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'  e A-B--*mm_--C   mExampleplExa' $'__e_A-B--*mm_--C-mExampleplExa'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'tthhrwords' $'tthhrwords'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'ebese3n   A-gap -C 3  tsExxEa' $'ebese3n-A-gap_-C_3__tsExxEa'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'Big gaps    between words    in this sebSentencte' $'Big_gaps-between_words-in_this_sebSentencte'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'     x ExamEEpxample 2  Example 2' $'-x_ExamEEpxample_2__Example_2'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'Ex2ample' $'Ex2ample'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'betms' $'betms'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'  Big gaps    betweentthhcewords words   o in thce      ' $'__Big_gaps-betweentthhcewords_words-o_in_thce-'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'smpl   A---a-a-a---b-b-b-c--c-c----x   ece-' $'smpl-A---a-a-a---b-b-b-c--c-c----x-ece-'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'m    le    ple' $'m-le-ple'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'BWnXpAXhEEpxamplX' $'BWnXpAXhEEpxamplX'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'mmpleEsen3tenc  Big gaps    beBWnX         Ahtween words   o in thce          temexample  Big gaps    between words   o in thce          1' $'mmpleEsen3tenc__Big_gaps-beBWnX-Ahtween_words-o_in_thce-temexample__Big_gaps-between_words-o_in_thce-1'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'gga   A-x   sen3tencce' $'gga-A-x-sen3tencce'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'pl   A-B-*_--C  Big gaps    between words    in this sen3tence- ee' $'pl-A-B-*_--C__Big_gaps-between_words-in_this_sen3tence-_ee'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'mpsen3ttenceemmpleExample  1s' $'mpsen3ttenceemmpleExample__1s'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'mpsecmpscellee-lExa' $'mpsecmpscellee-lExa'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'plmmple' $'plmmple'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'lmmpletthhcewords' $'lmmpletthhcewords'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'wo  Big            EEExample  1ds' $'wo__Big-EEExample__1ds'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'Big gaps    between words    in s sentence' $'Big_gaps-between_words-in_s_sentence'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'am' $'am'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'Big gaps    bet ween words    in tsentence' $'Big_gaps-bet_ween_words-in_tsentence'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'epBig gap        mples in thce' $'epBig_gap-mples_in_thce'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'psen3tencee' $'psen3tencee'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'A-gapsB--**_s--C' $'A-gapsB--**_s--C'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'Big gaps    between words    iExaen this sen3tenwce' $'Big_gaps-between_words-iExaen_this_sen3tenwce'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'th   Exa 1 2 2\nmmple\tExampale   3smp' $'th-Exa_1_2_2\nmmple\tExampale-3smp'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'meaxaplle' $'meaxaplle'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gapmpsen3tenEExceees-between words xExxEA-xEaExae   in thceeen words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gapmpsen3tenEExceees-between_words_xExxEA-xEaExae-in_thceeen_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'pBgig' $'pBgig'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'A-gap--**_s--C' $'A-gap--**_s--C'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'mmmpleExample' $'mmmpleExample'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'mExa 1 2 2 mpl  Big            ExamExaple   2ee' $'mExa_1_2_2_mpl__Big-ExamExaple-2ee'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'ExampleEx1' $'ExampleEx1'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'ggasenp3tenp' $'ggasenp3tenp'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'XBWXX' $'XBWXX'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'betwneen' $'betwneen'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'2hcee' $'2hcee'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'BWnplX' $'BWnplX'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'2xExa' $'2xExa'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'pBgiBg' $'pBgiBg'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'EA---a-a-a---b-b-b-c-c-c----x2 mpsent3tencee' $'EA---a-a-a---b-b-b-c-c-c----x2_mpsent3tencee'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'t Biig gaps  e  between wordshis    in thce  his' $'t_Biig_gaps__e__between_wordshis-in_thce__his'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'Big  gaps    between words    in this sen3tence' $'Big__gaps-between_words-in_this_sen3tence'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'bteet' $'bteet'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'mpsen33temmpleEmexample  Big gaps    between words   o in thce          1nceees' $'mpsen33temmpleEmexample__Big_gaps-between_words-o_in_thce-1nceees'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'BWnAXAh' $'BWnAXAh'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'BWnXAXhEEpxampllX' $'BWnXAXhEEpxampllX'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'senbtence' $'senbtence'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'ampl3tencehhcele' $'ampl3tencehhcele'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'mfKqrpAGAlpleE1' $'mfKqrpAGAlpleE1'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'   A-gaps-B-*_*Bigmpsent3tencee    in this sentence--C -  ' $'-A-gaps-B-*_*Bigmpsent3tencee-in_this_sentence--C_-__'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'  Bigi        ' $'__Bigi-'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'mmpleExA-_B--*_--Cample p 1' $'mmpleExA-_B--*_--Cample_p_1'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xEx     xEA-xEaExae   in thceeen words   o in thce          xample   3' $'-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xEx-xEA-xEaExae-in_thceeen_words-o_in_thce-xample-3'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'smpl   A---a-a-a---bisennmpsen3tencee3tenncein-b-b-c--c-c----x   ece-' $'smpl-A---a-a-a---bisennmpsen3tencee3tenncein-b-b-c--c-c----x-ece-'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'A-Bb-c-c-c---_--C' $'A-Bb-c-c-c---_--C'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'tbsenbtencet' $'tbsenbtencet'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'Big gaps    bet weens    in this senbtenc   A-gapsBmplsExa 1 2 2 mpsen3tenEExceees- e' $'Big_gaps-bet_weens-in_this_senbtenc-A-gapsBmplsExa_1_2_2_mpsen3tenEExceees-_e'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'Exaisennmpsen3tencee3tennceinbet1' $'Exaisennmpsen3tencee3tennceinbet1'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'   xExxEA-xEaExae  Ethcele  1 ' $'-xExxEA-xEaExae__Ethcele__1_'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'Bmpsent3tenceetween words   ' $'Bmpsent3tenceetween_words-'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'A-Bf-*_-mfKqrpAGApleE1C' $'A-Bf-*_-mfKqrpAGApleE1C'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'crdsExamplxe' $'crdsExamplxe'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'betmEx    Epxample 2xaples' $'betmEx-Epxample_2xaples'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'A-gapsBmplsExa' $'A-gapsBmplsExa'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'mmmp' $'mmmp'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $' Big gaps    between words   Big         in ' $'_Big_gaps-between_words-Big-in_'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'   A-B--ExamEA-gapsB-rNfUBspa*_---Caple*_--C   mplEx' $'-A-B--ExamEA-gapsB-rNfUBspa*_---Caple*_--C-mplEx'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'mpsen33temmpleEe          1nceees' $'mpsen33temmpleEe-1nceees'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'senbteenc' $'senbteenc'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'ExapleEx' $'ExapleEx'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'thisebBig' $'thisebBig'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'mpl   A-C-x   ' $'mpl-A-C-x-'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'EamExbetwe    Ethcele  1 enlae' $'EamExbetwe-Ethcele__1_enlae'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'Exa 1 2 2 mpExample  1  Big        sen3tencee' $'Exa_1_2_2_mpExample__1__Big-sen3tencee'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'ebBigmp' $'ebBigmp'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'pBig gap   *_--C     mples    ebSbetween wo rds    in thce' $'pBig_gap-*_--C-mples-ebSbetween_wo_rds-in_thce'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'E   Ethcele  1 enlae' $'E-Ethcele__1_enlae'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'mmmm' $'mmmm'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'mpsen3ttenceemmpple' $'mpsen3ttenceemmpple'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'1nceees' $'1nceees'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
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
