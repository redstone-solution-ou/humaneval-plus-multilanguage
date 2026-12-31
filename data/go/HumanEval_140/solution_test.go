package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, text string, expected string) {
	t.Helper()
	result := FixSpaces(text)
	if result != expected {
		t.Fatalf("case %d: FixSpaces(%q) = %q, expected %q", c, text, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Example", "Example")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "Mudasir Hanif ", "Mudasir_Hanif_")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "Yellow Yellow  Dirty  Fellow", "Yellow_Yellow__Dirty__Fellow")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "Exa   mple", "Exa-mple")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "   Exa 1 2 2 mple", "-Exa_1_2_2_mple")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "Hello,   world!", "Hello,-world!")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "happy 123", "happy_123")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "Hey    there!", "Hey-there!")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "  spaces  every  where  ", "__spaces__every__where__")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "NoSpacesHere", "NoSpacesHere")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "This is  a  test", "This_is__a__test")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "Testing     1  2   3", "Testing-1__2-3")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "Hello World", "Hello_World")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "Hello   World", "Hello-World")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "   Hello World", "-Hello_World")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "This is  a  tesst", "This_is__a__tesst")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "This is  a  tes", "This_is__a__tes")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "This is  a This is  a  tes test", "This_is__a_This_is__a__tes_test")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "Hello r  World", "Hello_r__World")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "This is  a Hello r  World tsesst", "This_is__a_Hello_r__World_tsesst")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "This is  a This is  a  tes test  spaceNoSpacesHere ", "This_is__a_This_is__a__tes_test__spaceNoSpacesHere_")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "Thish is  a  tesst", "Thish_is__a__tesst")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "HelloNoSpacesHere,   world!", "HelloNoSpacesHere,-world!")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "Hey   e there!", "Hey-e_there!")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "happy 123  spaces  every  where  ", "happy_123__spaces__every__where__")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "  spaces  eveThis is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "Hello r  Word", "Hello_r__Word")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "This is  a sst", "This_is__a_sst")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r  WorldHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r__WorldHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "  spaces  eveery  where  ", "__spaces__eveery__where__")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "happy1233", "happy1233")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHeNoSpacesHerello r  WorldHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHeNoSpacesHerello_r__WorldHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "happy 123 p spaces  every  where  ", "happy_123_p_spaces__every__where__")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "  spaces  eveThis is  a This This is  a This is  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__tes_testry__where__")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "Thish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttesst", "Thish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttesst")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "Helleo World", "Helleo_World")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "happyw 123 p spacees  every  where  ", "happyw_123_p_spacees__every__where__")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "Thish is  a  tesHey    there!st", "Thish_is__a__tesHey-there!st")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "happyw 123 p spacees  This is  a sstevery  wher  ", "happyw_123_p_spacees__This_is__a_sstevery__wher__")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "  spaces  every  w here  ", "__spaces__every__w_here__")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Th is is  a This is  a  tes test", "Th_is_is__a_This_is__a__tes_test")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "This is   a This is  a  tes test  spacoeNoSpacesHere ", "This_is-a_This_is__a__tes_test__spacoeNoSpacesHere_")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "  spaces  eveThis is  a This  This is  a This is happy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This__This_is__a_This_is_happy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "Thihappyw 123 p spacees  This is  a sstevery  wher  s is  a Hello r  Woreld tsesst", "Thihappyw_123_p_spacees__This_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHtry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHtry__where__")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "happThis is  a  tessty", "happThis_is__a__tessty")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes test", "This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_test")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "This is Thish is  a  tesHey    there!st a This is  a  tes test  spaceNoSpacesHere ", "This_is_Thish_is__a__tesHey-there!st_a_This_is__a__tes_test__spaceNoSpacesHere_")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "Thish is  asst", "Thish_is__asst")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "  spaces  everThis is  a This is  a  tes testy  where  ", "__spaces__everThis_is__a_This_is__a__tes_testy__where__")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "This is  This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes testa  tes", "This_is__This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_testa__tes")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "  spaces  eveThis tis  a This This is  a This is  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ", "__spaces__eveThis_tis__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, " happyw 123 p spacees  every  where  ", "_happyw_123_p_spacees__every__where__")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "happyw 123 p spacees  This is  a sstevery  whser  ", "happyw_123_p_spacees__This_is__a_sstevery__whser__")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "haappy1233", "haappy1233")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "Testing   Hey   e there!  1  2   3", "Testing-Hey-e_there!__1__2-3")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "Hello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where   Word", "Hello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where-Word")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "Testing   s  1  2   3", "Testing-s__1__2-3")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "Th is is  a This is  a  tes teHello,   world!st", "Th_is_is__a_This_is__a__tes_teHello,-world!st")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "", "")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "ThThis is  a Hello r  World tsesstis is  a sst", "ThThis_is__a_Hello_r__World_tsesstis_is__a_sst")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "This is  This is  a T  spaces  eveThisThh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  his is  a  tes testa  tes", "This_is__This_is__a_T__spaces__eveThisThh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__his_is__a__tes_testa__tes")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "This is  sst", "This_is__sst")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "NoSere", "NoSere")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "ThTthis is  a Hello r  World tsesstis is  a sst", "ThTthis_is__a_Hello_r__World_tsesstis_is__a_sst")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "This is  a This is  a  tes test  spaceNioSpacesHere ", "This_is__a_This_is__a__tes_test__spaceNioSpacesHere_")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "This iis  a sst", "This_iis__a_sst")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "Thihappyw 123 p spacees  Thi s is  a sstevery  wher  s is  a Hello r  Woreld tsesst", "Thihappyw_123_p_spacees__Thi_s_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "This is  a This istest", "This_is__a_This_istest")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  ", "Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "Hello r  Worlld", "Hello_r__Worlld")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "Testing This is  a sst  e there!  1  2   3", "Testing_This_is__a_sst__e_there!__1__2-3")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "ere!st", "ere!st")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "This is  a This is  a  t  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  est", "This_is__a_This_is__a__t__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__est")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "Hhappy 123 p spaces  every  where  ello r  Word", "Hhappy_123_p_spaces__every__where__ello_r__Word")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "He  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where  llo,   wod!", "He__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where__llo,-wod!")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "rCMrcvK", "rCMrcvK")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "This sis  a  tes", "This_sis__a__tes")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testr  where  ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testr__where__")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "  spaThis  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tes testry  where  ", "__spaThis__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tes_testry__where__")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "Th is is  a This is  aHey   e there!  tes test", "Th_is_is__a_This_is__aHey-e_there!__tes_test")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "Thish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  is  a  tesHey    there!st", "Thish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__is__a__tesHey-there!st")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "Hello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word", "Hello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "Th is is  a This is  a  tes teTHello,   world!st", "Th_is_is__a_This_is__a__tes_teTHello,-world!st")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "ThTthis sis  a Hello r ", "ThTthis_sis__a_Hello_r_")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "Thihappyw 123 p  spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHtry  where   spacees  This is  a sstevery  wher  s is  a Hello r  Woreld tsesst", "Thihappyw_123_p__spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHtry__where-spacees__This_is__a_sstevery__wher__s_is__a_Hello_r__Woreld_tsesst")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "  spaces  everThis is  a This is  a  tes tThish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  is  a  tesHey    there!stesty where  ", "__spaces__everThis_is__a_This_is__a__tes_tThish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__is__a__tesHey-there!stesty_where__")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "NoSer", "NoSer")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "Thish Helleo Worldhappyw 123 p spacThis iis  a sstees  every  where  ishappy 123 p spaces  every  where    a  tesHey    there!st", "Thish_Helleo_Worldhappyw_123_p_spacThis_iis__a_sstees__every__where__ishappy_123_p_spaces__every__where-a__tesHey-there!st")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "Hello rr  Word", "Hello_rr__Word")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "Hello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word", "Hello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "HeThis is  a This istestlWlo World", "HeThis_is__a_This_istestlWlo_World")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "NoS", "NoS")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "Testing   Hey   e there!  1  2 This is  a This is  a  tes test  spaceNoSpacesHere   3", "Testing-Hey-e_there!__1__2_This_is__a_This_is__a__tes_test__spaceNoSpacesHere-3")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "  spaces  eveThis is  a This This is  a This is  a This is  a  tes test  spaceNoSpacesHere This is  tes testry  where ", "__spaces__eveThis_is__a_This_This_is__a_This_is__a_This_is__a__tes_test__spaceNoSpacesHere_This_is__tes_testry__where_")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "NSooSerre", "NSooSerre")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "Hello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World happy 12Testing   s  1  2   33  spaces  every  where  tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word", "Hello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_happy_12Testing-s__1__2-33__spaces__every__where__tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "This is  This is  a T  spaces  eveThisTh is is  a This is  a  tes test is  a This  This is  a This ishappy 123  a  tes test  spaceNoSpacesHere is  a  tesHello r   spaces  eveThis is  a This This iThis is  Hey   e there!a This is  a  tes tests  a This is  a  tes test  spaceNoSpacesHellThish isThis is  a Hello r  World tsTesting     1  2   3 a  This is  a ssttessto r   WorldHere is  a  tes testry  where   Word testry  where  his is  a  tes testa  tes", "This_is__This_is__a_T__spaces__eveThisTh_is_is__a_This_is__a__tes_test_is__a_This__This_is__a_This_ishappy_123__a__tes_test__spaceNoSpacesHere_is__a__tesHello_r-spaces__eveThis_is__a_This_This_iThis_is__Hey-e_there!a_This_is__a__tes_tests__a_This_is__a__tes_test__spaceNoSpacesHellThish_isThis_is__a_Hello_r__World_tsTesting-1__2-3_a__This_is__a_ssttessto_r-WorldHere_is__a__tes_testry__where-Word_testry__where__his_is__a__tes_testa__tes")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "Helo r  Worlld", "Helo_r__Worlld")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, " happyw 123 p spacees  every  whhere  ", "_happyw_123_p_spacees__every__whhere__")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "HTh is is  a This is  a  tehappy 123  spaces  everyHello r   spaces  eveThis is  a This This is  a This is  a  tes test  spaceNoSpacesHello r   WorldHere is  a  tes testry  where   Wordo,   world!stey   !", "HTh_is_is__a_This_is__a__tehappy_123__spaces__everyHello_r-spaces__eveThis_is__a_This_This_is__a_This_is__a__tes_test__spaceNoSpacesHello_r-WorldHere_is__a__tes_testry__where-Wordo,-world!stey-!")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "Thish isThis is  a Hello r  World tsTesting 3 a  This is  a ssttesst", "Thish_isThis_is__a_Hello_r__World_tsTesting_3_a__This_is__a_ssttesst")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "   Exa 1 2 2\nmple\tExample   3", "-Exa_1_2_2\nmple\tExample-3")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "   A-B-*_--C   ", "-A-B-*_--C-")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "---a-a-a---b-b-b-c-c-c---", "---a-a-a---b-b-b-c-c-c---")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "Big gaps    between words    in this sentence", "Big_gaps-between_words-in_this_sentence")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "          ", "-")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "    ", "-")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "         ", "-")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "Exa 1 2 2 mple", "Exa_1_2_2_mple")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "Example  1", "Example__1")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "    Example   2", "-Example-2")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "    Example   2    Example   2", "-Example-2-Example-2")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "  E  Example   2", "__E__Example-2")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "this", "this")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "----a-a-a---b-b-b-c-c-c---", "----a-a-a---b-b-b-c-c-c---")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "     ", "-")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "his", "his")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "words", "words")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "ExampleEthisxa3e  1", "ExampleEthisxa3e__1")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "Exx1", "Exx1")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "  his   ", "__his-")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "gaps", "gaps")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "ggaps", "ggaps")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "ggga", "ggga")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "  his    ", "__his-")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "   Ex     2\nmple\tExample   3", "-Ex-2\nmple\tExample-3")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "---a-a-a---b-b-b-c-c-c---     ", "---a-a-a---b-b-b-c-c-c----")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "Example    Example   2    Example   2  1", "Example-Example-2-Example-2__1")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "A-B-*_--C", "A-B-*_--C")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "EEx", "EEx")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "Exa", "Exa")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "   A-B-*_-E-C   Ex     2\nmple\tExample   3", "-A-B-*_-E-C-Ex-2\nmple\tExample-3")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "---a-ac-c---      ", "---a-ac-c----")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "ExampleEthisxa3e", "ExampleEthisxa3e")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "  his     ", "__his-")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "2", "2")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "in", "in")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "  E  Egapsxample   2", "__E__Egapsxample-2")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "  ExampleE  Expample   2", "__ExampleE__Expample-2")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "   Exa 1 2 Exa2\nmple\tExample   3", "-Exa_1_2_Exa2\nmple\tExample-3")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "  E  Ega psxample   2---sa-ac-c---", "__E__Ega_psxample-2---sa-ac-c---")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "ExampleeEthisxa3e", "ExampleeEthisxa3e")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "zPb", "zPb")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3e", "ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3e")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "hsis", "hsis")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "  E  Example  2", "__E__Example__2")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "   A-B-*_-E-C   Ex     2\nmple\tExample  m 3", "-A-B-*_-E-C-Ex-2\nmple\tExample__m_3")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "EExample  1Ex", "EExample__1Ex")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "  his    EExample", "__his-EExample")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "psxample", "psxample")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "ExampleEthitsxa3e", "ExampleEthitsxa3e")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "1", "1")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "----a-aa-a---b-b-b-c-c-c---", "----a-aa-a---b-b-b-c-c-c---")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "---a--a-a---b-b-b-c-c-c---", "---a--a-a---b-b-b-c-c-c---")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "hsExampleEthisxa3es", "hsExampleEthisxa3es")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "Expample", "Expample")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "his  ExampleE  Expample   2", "his__ExampleE__Expample-2")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "sentence", "sentence")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "Exa2", "Exa2")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "   Exa 1 2 2\nmple\tExample   2---sa-ac-c---", "-Exa_1_2_2\nmple\tExample-2---sa-ac-c---")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "   Exa 1 2 Exa2\nmple\tEx3", "-Exa_1_2_Exa2\nmple\tEx3")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "   ", "-")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "   Exa 1 2 2\nmple\tExample 3", "-Exa_1_2_2\nmple\tExample_3")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "ExampleEtEhisxa3e  1", "ExampleEtEhisxa3e__1")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "    E  Ega psxample   2---sa-ac-c--- A-B-*_-E-C   Ex     2\nmple\tExample   3", "-E__Ega_psxample-2---sa-ac-c---_A-B-*_-E-C-Ex-2\nmple\tExample-3")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "hsE2xampleEthisxa3es", "hsE2xampleEthisxa3es")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "Example    Example   2    Examle   2  1", "Example-Example-2-Examle-2__1")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "  hExampleEthitssxa3eis    EExample", "__hExampleEthitssxa3eis-EExample")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "          EEx", "-EEx")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "thits", "thits")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "----a-a-a---b-b-b-c-c-c---ExampleEtEhisxa3e", "----a-a-a---b-b-b-c-c-c---ExampleEtEhisxa3e")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "---a-ac-c---", "---a-ac-c---")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "      psxample EEx", "-psxample_EEx")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "E", "E")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "    his    A-B-*_--C   ", "-his-A-B-*_--C-")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "TnYIFZqaAz", "TnYIFZqaAz")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "between", "between")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "zEx3Pbb", "zEx3Pbb")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "gs", "gs")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "      ", "-")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "---a--a-a---b-b-b-c-c--c---", "---a--a-a---b-b-b-c-c--c---")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "   Ex     2\nmple\tExample   3i", "-Ex-2\nmple\tExample-3i")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "   Exa mpleample   3", "-Exa_mpleample-3")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "  hismpleample     ", "__hismpleample-")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "thitts", "thitts")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "ExampleEt  E  Ega psxample   2---sa-ac-c---h-isxa3e", "ExampleEt__E__Ega_psxample-2---sa-ac-c---h-isxa3e")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "  ", "__")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "  his  hismpleample ", "__his__hismpleample_")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "---a--a-a---b-b-b--c-c-c---", "---a--a-a---b-b-b--c-c-c---")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "word", "word")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "thi  E   Exa 1 2 2\nmple\tExample 3  2", "thi__E-Exa_1_2_2\nmple\tExample_3__2")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "---a-ac-   A-B-*_-E-C   Ex     2\nmple\tExample   3c---", "---a-ac--A-B-*_-E-C-Ex-2\nmple\tExample-3c---")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "Exampl   eEthishiExamlesxa3e  1", "Exampl-eEthishiExamlesxa3e__1")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, " Exx1   ", "_Exx1-")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "ggap", "ggap")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "  hExampleEthitssxa3eis    EExampple", "__hExampleEthitssxa3eis-EExampple")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "E  x3", "E__x3")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "  his  h  hismpleample     ismpleample ", "__his__h__hismpleample-ismpleample_")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "R", "R")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "   Ex     2\nmple\tExample   ExampleEi", "-Ex-2\nmple\tExample-ExampleEi")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "ExampleEtEhisxa3e  1gggaps", "ExampleEtEhisxa3e__1gggaps")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "hsExmampleEthisxa3es", "hsExmampleEthisxa3es")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "ExaxmpleEthitsxa3e", "ExaxmpleEthitsxa3e")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "   Exa 1ExampleEtEhisxe  1gggaps   3", "-Exa_1ExampleEtEhisxe__1gggaps-3")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "gss", "gss")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "           ", "-")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "hhis", "hhis")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "gggga", "gggga")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "Exampl", "Exampl")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "ExampleEtExampl   eEthishiExamlesxa3e  1", "ExampleEtExampl-eEthishiExamlesxa3e__1")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "    his    A-B-*           _--C   ", "-his-A-B-*-_--C-")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "ExampleEtExampl", "ExampleEtExampl")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "hhi---a-a-a---b-b-b-c-c-c---s", "hhi---a-a-a---b-b-b-c-c-c---s")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "---a--a-a---b-b-b-c-c--", "---a--a-a---b-b-b-c-c--")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "Big gaps    between words    i2---sa-ac-c---n this sentence", "Big_gaps-between_words-i2---sa-ac-c---n_this_sentence")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "Exam    Example   2pleEtEhisxa3e  1", "Exam-Example-2pleEtEhisxa3e__1")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "2---sa-ac-c---", "2---sa-ac-c---")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "11", "11")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "dwords", "dwords")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "betweeExampleEthisxa3e  1n", "betweeExampleEthisxa3e__1n")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "hhi---a-a-a---  E  Ega psxample   2---sa-ac-c---b-b-b-c-c-c---s", "hhi---a-a-a---__E__Ega_psxample-2---sa-ac-c---b-b-b-c-c-c---s")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "E  E2---sa-ac-c---b-b-b-c-c-c---sx", "E__E2---sa-ac-c---b-b-b-c-c-c---sx")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "hhi-    his    A-B-*           _--C   --a-a-a---", "hhi--his-A-B-*-_--C---a-a-a---")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "hsExampthitsleEthisxa3es", "hsExampthitsleEthisxa3es")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "ismpleample", "ismpleample")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "hhi---a-a-a---", "hhi---a-a-a---")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "hsExampleEtheisxa3es", "hsExampleEtheisxa3es")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "   Exa mp  leample   3", "-Exa_mp__leample-3")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "ExampleEt  E  Ega psxample   2---sa-ac-c---h-isx", "ExampleEt__E__Ega_psxample-2---sa-ac-c---h-isx")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "EleEatEhisxa3e  1", "EleEatEhisxa3e__1")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "  hs", "__hs")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "---a--a-a---b-      psxample EExb-b-c-c--", "---a--a-a---b--psxample_EExb-b-c-c--")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "s", "s")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "ExExamplampleEthisxa3e", "ExExamplampleEthisxa3e")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "   his  h  hismpleample     ismpleample ", "-his__h__hismpleample-ismpleample_")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "---a-ac-ca---", "---a-ac-ca---")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "  hExa  hsmpleEthitssxa3eis    EExample", "__hExa__hsmpleEthitssxa3eis-EExample")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "A-B-*_  hExampleEthitssxa3eis    EExampple-E-C", "A-B-*___hExampleEthitssxa3eis-EExampple-E-C")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "ExExamplampleEt  E  Example   2hisxggggaa3e", "ExExamplampleEt__E__Example-2hisxggggaa3e")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "---a-a-a----c---     ", "---a-a-a----c----")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "Exampitsxa3e", "Exampitsxa3e")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "----a-a-a---b-hsmpleEthitssxa3eisb-b-c-c-c---", "----a-a-a---b-hsmpleEthitssxa3eisb-b-c-c-c---")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "thtis", "thtis")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "---a-ac-c-thitts-", "---a-ac-c-thitts-")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "hihis", "hihis")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "---a-a  ExampleE  Expample   2  3c---", "---a-a__ExampleE__Expample-2__3c---")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "wo", "wo")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "Exaword", "Exaword")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "thhisis", "thhisis")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "hhi-", "hhi-")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample-C   ", "-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample-C-")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "zPPb", "zPPb")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "EExampple-E-C", "EExampple-E-C")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "E  c-c-c---sx", "E__c-c-c---sx")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "i2---sa-ac-c---n", "i2---sa-ac-c---n")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "    his   Exx1   --C   ", "-his-Exx1---C-")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "ExampleEtEhisxa3e", "ExampleEtEhisxa3e")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "hhi---a-a-a---c-c---s", "hhi---a-a-a---c-c---s")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "Exmpl", "Exmpl")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "3", "3")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "Rhsis", "Rhsis")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "sjRboRkSy", "sjRboRkSy")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "2---sa-ac-c---h-isx", "2---sa-ac-c---h-isx")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "mples", "mples")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "Exa3c---leEtEhisxa3e", "Exa3c---leEtEhisxa3e")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "hsE    his   Exx1   --C   xmampleEthisxa3es", "hsE-his-Exx1---C-xmampleEthisxa3es")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "i2---sa-a-c-c---n", "i2---sa-a-c-c---n")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "   Exa 1 2 Exa2\nmpl", "-Exa_1_2_Exa2\nmpl")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "thi", "thi")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "hsExampleExthisxa3es", "hsExampleExthisxa3es")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "hh", "hh")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "hhhis", "hhhis")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "hsE    his   Exx1   --C   xmampleEthis   Exa mp  leample   3xa3es", "hsE-his-Exx1---C-xmampleEthis-Exa_mp__leample-3xa3es")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "EExample-C", "EExample-C")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "2  2   ", "2__2-")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "2---sa-ac-c---h-isxa3e", "2---sa-ac-c---h-isxa3e")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "3xa3es", "3xa3es")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "his  ExampleE  E3thitssxa3eisxpample   2", "his__ExampleE__E3thitssxa3eisxpample-2")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "Exam", "Exam")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "---a-ac-   A-B-*m_-E-C   Ex     2\nmple\tExample   3c---", "---a-ac--A-B-*m_-E-C-Ex-2\nmple\tExample-3c---")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "2----sa-ac-c---", "2----sa-ac-c---")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "thhiss", "thhiss")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "wodhhi-s", "wodhhi-s")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "FoFlZTDagW", "FoFlZTDagW")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceample 3", "-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceample_3")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "ExampleEtExpampl", "ExampleEtExpampl")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "   Exa 1 2 2\nmple\tExa---a-ac-mple 3", "-Exa_1_2_2\nmple\tExa---a-ac-mple_3")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "   Exa mp  leample   3Example  1", "-Exa_mp__leample-3Example__1")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "Exa---a-ac-mple", "Exa---a-ac-mple")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "sgs", "sgs")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "---a-thits-a-a---b-b-", "---a-thits-a-a---b-b-")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "xmampleEthisxa3es2  ExaxmpleEthitsxa3e3c---", "xmampleEthisxa3es2__ExaxmpleEthitsxa3e3c---")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "his  ExampleE     2", "his__ExampleE-2")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "  ---a-ac-c---       Example   2", "__---a-ac-c----Example-2")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "3c---", "3c---")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "ggagp", "ggagp")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "EFoFlZTDagWE", "EFoFlZTDagWE")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "hs", "hs")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, " p ExaxmpleE  Expample   2", "_p_ExaxmpleE__Expample-2")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "111", "111")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "ggagExampleEtEhisexa3gep", "ggagExampleEtEhisexa3gep")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "   Exal mp  leample   3", "-Exal_mp__leample-3")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "gapshhi---a-a-a---  E  Ega psxample   2---sa-ac-c---b-b-b-c-c-c---s", "gapshhi---a-a-a---__E__Ega_psxample-2---sa-ac-c---b-b-b-c-c-c---s")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "ga Exx1   s", "ga_Exx1-s")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "---a-a-a----c---", "---a-a-a----c---")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "wwo", "wwo")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "   Exa 1ExampleEtEhmisxe  ggaps   3", "-Exa_1ExampleEtEhmisxe__ggaps-3")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "A-B-*", "A-B-*")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "    Example   2    Example words  2", "-Example-2-Example_words__2")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, " Ex3  Ex     2\nmple\tExample   3i", "_Ex3__Ex-2\nmple\tExample-3i")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "thhi", "thhi")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "iin", "iin")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "--a-a-a---", "--a-a-a---")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "his  ExapmpleE  E3thitssxa3eisxpample   2", "his__ExapmpleE__E3thitssxa3eisxpample-2")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "---a-ac-c-a---", "---a-ac-c-a---")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "jgOtGgdMm", "jgOtGgdMm")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "ExampleEt  E  Ega pshhi---a-a-a---b-b-b-c-c-c---sxample   2---sa-ac-c--11-h-isx", "ExampleEt__E__Ega_pshhi---a-a-a---b-b-b-c-c-c---sxample-2---sa-ac-c--11-h-isx")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "1gggaps", "1gggaps")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "-E  c-c-c---sxxample EExb-b-c-c--", "-E__c-c-c---sxxample_EExb-b-c-c--")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "hhi-hhh", "hhi-hhh")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "   Exa 1gaps   3", "-Exa_1gaps-3")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "hsExampleExthi  hssxa3es", "hsExampleExthi__hssxa3es")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "----a--a-a---b-b-b-c-c--c---", "----a--a-a---b-b-b-c-c--c---")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, " p Exax  Expample   2", "_p_Exax__Expample-2")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "ExExameplampleEthisxa3e", "ExExameplampleEthisxa3e")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "thi  E   Exa 1 2 2\nmple\tExampExampleEtle 3  2", "thi__E-Exa_1_2_2\nmple\tExampExampleEtle_3__2")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "hsmpleeEthishiExamlesxa3eEthitssxa3eis", "hsmpleeEthishiExamlesxa3eEthitssxa3eis")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "---a-a-aExampleEt  E -c---hisxa3e--c---", "---a-a-aExampleEt__E_-c---hisxa3e--c---")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "  hExampxleEtEhisxa3e  1ile", "__hExampxleEtEhisxa3e__1ile")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "EleEatEhisxa3e", "EleEatEhisxa3e")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "ExampleEi", "ExampleEi")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "wo_--C", "wo_--C")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "Exampl   eEthish iExamlesxa3e  1", "Exampl-eEthish_iExamlesxa3e__1")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "c-c-c---sxxample", "c-c-c---sxxample")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "   Exple   3", "-Exple-3")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "  his ", "__his_")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "   hi s  h  hismpleample     ismpleample ", "-hi_s__h__hismpleample-ismpleample_")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "gapshhi---a-a-a---  E  Ega psxample   2---sa-ac-c----b-b-b-c-c-c---s", "gapshhi---a-a-a---__E__Ega_psxample-2---sa-ac-c----b-b-b-c-c-c---s")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "  E  Ega psxa   Ex     2\nmple\tExample   3mple   2---sa-ac-c---", "__E__Ega_psxa-Ex-2\nmple\tExample-3mple-2---sa-ac-c---")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "A-B-*_", "A-B-*_")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "     his   Exx1   --C       ", "-his-Exx1---C-")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "sentenceample", "sentenceample")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "ggs", "ggs")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "    Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3", "-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "c-c-c----sx", "c-c-c----sx")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "hsmpleEthitssxa3eis", "hsmpleEthitssxa3eis")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "  his  hi2hisxggggaa3e ", "__his__hi2hisxggggaa3e_")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "----a-ac-c-thitts-", "----a-ac-c-thitts-")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "2   2   ", "2-2-")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "Ex3ampleEtEhisxa3e  1", "Ex3ampleEtEhisxa3e__1")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "his  Exam   A-B-*_-E-C   Ex     2\nmple\tExample  m 3pleE  mE3thitssxa3eisxpample   2", "his__Exam-A-B-*_-E-C-Ex-2\nmple\tExample__m_3pleE__mE3thitssxa3eisxpample-2")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "   Ex     2\nmple---a-a-a----c---\tExample  eEi", "-Ex-2\nmple---a-a-a----c---\tExample__eEi")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceeample 3", "-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceeample_3")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "-E", "-E")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "---a--a-a---b-b-Example  1-c--c---", "---a--a-a---b-b-Example__1-c--c---")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "  E  Ega psxample   2---sa-ac-c-  E  Example   2--", "__E__Ega_psxample-2---sa-ac-c-__E__Example-2--")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, " Exx   Ex     2\nmple\tExamhhple   3i1   ", "_Exx-Ex-2\nmple\tExamhhple-3i1-")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "hsExampleExthi  hssxA-B-*_--Ca3es", "hsExampleExthi__hssxA-B-*_--Ca3es")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "    his    A-B-*          3i1 _--C   ", "-his-A-B-*-3i1__--C-")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "E2---sa-ac-c---b-b-b-c-c-c---sx", "E2---sa-ac-c---b-b-b-c-c-c---sx")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "  E 2 Example   2", "__E_2_Example-2")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "A-B*--*_--C", "A-B*--*_--C")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "gapshhi---a-a-a---", "gapshhi---a-a-a---")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "thi  E   Exa 1 2 2\nmple\tExampExamplE  c-c-c---sxeEtle 3  2", "thi__E-Exa_1_2_2\nmple\tExampExamplE__c-c-c---sxeEtle_3__2")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "cc-cggs-c---sxxcample", "cc-cggs-c---sxxcample")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "hhi---a-a-a---b-b-b--c-c-c---s", "hhi---a-a-a---b-b-b--c-c-c---s")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "sggs", "sggs")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "  EExb-b-c-c--  Example   2", "__EExb-b-c-c--__Example-2")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "ss", "ss")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "   Eexa 1 2 2\nmple\tExample 3", "-Eexa_1_2_2\nmple\tExample_3")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "gapshhi---a-2---sa-ac-c---hisxa3e---", "gapshhi---a-2---sa-ac-c---hisxa3e---")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "mple---a-a-a----c---", "mple---a-a-a----c---")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "xmampleEthisxa3es", "xmampleEthisxa3es")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "ggss", "ggss")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "E E x3", "E_E_x3")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "sjRboRkS", "sjRboRkS")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "  his   hi2hisxgEleEatEhisxa3egggaa3e ", "__his-hi2hisxgEleEatEhisxa3egggaa3e_")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "EEE", "EEE")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "ExampleEtExampl   eEthishiExamlesxa3e  e1", "ExampleEtExampl-eEthishiExamlesxa3e__e1")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "hhh", "hhh")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "   his     ", "-his-")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "22--", "22--")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "   3", "-3")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "---a--a-a---b-b-b-c-bismpleample", "---a--a-a---b-b-b-c-bismpleample")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "c-c-c---sxxamplthi  E   Exa 1 2 2\nmple\tExampExampleEtle 3  2e", "c-c-c---sxxamplthi__E-Exa_1_2_2\nmple\tExampExampleEtle_3__2e")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "   A-B-*_-E-C   Ex     2\nmple\tExamp1gggapsle  m 3", "-A-B-*_-E-C-Ex-2\nmple\tExamp1gggapsle__m_3")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "Examle", "Examle")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "    Example   2    Example words  22", "-Example-2-Example_words__22")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "tshitts", "tshitts")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "2---sssa-ac-c---h-isxa3e", "2---sssa-ac-c---h-isxa3e")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "his  ExExampl   eEthishiExamlesxa3e  1ampleE  Expample   2", "his__ExExampl-eEthishiExamlesxa3e__1ampleE__Expample-2")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "Examhhple", "Examhhple")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "hsE", "hsE")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "hisExampBig gaps    between words    in this sentenceleEthisxa3es", "hisExampBig_gaps-between_words-in_this_sentenceleEthisxa3es")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "ExampleEtEhisx", "ExampleEtEhisx")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "senteExamplnce", "senteExamplnce")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, " p ExaxmpleE  Expample a  2", "_p_ExaxmpleE__Expample_a__2")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "dwoc-c-c---sxeEtlerds", "dwoc-c-c---sxeEtlerds")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "Exal", "Exal")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "hsmpleeEthishiExame1lesxa3eEthitssxa3eis", "hsmpleeEthishiExame1lesxa3eEthitssxa3eis")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "E sc-c-c---sx", "E_sc-c-c---sx")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "worrd", "worrd")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "Exam    Example   2pleEA-B-*_-E-CtEhisxa3e  1", "Exam-Example-2pleEA-B-*_-E-CtEhisxa3e__1")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "Eexa", "Eexa")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "betweeExasxa3e  1n", "betweeExasxa3e__1n")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "sss", "sss")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "ExampleEtEhis3xa3e", "ExampleEtEhis3xa3e")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "   A-B-*_-E-C   Ex     2\nmple\tExampsenteExamplnce1gggapsle  m 3", "-A-B-*_-E-C-Ex-2\nmple\tExampsenteExamplnce1gggapsle__m_3")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "2---sa-ac-c-Exax--", "2---sa-ac-c-Exax--")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "Eampl", "Eampl")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "IclExampleEthisxa3e  1", "IclExampleEthisxa3e__1")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "---a--a-a---b-b--Example  1-c--c---", "---a--a-a---b-b--Example__1-c--c---")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "bet3e  1n", "bet3e__1n")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "---a-a--a----c---", "---a-a--a----c---")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "hsExampleExthi ExampleEi hssxA-B-*_--Ca3es", "hsExampleExthi_ExampleEi_hssxA-B-*_--Ca3es")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "EExx", "EExx")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "IclExample", "IclExample")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "fwlMxhGm", "fwlMxhGm")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, " sentenceleEthisxa3esc-c---", "_sentenceleEthisxa3esc-c---")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "hjnY", "hjnY")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "2   2", "2-2")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "2hsExampleExtEleEatEhisxa3e  1hi2--", "2hsExampleExtEleEatEhisxa3e__1hi2--")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "ga", "ga")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "    Example   2    Exampxle   2", "-Example-2-Exampxle-2")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "ExamxpbetweeExasxa3e  1nl", "ExamxpbetweeExasxa3e__1nl")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "---a-thits-a-a- sentenceleEthisxa3esc-c-----b-b-", "---a-thits-a-a-_sentenceleEthisxa3esc-c-----b-b-")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "ybsTcN", "ybsTcN")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "dw   his     ords", "dw-his-ords")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "2---sa-ac--c---", "2---sa-ac--c---")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "htsExampthitsleEthisxa3es", "htsExampthitsleEthisxa3es")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "hsihis", "hsihis")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "ihihis", "ihihis")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "  E  ExaExx2", "__E__ExaExx2")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "---a-thits-a-a- sentenceleEthisxa3esc-c-----bggagp-b-", "---a-thits-a-a-_sentenceleEthisxa3esc-c-----bggagp-b-")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "EExampple", "EExampple")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "Exmp---a--a-a---b-b-Examplel", "Exmp---a--a-a---b-b-Examplel")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, " sRentenceleEthisxa3esc-c--", "_sRentenceleEthisxa3esc-c--")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "-   ", "--")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "ExampleEmtExampl   eEthishiExamlesxa3e  e1", "ExampleEmtExampl-eEthishiExamlesxa3e__e1")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "  ExampleE  Expamplp2", "__ExampleE__Expamplp2")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "---a-thits-a-a- sentenceleEthisxa3esc-c-----his  ExampleE  Expample   2b-b-", "---a-thits-a-a-_sentenceleEthisxa3esc-c-----his__ExampleE__Expample-2b-b-")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "Exampthhisisa3e", "Exampthhisisa3e")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "--C", "--C")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "KsMcxuu", "KsMcxuu")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "ce-c-c---sxxample", "ce-c-c---sxxample")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "22  2   ", "22__2-")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "_--C", "_--C")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "EExpampl", "EExpampl")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "xmamspleEthisxae3es", "xmamspleEthisxae3es")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "-ExapmpleEc-thitts-", "-ExapmpleEc-thitts-")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "his  Exam   A-B-*_-E-C   Ex     2\nmple\tExample  m 3pleE  mE3thitssxa3ei   2", "his__Exam-A-B-*_-E-C-Ex-2\nmple\tExample__m_3pleE__mE3thitssxa3ei-2")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "ple", "ple")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "3Example    Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3", "3Example-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "ExampleEtExampl   eEthishiExamlesxa3e p e1", "ExampleEtExampl-eEthishiExamlesxa3e_p_e1")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "1gapszzPPb", "1gapszzPPb")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "DQaiLlVsgN", "DQaiLlVsgN")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample  hismpleample     -C   ", "-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample__hismpleample--C-")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "ExamplhsEteEthitsxa3e", "ExamplhsEteEthitsxa3e")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "ExampleEt  E  Ega psxample   2---sa-abetweeExasxa3e  1n-isx", "ExampleEt__E__Ega_psxample-2---sa-abetweeExasxa3e__1n-isx")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "Ku   A-B-*_-E-C    Ex     2\nmple\tExample   3Mcxuu", "Ku-A-B-*_-E-C-Ex-2\nmple\tExample-3Mcxuu")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "ssgs", "ssgs")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "---a-thits-a-a- sentenceleEt p ExaxmpleE  Expample a  2-b-b-", "---a-thits-a-a-_sentenceleEt_p_ExaxmpleE__Expample_a__2-b-b-")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "ExaxmpleEthitsxa3e3c---", "ExaxmpleEthitsxa3e3c---")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "ExampleEt   E  Ega pshhi---a-a-a---b-ggsb-b-c-c-c---sxample   2---sa-ac-c--11-h-isx", "ExampleEt-E__Ega_pshhi---a-a-a---b-ggsb-b-c-c-c---sxample-2---sa-ac-c--11-h-isx")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "sentenceleEthisxa3esc-c---", "sentenceleEthisxa3esc-c---")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "thmple", "thmple")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "ssss", "ssss")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "cc-cggss-c---sxxcample", "cc-cggss-c---sxxcample")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "Ku   A-B-*_-E-C    Ex     2\nmple\tExample   cc-cggs-c---sxxcample3Mcxuu", "Ku-A-B-*_-E-C-Ex-2\nmple\tExample-cc-cggs-c---sxxcample3Mcxuu")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "  hExampleEthitssxa3eis Ex3ampleEtEhisxa3e  1   EExample", "__hExampleEthitssxa3eis_Ex3ampleEtEhisxa3e__1-EExample")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "sentenceleEthisxa3esc-c-----his", "sentenceleEthisxa3esc-c-----his")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "3Mcxu     u", "3Mcxu-u")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "gsss", "gsss")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "   A-B-*_-E-C   Ex    hismpleamplegapsle  m 3", "-A-B-*_-E-C-Ex-hismpleamplegapsle__m_3")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "---a-thits-a-a  his    ---b-b-", "---a-thits-a-a__his----b-b-")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "zExmplPb", "zExmplPb")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "EExammle", "EExammle")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "---a-a  ExampleE  Exp-ample   2  3c---", "---a-a__ExampleE__Exp-ample-2__3c---")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "EF2---sa-ac-c--11-h-isxoFlZTDagWE", "EF2---sa-ac-c--11-h-isxoFlZTDagWE")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "  his EF2---sa-ac-c--11-h-isxoFlZTDagWE", "__his_EF2---sa-ac-c--11-h-isxoFlZTDagWE")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "hExampleEthitssxa3eis", "hExampleEthitssxa3eis")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "hsExampaleEtheisxa3es", "hsExampaleEtheisxa3es")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "h", "h")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "T", "T")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "_wo_--C", "_wo_--C")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "2hsExampleExtEleEatEh-isxa3e  1hi2--", "2hsExampleExtEleEatEh-isxa3e__1hi2--")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "A-B---C", "A-B---C")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "2hsExampleExtEleEatEh-is-", "2hsExampleExtEleEatEh-is-")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "   Ex     2ple   3i", "-Ex-2ple-3i")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "his  ExampleE      2", "his__ExampleE-2")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "  his   ExampExampleEtle EExample", "__his-ExampExampleEtle_EExample")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "mE3thitssxa3eisxpample", "mE3thitssxa3eisxpample")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssx   A-B-*_-E-C   Ex     2\nmple\tExample  m 3a3eis    EExample-C   ", "-his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssx-A-B-*_-E-C-Ex-2\nmple\tExample__m_3a3eis-EExample-C-")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "c-c-c---sxxamplthi  E   Exa2 2\nmple\tExampExampleEtle 3  2e", "c-c-c---sxxamplthi__E-Exa2_2\nmple\tExampExampleEtle_3__2e")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "    his   Exx1 Exa2--C   ", "-his-Exx1_Exa2--C-")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "2pleEtEhisxa3e", "2pleEtEhisxa3e")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "xal", "xal")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "    Example   2     Example words  22", "-Example-2-Example_words__22")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "Examxpbetw--CeeExasxa3e  1nl", "Examxpbetw--CeeExasxa3e__1nl")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "hhi---a-a-a---b-b-bKu-c-c-c---s", "hhi---a-a-a---b-b-bKu-c-c-c---s")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "2----sa-aciin-c---", "2----sa-aciin-c---")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "rpfY", "rpfY")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "c-c-c---sxeEtle", "c-c-c---sxeEtle")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "---a--a-a---b-b-Example", "---a--a-a---b-b-Example")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "----a-aa-a2-b-b-c-c-c---", "----a-aa-a2-b-b-c-c-c---")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "Examxpbetweel", "Examxpbetweel")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "ExampExamplE", "ExampExamplE")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "wodhhi-ws", "wodhhi-ws")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "1ileExBig", "1ileExBig")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, " ExampleEtEhisx  Exa mp  leample   3", "_ExampleEtEhisx__Exa_mp__leample-3")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "2hsExampleEis-", "2hsExampleEis-")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "zExmbplPb", "zExmbplPb")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "2  2---a-a--a----c---   ", "2__2---a-a--a----c----")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e", "----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "2---sa-abetweeExasxa3e", "2---sa-abetweeExasxa3e")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "Ega", "Ega")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, " ExampleEtEhis  his   ExampExampleEtle EExamplex  Exa mp  lmeample   3", "_ExampleEtEhis__his-ExampExampleEtle_EExamplex__Exa_mp__lmeample-3")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "---a--ba-a---b-b-b-c-bismpleample", "---a--ba-a---b-b-b-c-bismpleample")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "beteweeExasxa3e  1n", "beteweeExasxa3e__1n")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "Exa1ExampleEtEhmisxemple  1", "Exa1ExampleEtEhmisxemple__1")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "hhi----a-thits-a-a- sentenceleEthisxa3esc-c-----bggagp-b-hhh", "hhi----a-thits-a-a-_sentenceleEthisxa3esc-c-----bggagp-b-hhh")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "3pleE", "3pleE")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "wordss", "wordss")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "---a-a", "---a-a")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "Exa3c--i-leEtEhisxa3e", "Exa3c--i-leEtEhisxa3e")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "EExam  E  ExaExx2ple  1Ex", "EExam__E__ExaExx2ple__1Ex")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "hhihh", "hhihh")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "---a---b-b-b-c-c-c---ExampleEtEhisxa3e", "---a---b-b-b-c-c-c---ExampleEtEhisxa3e")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "plethmple", "plethmple")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "xalxmamspleEhhhi---a-a-a---b-b-b--c-c-c---sthisxae3es", "xalxmamspleEhhhi---a-a-a---b-b-b--c-c-c---sthisxae3es")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "g    his    A-B-*_--C   gs", "g-his-A-B-*_--C-gs")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "hiss", "hiss")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "n", "n")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "gsentencele-a---", "gsentencele-a---")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "PzPPb", "PzPPb")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "2---sa-ac---c---", "2---sa-ac---c---")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "3Example", "3Example")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "  hjnYExample", "__hjnYExample")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "--CC", "--CC")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "---a--a-a---b-", "---a--a-a---b-")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "--CExampleEmtExamplC", "--CExampleEmtExamplC")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "Examxpbe2   2tw--CeeExasxa3e  1nl", "Examxpbe2-2tw--CeeExasxa3e__1nl")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "22EExample-C--", "22EExample-C--")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "     his   Exx1   --C       d", "-his-Exx1---C-d")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "EExc-c-c---sxeEtlepampl", "EExc-c-c---sxeEtlepampl")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3eE", "ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3eE")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "1   Exa 1 2 2\nmple\tExBig gaps    between words    i2---sa-ac-c---n this sentenceample 3aps", "1-Exa_1_2_2\nmple\tExBig_gaps-between_words-i2---sa-ac-c---n_this_sentenceample_3aps")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "hExampxleEtEhisxa3e", "hExampxleEtEhisxa3e")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "sentenceleEthicsxa3esc-c---", "sentenceleEthicsxa3esc-c---")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "mplees", "mplees")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "   Ex     2\nmple\tExample   ExmampleEi", "-Ex-2\nmple\tExample-ExmampleEi")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "         Example   2    Example   2   Exa 1ExampleEtEhisxe  1gggaps   3      ", "-Example-2-Example-2-Exa_1ExampleEtEhisxe__1gggaps-3-")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "gW", "gW")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "htsExampthitsleEthisxahhi---a-a-a---b-b-bKu-c-c-c---s3es", "htsExampthitsleEthisxahhi---a-a-a---b-b-bKu-c-c-c---s3es")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "i2---s-a-a-c-c---n", "i2---s-a-a-c-c---n")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "sentenceleEt3mplehicsxa3esc-c---", "sentenceleEt3mplehicsxa3esc-c---")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "---a--a-a---b-b-b-c-c----", "---a--a-a---b-b-b-c-c----")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "  his  h  hismplhsExampleExthi ExampleEi hssxA-B-*_--Ca3eseample     ismpleample ", "__his__h__hismplhsExampleExthi_ExampleEi_hssxA-B-*_--Ca3eseample-ismpleample_")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "wordrd", "wordrd")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "thitExampExampleEtles", "thitExampExampleEtles")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "   A-B-*_-E- C   Ex     2\nmple\t    E  Ega psxample   2---sa-ac-c--- A-B-*_-E-C   Ex     2\nmple\tExample   3ampsenteExamplnce1gggapsle  m 3", "-A-B-*_-E-_C-Ex-2\nmple\t-E__Ega_psxample-2---sa-ac-c---_A-B-*_-E-C-Ex-2\nmple\tExample-3ampsenteExamplnce1gggapsle__m_3")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "  E  xaExx2", "__E__xaExx2")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "xaE sentenceleEthisxa3esc-c---", "xaE_sentenceleEthisxa3esc-c---")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "zP----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e", "zP----a-a-a---b-b-b-c-c-c---ExamplceEtEhisxa3e")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "tsthitts", "tsthitts")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "3apswd", "3apswd")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "ExExamplampleEt  E  Example   2hisxggaa3e", "ExExamplampleEt__E__Example-2hisxggaa3e")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "thitteEthishts", "thitteEthishts")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "A-B-*m_-E-C", "A-B-*m_-E-C")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "sentenceleEthisxaa3es", "sentenceleEthisxaa3es")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "ExampleEt  E  Ega psxample   2---sa-ac-c---hisxa3e-C", "ExampleEt__E__Ega_psxample-2---sa-ac-c---hisxa3e-C")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "3thitssx", "3thitssx")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "---E  c-c-c---sxxample EExb-b-c-c----a-a-a---b-b-b-c-c-c---ExamapleEtEhisxa3e", "---E__c-c-c---sxxample_EExb-b-c-c----a-a-a---b-b-b-c-c-c---ExamapleEtEhisxa3e")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "    Examp2pleEtEhisxa3eExample   2", "-Examp2pleEtEhisxa3eExample-2")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "s3thitssxa3eis", "s3thitssxa3eis")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "    his    A-BA-B-*_  hExampleEthitssxa3eis    EExampple-E-C-*           _--C   ", "-his-A-BA-B-*___hExampleEthitssxa3eis-EExampple-E-C-*-_--C-")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "  hExampleEthitssxahsE2xampleEthisxa3es3eis    EExam", "__hExampleEthitssxahsE2xampleEthisxa3es3eis-EExam")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "1ampleE", "1ampleE")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "mE3tshitssxa3eisxpample", "mE3tshitssxa3eisxpample")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "2---sa-ac-c--  Exx1   -h-isxa3e", "2---sa-ac-c--__Exx1--h-isxa3e")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "   shis     ", "-shis-")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "A-B-*mA_-E-C", "A-B-*mA_-E-C")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "ExExamplampleEt  E  Example   2hisx", "ExExamplampleEt__E__Example-2hisx")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "ithits", "ithits")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "---a--a-a---b-   Ex     2\nmple\tExample   ExmampleEib-b--c-c-c---", "---a--a-a---b--Ex-2\nmple\tExample-ExmampleEib-b--c-c-c---")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "hismpleamplegapsle", "hismpleamplegapsle")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "nn", "nn")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "hsE    his   Exx1   --CE   xmampleEthisxa3es", "hsE-his-Exx1---CE-xmampleEthisxa3es")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "Exeamggapsle", "Exeamggapsle")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, " s ExampleeEthisxa3e", "_s_ExampleeEthisxa3e")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "ExampsenteExamplnce1gggapsle", "ExampsenteExamplnce1gggapsle")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "bExametweeExasxa3e  1n", "bExametweeExasxa3e__1n")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "---a--a-a---b-   Ex     2\nmple\tExample   ExmampleEib-b--cc-c-c---", "---a--a-a---b--Ex-2\nmple\tExample-ExmampleEib-b--cc-c-c---")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "E1ExampleEtEhisxeaEzExmplPbEEE", "E1ExampleEtEhisxeaEzExmplPbEEE")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "   Exa 1ExampleEtEEhmisxe  ggaps   3", "-Exa_1ExampleEtEEhmisxe__ggaps-3")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "gaTnYIFZqaAzpshhi---a-a-a---", "gaTnYIFZqaAzpshhi---a-a-a---")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "2-    his     A-B-*_-E-C   Ex     2\nmple\tExample  m 3thitssxa3eis    EExample-C   --sa-ac---c---", "2--his-A-B-*_-E-C-Ex-2\nmple\tExample__m_3thitssxa3eis-EExample-C---sa-ac---c---")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "    his    A-BA-B-*_  hEx  hExampleEthitssxa3eis    EExamppleampleEthitssxa3eis    EExampple-E-C-*           _--C   ", "-his-A-BA-B-*___hEx__hExampleEthitssxa3eis-EExamppleampleEthitssxa3eis-EExampple-E-C-*-_--C-")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "cc-cggss-c---sxxcgapshhi---a-2---sa-ac-c---hisxa3e----ample", "cc-cggss-c---sxxcgapshhi---a-2---sa-ac-c---hisxa3e----ample")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "   A-B-*_-E-C   Ex     2\nmple\tExample  E  c-c-c---sx3", "-A-B-*_-E-C-Ex-2\nmple\tExample__E__c-c-c---sx3")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "ExpampA-B-*_le", "ExpampA-B-*_le")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "2hsExampleExtEleEasRentenceleEthisxa3esc-c--tE2   2h-is-", "2hsExampleExtEleEasRentenceleEthisxa3esc-c--tE2-2h-is-")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "sRentenceleEthisxa3esc-c--", "sRentenceleEthisxa3esc-c--")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "thitExmE3thitssxa3eisxpampleampExampleEtles", "thitExmE3thitssxa3eisxpampleampExampleEtles")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "hisExampBig gaps    between words    in this sentenceleEthisxa3 es", "hisExampBig_gaps-between_words-in_this_sentenceleEthisxa3_es")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "   Ex     22\nmple\tExample   3", "-Ex-22\nmple\tExample-3")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "Exa-E", "Exa-E")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "hhis2---sa-ac-c---h-isx", "hhis2---sa-ac-c---h-isx")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "2---sa-ac-c-i--h-isxa3e", "2---sa-ac-c-i--h-isxa3e")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, " ", "_")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, " a b c ", "_a_b_c_")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, " a  b  c ", "_a__b__c_")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "        ", "-")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, " a   b c  ", "_a-b_c__")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "ABC", "ABC")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "1 2 3", "1_2_3")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "\u767e\u5ea6\u662f\u4e2d\u56fd\u6700\u5927\u7684\u641c\u7d22\u5f15\u64ce", "\u767e\u5ea6\u662f\u4e2d\u56fd\u6700\u5927\u7684\u641c\u7d22\u5f15\u64ce")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "Big gaps    between words    in thce", "Big_gaps-between_words-in_thce")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Big gaps    between words    in this sen3tence", "Big_gaps-between_words-in_this_sen3tence")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "  Big gaps    between words    in thce      ", "__Big_gaps-between_words-in_thce-")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "        mple", "-mple")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "  Big        ", "__Big-")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "mple", "mple")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "  Big gaps    between words    Big gaps    between words    in this sen3tencein thce          ", "__Big_gaps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "  Big            Example   2", "__Big-Example-2")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "Exa 1 2 2 mplle", "Exa_1_2_2_mplle")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "   gaps", "-gaps")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "wor  Big gaps    between words    Big gaps    between words    in this sen3tencein thce          ds", "wor__Big_gaps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-ds")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "thce", "thce")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "mmple", "mmple")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "   Example  1 ", "-Example__1_")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "    Example 2", "-Example_2")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "sen3tence", "sen3tence")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "mmpleExample  1", "mmpleExample__1")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "  Big            ExamExaple   2", "__Big-ExamExaple-2")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "Big", "Big")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "     Example   2   ", "-Example-2-")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "Exa 1 2 2 mpsen3tencee", "Exa_1_2_2_mpsen3tencee")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "ExamExaple", "ExamExaple")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "Exxa", "Exxa")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "   A-BExample   ", "-A-BExample-")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, " Big gaps    between words    in thce  ", "_Big_gaps-between_words-in_thce__")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "Big gap        mples    between words    in thce", "Big_gap-mples-between_words-in_thce")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "     gaps A-B-*_--C   ", "-gaps_A-B-*_--C-")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "sen3tencein", "sen3tencein")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "se3n3tence", "se3n3tence")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "Big gaps    between words     in this sen3tence", "Big_gaps-between_words-in_this_sen3tence")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "mmpleExample", "mmpleExample")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "mplExa 1 2 2 mpsen3tenceees", "mplExa_1_2_2_mpsen3tenceees")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "Exa 1 2 2 mpl  Big            ExamExaple   2e", "Exa_1_2_2_mpl__Big-ExamExaple-2e")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "mmpleE1", "mmpleE1")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "   A-B-*_--C  Big gaps    between words    in this sen3tence- ", "-A-B-*_--C__Big_gaps-between_words-in_this_sen3tence-_")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "   A-gapsB-*_--C   ", "-A-gapsB-*_--C-")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "t Big gaps    between words    in thce  his", "t_Big_gaps-between_words-in_thce__his")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "Exa 1 2 2 mpExample  1sen3tencee", "Exa_1_2_2_mpExample__1sen3tencee")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "  Big gaps    between words    in thce      fKqrpAGA", "__Big_gaps-between_words-in_thce-fKqrpAGA")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "EExample  1", "EExample__1")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "  Big gaps    between words   o in thce      ", "__Big_gaps-between_words-o_in_thce-")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "th   Exa 1 2 2\nmple\tExample   3s", "th-Exa_1_2_2\nmple\tExample-3s")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "BiBg", "BiBg")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "mfKqrpAGApleE1", "mfKqrpAGApleE1")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "EExampEle  1", "EExampEle__1")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "BWnXAhX", "BWnXAhX")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "                    ", "-")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "sen3tenncein", "sen3tenncein")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "EExa", "EExa")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "Ex     mmpleE1   ample  1", "Ex-mmpleE1-ample__1")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "mpsen3tenceees", "mpsen3tenceees")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, " Big gap        mples    between words    in thce", "_Big_gap-mples-between_words-in_thce")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "   A-gaps-B-*_*--C   ", "-A-gaps-B-*_*--C-")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "  Big gaps    between words   o in thce          ", "__Big_gaps-between_words-o_in_thce-")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "Ex    Example 2xa", "Ex-Example_2xa")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "EExample", "EExample")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "   A-gaps-B-*_*s--C   ", "-A-gaps-B-*_*s--C-")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "         sen3tenncein", "-sen3tenncein")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "   le   ", "-le-")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "Exa 1 2 2 m", "Exa_1_2_2_m")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "tthhce", "tthhce")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "Exa 1 2 2 mpsent3tencee", "Exa_1_2_2_mpsent3tencee")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "Exa 1 2  2 m", "Exa_1_2__2_m")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "   A-B-*_--C   mplExa", "-A-B-*_--C-mplExa")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "A-gapsB-*_--C", "A-gapsB-*_--C")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "BWnXAh", "BWnXAh")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "fKqrpAGA", "fKqrpAGA")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "Exa 1 2 2 mp", "Exa_1_2_2_mp")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "Big gaps    bet ween words    in this sentence", "Big_gaps-bet_ween_words-in_this_sentence")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "se3n3ntence", "se3n3ntence")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "EExa 1 2 2 mpsent3tencee2xa", "EExa_1_2_2_mpsent3tencee2xa")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "    ExampleEx    Example 2xa 2", "-ExampleEx-Example_2xa_2")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "   A-B--*_--C   mplExa", "-A-B--*_--C-mplExa")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "se3n           3tence", "se3n-3tence")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "Exa 1 2 2 mpl  Big            ExamExa 1 2 2 me", "Exa_1_2_2_mpl__Big-ExamExa_1_2_2_me")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "ample", "ample")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "th   Exae 1 2 2\nmple\tExample   3s", "th-Exae_1_2_2\nmple\tExample-3s")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "BBig", "BBig")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "   A-x   ", "-A-x-")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "   A-gapsB- ", "-A-gapsB-_")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "ExxEa", "ExxEa")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "     gEExampleaps A-B-*_--C   ", "-gEExampleaps_A-B-*_--C-")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "sen3tence-", "sen3tence-")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "Bg", "Bg")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "    2", "-2")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "ExxA-xEa", "ExxA-xEa")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "                   ", "-")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "mplExa", "mplExa")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, " Big gaps    between words   Big         in thce  ", "_Big_gaps-between_words-Big-in_thce__")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "ttse3n           3tencehhce", "ttse3n-3tencehhce")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "EEpxample", "EEpxample")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "A-gapsB-**_--C", "A-gapsB-**_--C")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "pBig gap        mples    between wo rds    in thce", "pBig_gap-mples-between_wo_rds-in_thce")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "  Big            Exaple   2", "__Big-Exaple-2")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "m", "m")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "sce", "sce")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "EEpxampl", "EEpxampl")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "xExxEA-xEa", "xExxEA-xEa")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "2xa", "2xa")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "ExamExaplae", "ExamExaplae")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "mmpleEmexample  Big gaps    between words   o in thce          1", "mmpleEmexample__Big_gaps-between_words-o_in_thce-1")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "Big 3tenceds    in thce", "Big_3tenceds-in_thce")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "gap", "gap")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "   A-B-*---a-a-a---b-b-b-c-c-c---_--C   ", "-A-B-*---a-a-a---b-b-b-c-c-c---_--C-")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "ExamEA-gapsB-*_---Caple", "ExamEA-gapsB-*_---Caple")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "isenn3tenncein ", "isenn3tenncein_")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "   le    ", "-le-")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "me", "me")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "ggasen3tenceinp", "ggasen3tenceinp")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "Ex    Examplxe 2xa", "Ex-Examplxe_2xa")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "BWnnX", "BWnnX")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "EEpxampl     ", "EEpxampl-")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "tthhcewords", "tthhcewords")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "A-_B--*_--C", "A-_B--*_--C")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "    le    ", "-le-")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "EEx  a", "EEx__a")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "     gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps A-B-*_--C   ", "-gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps_A-B-*_--C-")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "bet", "bet")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "  Big   Exa 1 2 2\nmple\tExample   3        ", "__Big-Exa_1_2_2\nmple\tExample-3-")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "mpl   A-x   ", "mpl-A-x-")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "thh", "thh")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "   x Example   2", "-x_Example-2")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "mplExa 1 2 2 mpsen3tenEExceees", "mplExa_1_2_2_mpsen3tenEExceees")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "A-gapsB--**_--C", "A-gapsB--**_--C")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "  Big gaps    between words    A-xin thce      fKqrpAGA", "__Big_gaps-between_words-A-xin_thce-fKqrpAGA")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "   x Example   2gap", "-x_Example-2gap")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "A-gapsB-", "A-gapsB-")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "mm", "mm")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "Big gaps    bet ween words    in this senbtence", "Big_gaps-bet_ween_words-in_this_senbtence")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "3tenceds", "3tenceds")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "2e", "2e")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "     gaps A-B-*_--C  msen3tenceinp thce", "-gaps_A-B-*_--C__msen3tenceinp_thce")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "     gaps A-B-*_--C  msen3tenceinp thcae", "-gaps_A-B-*_--C__msen3tenceinp_thcae")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "mpscelle", "mpscelle")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "se3n", "se3n")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "Exaa", "Exaa")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "    A-gapsB- ", "-A-gapsB-_")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "EEExa 1 2 2 mpl  Big            ExamExaple   2e", "EEExa_1_2_2_mpl__Big-ExamExaple-2e")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "ExamExbetweenlae", "ExamExbetweenlae")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "   Exa 1 2 2\nmple\tE  Big gaps    between words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-between_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "isenn3tenncein", "isenn3tenncein")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "     ExampleEx    Example 2xa 2", "-ExampleEx-Example_2xa_2")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "BWn  Big        XAh", "BWn__Big-XAh")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "ExampleEx", "ExampleEx")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "ggasen3tenceinpsce", "ggasen3tenceinpsce")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "Big gaps    bet ween words    in this senbtenc   A-gapsB- e", "Big_gaps-bet_ween_words-in_this_senbtenc-A-gapsB-_e")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "   x ExamEEpxample 2", "-x_ExamEEpxample_2")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "  in thce          ", "__in_thce-")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "2Big gaps    between words    in thcee", "2Big_gaps-between_words-in_thcee")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "tbet", "tbet")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "sen3tencte", "sen3tencte")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "A-gapsB--**_--C Big gap        mples    between words    in thce", "A-gapsB--**_--C_Big_gap-mples-between_words-in_thce")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "Big gaps    between wocrds     in this sen3tence", "Big_gaps-between_wocrds-in_this_sen3tence")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "  Big   1 2 2\nmple\tExample   3 ", "__Big-1_2_2\nmple\tExample-3_")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "sen3tenecein", "sen3tenecein")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "2xExa 1 2 2 mpsen3tenceea", "2xExa_1_2_2_mpsen3tenceea")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "A-gaps-B-*_*--C", "A-gaps-B-*_*--C")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "isennmpsen3tencee3tenncein ", "isennmpsen3tencee3tenncein_")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "mpsen3tenceeees", "mpsen3tenceeees")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "mpsent3tencee2xa", "mpsent3tencee2xa")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "A-gapsB--**_--C Big gap        mples    between words    in thceEExample", "A-gapsB--**_--C_Big_gap-mples-between_words-in_thceEExample")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "betmples", "betmples")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "  Big ga ps    between words    Big gaps    between words    in this sen3tencein thce          ", "__Big_ga_ps-between_words-Big_gaps-between_words-in_this_sen3tencein_thce-")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "Exa 1 2 2 mpsen32tencee", "Exa_1_2_2_mpsen32tencee")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "Big gaps    between words   ", "Big_gaps-between_words-")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "pBiggap", "pBiggap")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "mpsen3tenEExceees", "mpsen3tenEExceees")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "rds", "rds")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "BiBgg", "BiBgg")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "mmpleExample  ExampleEx1", "mmpleExample__ExampleEx1")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "mmpl  Big gaps    between words   o in thce          eExample  1", "mmpl__Big_gaps-between_words-o_in_thce-eExample__1")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "   ExampExaplele  1 ", "-ExampExaplele__1_")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "Big gaps  A-gapsB--**_--C Big gap        mples    between words    in thce  between words   ", "Big_gaps__A-gapsB--**_--C_Big_gap-mples-between_words-in_thce__between_words-")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "Exa 1 2 2  ampsen3tencee", "Exa_1_2_2__ampsen3tencee")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "mplle", "mplle")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "se3n   A-gapsB- -C   ", "se3n-A-gapsB-_-C-")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "Big gaps    between words    in this sen3tenwce", "Big_gaps-between_words-in_this_sen3tenwce")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "tthhwords", "tthhwords")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "pBig gap        mples in thce", "pBig_gap-mples_in_thce")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "am    A-gapsB- ExamExaple", "am-A-gapsB-_ExamExaple")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "BWnXsenbtenceAhX", "BWnXsenbtenceAhX")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "CWSrjljyFR", "CWSrjljyFR")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "Big gaps    bet weens    in this senbtenc   A-gapsBmplExa 1 2 2 mpsen3tenEExceees- e", "Big_gaps-bet_weens-in_this_senbtenc-A-gapsBmplExa_1_2_2_mpsen3tenEExceees-_e")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "amplmmpleExample  ExampleEx1", "amplmmpleExample__ExampleEx1")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "ttse3n           3tencehhce    Example   2", "ttse3n-3tencehhce-Example-2")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "gaa", "gaa")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "    Ethcele  1 ", "-Ethcele__1_")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "    Example  2", "-Example__2")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "th   Exa 1 2 2\nm3s", "th-Exa_1_2_2\nm3s")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words    in thceeen words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words-in_thceeen_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "e", "e")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "   ExampExaplelea  1 ", "-ExampExaplelea__1_")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "A-gapsB--**_--C Big gap        mples    between words n   in thce", "A-gapsB--**_--C_Big_gap-mples-between_words_n-in_thce")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "sen3tenc  Big gaps    between words   o in thce          te", "sen3tenc__Big_gaps-between_words-o_in_thce-te")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "weens", "weens")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "   A-B--*_--C   mExampleplExa", "-A-B--*_--C-mExampleplExa")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "mExampleplExa", "mExampleplExa")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "th   Exa 1 2 2\nmple\tExample   3smp", "th-Exa_1_2_2\nmple\tExample-3smp")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "wse3n3ntenceor", "wse3n3ntenceor")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "eExample", "eExample")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "Exa    ExampExaplele  1 1 2 2  ampsen3tencee", "Exa-ExampExaplele__1_1_2_2__ampsen3tencee")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "isennmpsen3tencee3tennceinbet", "isennmpsen3tencee3tennceinbet")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "se3n   A-gap -C 3  ", "se3n-A-gap_-C_3__")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "mmpleExample gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps ExampleEx1", "mmpleExample_gA-B-*---a-a-a---b-b-b-c-c-c---_--CEExampleaps_ExampleEx1")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "bets", "bets")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "mp", "mp")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "   A-Bb-c-c-c---_--C   ", "-A-Bb-c-c-c---_--C-")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "EEpx", "EEpx")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "   A-B-- *_--C    mplExa", "-A-B--_*_--C-mplExa")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "ExamEA-gapsB-*_a--m-Cap", "ExamEA-gapsB-*_a--m-Cap")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "  Bi           Exaple   2", "__Bi-Exaple-2")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "pBig gap   *_--C     mples    between wo rds    in thce", "pBig_gap-*_--C-mples-between_wo_rds-in_thce")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "BWnX         Ah", "BWnX-Ah")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "xExxEA-xEaExae", "xExxEA-xEaExae")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "sen3tenc", "sen3tenc")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "mmpleExample p 1", "mmpleExample_p_1")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "tthh", "tthh")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "isennmpsen3teEExampEle    Example  2ncee3tennceinbet", "isennmpsen3teEExampEle-Example__2ncee3tennceinbet")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "  a                 ", "__a-")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "  Big gaps    between wordae      fKqrpAGA", "__Big_gaps-between_wordae-fKqrpAGA")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "BWnX         mmpleExample p 1Ah", "BWnX-mmpleExample_p_1Ah")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "     Ethcele  1 ", "-Ethcele__1_")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "ebS", "ebS")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "A-gaps-B-*_*s--C", "A-gaps-B-*_*s--C")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "eaxa", "eaxa")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "rrds", "rrds")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "sece-", "sece-")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "pBig gap   *_--C     mples    bet   A-gaps-B-*_*--C   ween wo rds    in thce", "pBig_gap-*_--C-mples-bet-A-gaps-B-*_*--C-ween_wo_rds-in_thce")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "A**_--C Big g ap        mples    bempl   A-x   hce", "A**_--C_Big_g_ap-mples-bempl-A-x-hce")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "t Biig gaps    between wordshis    in thce  his", "t_Biig_gaps-between_wordshis-in_thce__his")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "ExamExaEple", "ExamExaEple")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "     Example   2mpsen3tenceea   ", "-Example-2mpsen3tenceea-")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "BWnXAxExxEA-xEaExaeX     Ethcele  1 ", "BWnXAxExxEA-xEaExaeX-Ethcele__1_")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "ps", "ps")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "a", "a")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "isennmpsen3tencee3tennceintbet", "isennmpsen3tencee3tennceintbet")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "ExampExaplelea", "ExampExaplelea")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xExxEA-xEaExae   in thceeen words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xExxEA-xEaExae-in_thceeen_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "pmp", "pmp")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "n           3tencehhce", "n-3tencehhce")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "rNfUBspa", "rNfUBspa")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "     Epxample   2   ", "-Epxample-2-")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "wocrds", "wocrds")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, " Ex    Examplxe 2xaA-B-*_--C   mplExa", "_Ex-Examplxe_2xaA-B-*_--C-mplExa")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "rNfteUBspa", "rNfteUBspa")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "Bigmpsent3tencee    in this sentence", "Bigmpsent3tencee-in_this_sentence")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "esen3tencempsen3tenEExceee3s-", "esen3tencempsen3tenEExceee3s-")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "        mpl  Big            ExamExaple   2e", "-mpl__Big-ExamExaple-2e")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "EEEpx", "EEEpx")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "t Biig gaps    between wordshis    in thce t his", "t_Biig_gaps-between_wordshis-in_thce_t_his")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "   x xample 2", "-x_xample_2")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "betmeples", "betmeples")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "th   Exa 1 2 2\nm3sBig gaps    between words    in thce", "th-Exa_1_2_2\nm3sBig_gaps-between_words-in_thce")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "te", "te")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "  Big            ExamExaple   2ExamExbetweenlae", "__Big-ExamExaple-2ExamExbetweenlae")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "XRSIx", "XRSIx")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "BWnXAXhX", "BWnXAXhX")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "     A-gapsB-    ExamEEpxamplemplExa", "-A-gapsB--ExamEEpxamplemplExa")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "  Big   1 2 2\nmple\tEx2ample   3 ", "__Big-1_2_2\nmple\tEx2ample-3_")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "A-gapsB-B*_--C", "A-gapsB-B*_--C")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "th   Big     gaps    bet ween words    in this senbtenc   A-gapsB- eExa 1 2 2\nmple\tEx  3smp", "th-Big-gaps-bet_ween_words-in_this_senbtenc-A-gapsB-_eExa_1_2_2\nmple\tEx__3smp")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "mpsece-lExa", "mpsece-lExa")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "tth", "tth")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "  mpsent3tencee                 ", "__mpsent3tencee-")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "ExagmEA-gapsB-*_---Caple", "ExagmEA-gapsB-*_---Caple")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "ggasen3tenp", "ggasen3tenp")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "mmpleEsen3tenc  Big gaps    between words   o in thce          temexample  Big gaps    between words   o in thce          1", "mmpleEsen3tenc__Big_gaps-between_words-o_in_thce-temexample__Big_gaps-between_words-o_in_thce-1")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "m3sBig", "m3sBig")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "Exa 1 2 ", "Exa_1_2_")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "BWnXhceAh", "BWnXhceAh")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "smpl   A---a-a-a---b-b-b-c-c-c----x   ece-", "smpl-A---a-a-a---b-b-b-c-c-c----x-ece-")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "XBWX", "XBWX")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "A-B-*_-C", "A-B-*_-C")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "  Big gaps    betwneen words   o in thce      ", "__Big_gaps-betwneen_words-o_in_thce-")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "  a                  ", "__a-")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "sp", "sp")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "mpsen3tenEExceees-", "mpsen3tenEExceees-")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "EExampEle", "EExampEle")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "BWnXAXhEEpxamplX", "BWnXAXhEEpxamplX")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "3tencehhce", "3tencehhce")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "   A-B--*mm_--C   mExampleplExa", "-A-B--*mm_--C-mExampleplExa")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "     gaps-- C  msen3tenceinp thcae", "-gaps--_C__msen3tenceinp_thcae")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "Exa 1 2 2 m psen3tencee", "Exa_1_2_2_m_psen3tencee")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "lmmple", "lmmple")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "secn3tExa 1 2 2 mpsent3tenceeencte", "secn3tExa_1_2_2_mpsent3tenceeencte")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "Exaisennmpsen3tencee3tennceinbet1 2 ", "Exaisennmpsen3tencee3tennceinbet1_2_")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xExxEA-xEaEhxae   in thceeen words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xExxEA-xEaEhxae-in_thceeen_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "    Examaple  2", "-Examaple__2")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "tben            3tencehhcebt", "tben-3tencehhcebt")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "betmEx    Example 2xaples", "betmEx-Example_2xaples")
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "ebBig gaps    between words     in this sen3tenceetween", "ebBig_gaps-between_words-in_this_sen3tenceetween")
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "A-B-*---a-a-a---b-b-b-c-c-c---_--C", "A-B-*---a-a-a---b-b-b-c-c-c---_--C")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "senbtenc", "senbtenc")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "BWn i Big         XAh", "BWn_i_Big-XAh")
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "mmpleEsen3tenc", "mmpleEsen3tenc")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "Examplxe", "Examplxe")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "th   Exa 1 2 2\nmple\tExampale   3smp", "th-Exa_1_2_2\nmple\tExampale-3smp")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "tthhX", "tthhX")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "sen3tenwce", "sen3tenwce")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "EExEampEle", "EExEampEle")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "mpsen33tenceees", "mpsen33tenceees")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "  e A-B--*mm_--C   mExampleplExa", "__e_A-B--*mm_--C-mExampleplExa")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "tthhrwords", "tthhrwords")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "ebese3n   A-gap -C 3  tsExxEa", "ebese3n-A-gap_-C_3__tsExxEa")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "Big gaps    between words    in this sebSentencte", "Big_gaps-between_words-in_this_sebSentencte")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "     x ExamEEpxample 2  Example 2", "-x_ExamEEpxample_2__Example_2")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "Ex2ample", "Ex2ample")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "betms", "betms")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "  Big gaps    betweentthhcewords words   o in thce      ", "__Big_gaps-betweentthhcewords_words-o_in_thce-")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "smpl   A---a-a-a---b-b-b-c--c-c----x   ece-", "smpl-A---a-a-a---b-b-b-c--c-c----x-ece-")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "m    le    ple", "m-le-ple")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "BWnXpAXhEEpxamplX", "BWnXpAXhEEpxamplX")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "mmpleEsen3tenc  Big gaps    beBWnX         Ahtween words   o in thce          temexample  Big gaps    between words   o in thce          1", "mmpleEsen3tenc__Big_gaps-beBWnX-Ahtween_words-o_in_thce-temexample__Big_gaps-between_words-o_in_thce-1")
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "gga   A-x   sen3tencce", "gga-A-x-sen3tencce")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "pl   A-B-*_--C  Big gaps    between words    in this sen3tence- ee", "pl-A-B-*_--C__Big_gaps-between_words-in_this_sen3tence-_ee")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "mpsen3ttenceemmpleExample  1s", "mpsen3ttenceemmpleExample__1s")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "mpsecmpscellee-lExa", "mpsecmpscellee-lExa")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "plmmple", "plmmple")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "lmmpletthhcewords", "lmmpletthhcewords")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "wo  Big            EEExample  1ds", "wo__Big-EEExample__1ds")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "Big gaps    between words    in s sentence", "Big_gaps-between_words-in_s_sentence")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "am", "am")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "Big gaps    bet ween words    in tsentence", "Big_gaps-bet_ween_words-in_tsentence")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "epBig gap        mples in thce", "epBig_gap-mples_in_thce")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "psen3tencee", "psen3tencee")
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "A-gapsB--**_s--C", "A-gapsB--**_s--C")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "Big gaps    between words    iExaen this sen3tenwce", "Big_gaps-between_words-iExaen_this_sen3tenwce")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "th   Exa 1 2 2\nmmple\tExampale   3smp", "th-Exa_1_2_2\nmmple\tExampale-3smp")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "meaxaplle", "meaxaplle")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gapmpsen3tenEExceees-between words xExxEA-xEaExae   in thceeen words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gapmpsen3tenEExceees-between_words_xExxEA-xEaExae-in_thceeen_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "pBgig", "pBgig")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "A-gap--**_s--C", "A-gap--**_s--C")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "mmmpleExample", "mmmpleExample")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "mExa 1 2 2 mpl  Big            ExamExaple   2ee", "mExa_1_2_2_mpl__Big-ExamExaple-2ee")
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "ExampleEx1", "ExampleEx1")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "ggasenp3tenp", "ggasenp3tenp")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "XBWXX", "XBWXX")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "betwneen", "betwneen")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "2hcee", "2hcee")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "BWnplX", "BWnplX")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "2xExa", "2xExa")
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "pBgiBg", "pBgiBg")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "EA---a-a-a---b-b-b-c-c-c----x2 mpsent3tencee", "EA---a-a-a---b-b-b-c-c-c----x2_mpsent3tencee")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "t Biig gaps  e  between wordshis    in thce  his", "t_Biig_gaps__e__between_wordshis-in_thce__his")
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "Big  gaps    between words    in this sen3tence", "Big__gaps-between_words-in_this_sen3tence")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "bteet", "bteet")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "mpsen33temmpleEmexample  Big gaps    between words   o in thce          1nceees", "mpsen33temmpleEmexample__Big_gaps-between_words-o_in_thce-1nceees")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "BWnAXAh", "BWnAXAh")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "BWnXAXhEEpxampllX", "BWnXAXhEEpxampllX")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "senbtence", "senbtence")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "ampl3tencehhcele", "ampl3tencehhcele")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "mfKqrpAGAlpleE1", "mfKqrpAGAlpleE1")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "   A-gaps-B-*_*Bigmpsent3tencee    in this sentence--C -  ", "-A-gaps-B-*_*Bigmpsent3tencee-in_this_sentence--C_-__")
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "  Bigi        ", "__Bigi-")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "mmpleExA-_B--*_--Cample p 1", "mmpleExA-_B--*_--Cample_p_1")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "   Exa 1 2 2\nmple\tE  Big gaps    betwe2Big gaps    between words xEx     xEA-xEaExae   in thceeen words   o in thce          xample   3", "-Exa_1_2_2\nmple\tE__Big_gaps-betwe2Big_gaps-between_words_xEx-xEA-xEaExae-in_thceeen_words-o_in_thce-xample-3")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "smpl   A---a-a-a---bisennmpsen3tencee3tenncein-b-b-c--c-c----x   ece-", "smpl-A---a-a-a---bisennmpsen3tencee3tenncein-b-b-c--c-c----x-ece-")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "A-Bb-c-c-c---_--C", "A-Bb-c-c-c---_--C")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "tbsenbtencet", "tbsenbtencet")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "Big gaps    bet weens    in this senbtenc   A-gapsBmplsExa 1 2 2 mpsen3tenEExceees- e", "Big_gaps-bet_weens-in_this_senbtenc-A-gapsBmplsExa_1_2_2_mpsen3tenEExceees-_e")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "Exaisennmpsen3tencee3tennceinbet1", "Exaisennmpsen3tencee3tennceinbet1")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "   xExxEA-xEaExae  Ethcele  1 ", "-xExxEA-xEaExae__Ethcele__1_")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "Bmpsent3tenceetween words   ", "Bmpsent3tenceetween_words-")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "A-Bf-*_-mfKqrpAGApleE1C", "A-Bf-*_-mfKqrpAGApleE1C")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "crdsExamplxe", "crdsExamplxe")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "betmEx    Epxample 2xaples", "betmEx-Epxample_2xaples")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "A-gapsBmplsExa", "A-gapsBmplsExa")
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "mmmp", "mmmp")
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, " Big gaps    between words   Big         in ", "_Big_gaps-between_words-Big-in_")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "   A-B--ExamEA-gapsB-rNfUBspa*_---Caple*_--C   mplEx", "-A-B--ExamEA-gapsB-rNfUBspa*_---Caple*_--C-mplEx")
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "mpsen33temmpleEe          1nceees", "mpsen33temmpleEe-1nceees")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "senbteenc", "senbteenc")
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "ExapleEx", "ExapleEx")
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "thisebBig", "thisebBig")
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "mpl   A-C-x   ", "mpl-A-C-x-")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "EamExbetwe    Ethcele  1 enlae", "EamExbetwe-Ethcele__1_enlae")
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "Exa 1 2 2 mpExample  1  Big        sen3tencee", "Exa_1_2_2_mpExample__1__Big-sen3tencee")
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "ebBigmp", "ebBigmp")
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "pBig gap   *_--C     mples    ebSbetween wo rds    in thce", "pBig_gap-*_--C-mples-ebSbetween_wo_rds-in_thce")
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "E   Ethcele  1 enlae", "E-Ethcele__1_enlae")
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "mmmm", "mmmm")
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "mpsen3ttenceemmpple", "mpsen3ttenceemmpple")
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "1nceees", "1nceees")
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
}
