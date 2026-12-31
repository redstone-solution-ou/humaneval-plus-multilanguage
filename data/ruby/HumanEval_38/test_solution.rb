require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = decode_cyclic(s)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "uzfplzjfzcltmdly", "fuzzplzjftcllmdy")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "nzyegaghrzqwrdzxckn", "ynzaegrghwzqzrdkxcn")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "zxolecqvzyausohgzdod", "ozxclezqvuyahsodgzod")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "cjhzuelsabstpbq", "hcjezualstbsqpb")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "lfgmjpqnvzwvbusr", "glfpmjvqnvzwsbur")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "cvxcvhmtgbeweum", "xcvhcvgmtwbemeu")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "jgjvebqagrtwheytsyff", "jjgbvegqawrtyheytsff")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "swbkfgqnvuahcnqgpcu", "bswgkfvqnhuaqcncgpu")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "ssjgajmprs", "jssjgarmps")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "enrrdusnffcnkotf", "renurdfsnnfctkof")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "cpfgdusjrzf", "fcpugdrsjzf")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "gconqokfgb", "ogconqgkfb")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "effmnsvrgsdbhffn", "fefsmngvrbsdfhfn")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "zwsrgynxlmh", "szwyrglnxmh")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "nqdjadvhlu", "dnqdjalvhu")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "fpkocdqllglypkj", "kfpdoclqlygljpk")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "aosjbowaac", "saoojbawac")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "fvdumeezuebnlkqnvwfc", "dfveumueznebqlkwnvfc")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "tzfoanbvufs", "ftznoaubvfs")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "mnzbtfatwfxpqstecjm", "zmnfbtwatpfxtqsjecm")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "nkxxaitehrj", "xnkixahterj")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "nwxwbyaavoevbjbig", "xnwywbvaavoebbjig")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "gmamklorekv", "agmlmkeorkv")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "rihdqvrbxaycb", "hrivdqxrbcayb")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "gwvexchafqe", "vgwcexfhaqe")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "pymjpgzjnva", "mpygjpnzjva")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "aobgbpwjritkq", "baopgbrwjkitq")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "nuccsadagbriq", "cnuacsgdaibrq")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "gdktamtzhdmj", "kgdmtahtzjdm")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "dcprihgimgnjx", "pdchrimgijgnx")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "kljtwssfqty", "jklstwqsfty")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "frbqiejenuvxwoy", "bfreqinjexuvywo")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "tjfuyuhxly", "ftjuuylhxy")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "fimmmlfohx", "mfilmmhfox")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "xwtgrxfyytcyyjdjoni", "txwxgryfyytcdyjnjoi")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "bzekhcvbldsd", "ebzckhlvbdds")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "ghzgwvsorsye", "zghvgwrsoesy")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "xkaxuitdibnplwpucw", "axkixuitdpbnplwwuc")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "qcszxfbaocdzseekb", "sqcfzxobazcdesekb")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "ueaztzzgmex", "auezztmzgex")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "jsjyrkasqpujtnvrbmtr", "jjskyrqasjpuvtnmrbtr")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "fyiurdclyxoalovncksg", "ifyduryclaxovlokncsg")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "erxobpjrpkxbsgobas", "xerpobpjrbkxosgsba")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "lizudkhwdzwjzziyex", "zlikuddhwjzwizzxye")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "vpuzbwgjyicrh", "uvpwzbygjrich")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "sajlxmochmknulkxecik", "jsamlxhocnmkkulcxeik")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "klzoujwdjfwqzk", "zkljoujwdqfwzk")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "kiccixaihigbhftw", "ckixcihaibigthfw")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "hyrkynsmkvndymdepsu", "rhynkyksmdvndymsepu")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "dplbtwiqweagdz", "ldpwbtwiqgeadz")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "kjrblffzlakwpz", "rkjfbllfzwakpz")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "hzdeezpqcoxwcwsyyl", "dhzzeecpqwoxscwlyy")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "wcxtvtdgeymblafldwgq", "xwcttvedgbymflawldgq")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "ujgibazfslkfyfu", "gujaibszfflkuyf")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "oqrngzmyfxddlwpbv", "roqzngfmydxdplwbv")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "vtmdwyiilv", "mvtydwliiv")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "vghazccwxyibefx", "hvgcazxcwbyixef")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "jzyhtisowtzheniomrvr", "yjzihtwsohtzienromvr")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "eksylebplf", "sekeyllbpf")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "jxevtanxqvhwb", "ejxavtqnxwvhb")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "joqwqljwckpb", "qjolwqcjwbkp")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "dkghzktgig", "gdkkhzitgg")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "ajbtmlaqsegfktujz", "bajltmsaqfeguktjz")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "xeggrighqjvgjpt", "gxeigrqghgjvtjp")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "fgkpcfreaypwkstc", "kfgfpcarewyptksc")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "ucfyampthmhoh", "fucmyahptomhh")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "pcyzbxlzmud", "ypcxzbmlzud")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "hualgpgmtpv", "ahuplgtgmpv")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "dofgkmknkdhimryg", "fdomgkkknidhymrg")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "btvvhktzpvkuekialfq", "vbtkvhptzuvkiekfalq")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "hbvgnvmuxckcqjvx", "vhbvgnxmucckvqjx")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "qhwrawfsmuevokszgfqy", "wqhwramfsvuesokfzgqy")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "uakqzvnihhfcwz", "kuavqzhnichfwz")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "rlnvwwhoxlwkyibhnjg", "nrlwvwxhoklwbyijhng")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "cmprarjwtqovlcizhgpu", "pcmrratjwvqoilcgzhpu")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "rbfrlfpxzfm", "frbfrlzpxfm")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "lutbkxocedmbfctzmuy", "tluxbkeocbdmtfcuzmy")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "oajodvoerl", "joavodroel")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "bvmxponldendphf", "mbvoxpdnldenfph")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "jdliznkftyvzwdqty", "ljdniztkfzyvqwdty")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "hkbaihpjquf", "bhkhaiqpjuf")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "hhneeogusm", "nhhoeesgum")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "qvnehikoshpzahmfkep", "nqviehskozhpmahefkp")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "urrclsjxeosc", "rursclejxcos")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "ghfmyzjawzulrop", "fghzmywjalzupro")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "ycqtsqaatceckf", "qycqtstaaccekf")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "ipybztxdkypoxjuhf", "yiptbzkxdoypuxjhf")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "ozjthdoukvrqjb", "jozdthkouqvrjb")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "ipfbolvlrwwtznrdbta", "fiplborvltwwrzntdba")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "xzhjnclgnihoinfs", "hxzcjnnlgoihfins")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "pfkwcebjnkoudgosogtj", "kpfewcnbjukoodggsotj")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "aqbojzzuehqwirlx", "baqzojezuwhqlirx")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "mulyzumnbuzr", "lmuuyzbmnruz")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "nzdtnhuxogdzdguy", "dnzhtnouxzgdudgy")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "juvowhyjstne", "vjuhowsyjetn")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "ybzdvuvvwyeyxepv", "zybudvwvvyyepxev")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "dyunpcsjbdozu", "udycnpbsjzdou")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "hfbhubqoykkyrwjx", "bhfbhuyqoykkjrwx")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "bkkjxpyfzrtcqpqna", "kbkpjxzyfcrtqqpna")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "hpncxsmjpus", "nhpscxpmjus")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "abcdefghijk", "cabfdeighjk")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "abcdefghijklmnopqrstuvwxyz", "cabfdeighljkomnrpqustxvwyz")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "1234567890", "3126459780")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "The quick brown fox jumps over the lazy dog.", "eThu qkicr bnowo fjx pumos rveh tle yazo dg.")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "Testing 123, testing 123.", "sTenti1g ,23e tist ng312.")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "abc", "cab")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "ab", "ab")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "a", "a")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "", "")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "foo bar", "ofoa br")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "5670", "7560")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "Testing 123, testi3ng 123.", "sTenti1g ,23e tistg3n2 13.")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "aaTesting 123, testi3ng 123.b", "Taatesgin2 1 3,ste3ti ng312.b")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "Testing5670 123, testingabc 123.", "sTenti6g5 70312t, tesgincab2 13.")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "DQVw", "VDQw")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "bc", "bc")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "aTesting 123, testi3ng 123.ab", "eaTist ng312t, tesni31g .23ab")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 13.")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "Testing 123, testi3ng 123..", "sTenti1g ,23e tistg3n2 1.3.")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "aTesting 123, tTesting 123, testi3ng 123..esti3ng 123.ab", "eaTist ng312t, sTenti1g ,23e tistg3n2 1.3.tesni31g .23ab")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "aTesteing 123, tTesting 123, testi3ng 123..esti3ng 123.ab", "eaTestgin2 1 3,etTist ng312t, tesni31g .23s.e3ti ng312b.a")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "Testing 123, tessting 123.", "sTenti1g ,23e ttssgin2 13.")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "Testing 123, testi3ng 12a3..", "sTenti1g ,23e tistg3n2 1.a3.")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "Testing 123t, testi3ng 123..", "sTenti1g t23t, tesni31g .23.")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "Testing 123, tsessting 123.", "sTenti1g ,23s tsesnti1g .23")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "Tabcdefghijklmnopqrstuvwxyzesting 123t, testi3ng 123..", "bTaecdhfgkijnlmqoptrswuvzxytesgin2 1,3te tistg3n2 1.3.")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "aabc", "baac")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "aaTesbting 123, testi3ng 123.b", "Taabesnti1g ,23e tistg3n2 1b3.")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.", "sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tistenTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1g3.2 1 3.stentibga1c .23")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "Testing 123, tes1ting 123..", "sTenti1g ,23e tts1gin2 1.3.")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "Testin,g5670 123, testingabc 123.", "sTenti5,g0672 1 3,stentibga1c .23")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "cEEXtcV", "EcEcXtV")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .233126459780")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "bbc", "cbb")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "Testing,g5670 123, testing3abc 123.", "sTentigg,75610 ,23e tist3ngcab2 13.")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "acaabc", "aaccab")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "Testing 123Testing 123, tsessting 123., testi3ng 12a3..", "sTenti1g T23tesgin2 1 3,etstssgin2 1,3.e tistg3n2 1.a3.")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "Testing567The quick Testing567The quick brown fox jumps over tn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.153486790")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "abcdefgghijk", "cabfdehggkij")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "The quicox jumps over the lazy dog.", "eThu qoicjx pumos rveh tle yazo dg.")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the l1234567890azy dog.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o ereth1 l423756089yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "Testing 123, tesstinng 123.", "sTenti1g ,23e ttssnin1g .23")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "Testing Tabcdefghijklmnopqrstuvwxyzesting 123t, testi3ng 123..123, tes1ting 123..", "sTentiTg cabfdeighljkomnrpqustxvweyzist ng312 t,ste3ti ng3121..,23e tts1gin2 1.3.")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "Testing567Tohe quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.", "sTenti6g5o7T heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesTintesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312.")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "aTesting 123, tTesti3ng 123..estii3ng 123.ab", "eaTist ng312t, sTe3ti ng312e..istni31g .23ab")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "aing 123, testi3ng 123.b", "nai1g ,23e tistg3n2 1b3.")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "TestiTesting567The quick Testing567The quick browThe quick brown fox jumps over the lazy dog.n fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ng 123t, testi3ng 123..", "sTeTtitesgin756eThu qkice Tist5ngT67 heiqu ckobrhwTqe cuibk wrofn  oxmju pseovtr  hezlady .ogfn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1n3.1g t23t, tesni31g .23.")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123,  123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "Testing 123, ttetsti3ng 123.", "sTenti1g ,23t tset3ti ng312.")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "Testing567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos evrtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 113.423756089")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "aaTesbting 123, testi3ng 123.babc", "Taabesnti1g ,23e tistg3n2 1b3.cab")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "The quick brown fox jumps over the la", "eThu qkicr bnowo fjx pumos rveh tle a")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "aaTesbting a123, testi3ng 123.bTesting 123, tessting 123.abc", "Taabesntiag 312t, tesni31g .23ebTist ng312t, sesnti1g .23cab")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "Testing567Tohe quick brown fock brown fox jumps over the lazy dog.0 123,Testing 123, teaing 123, testi3ng 123.bsting 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.", "sTenti6g5o7T heiqu ckobr wncfobk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tnai1g ,23e tistg3n2 1b3.ist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1g3.2 1 3.stentibga1c .23")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "Te1sting 123, tes1ting 123..", "1Teist ng312t, 1esnti1g .23.")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "The quick brows over the lazy dog.", "eThu qkicr bsowv o eretha l zygdo.")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the la", "eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23 oxmju pseovtr  hela")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "The quick brown fox jumTesting567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890 lazy dog.", "eThu qkicr bnowo fjx Tumtesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o er tnxfou jsmpv orreh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.1534867 90zlady .og")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "Testing 123, ttetst123.", "sTenti1g ,23t tset2t13.")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "Testing 123Testing 123, tsessting 123., testi3nTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.2a3..", "sTenti1g T23tesgin2 1 3,etstssgin2 1,3.e tistT3ntesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .2332a..")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "Testing 123, ti3ng 123.", "sTenti1g ,23i tg3n2 13.")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "Testing 123, testi3ng 12", "sTenti1g ,23e tistg3n2 1")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "Testing5670 123, testingbabc 123.", "sTenti6g5 70312t, tesginbba1c .23")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "aTesting 123, tTesting 123, testi3ng 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.23.ab", "eaTist ng312t, sTenti1g ,23e tistg3nT 1tesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdoe.Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesTintesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312 .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23.23ab")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "Testing 123, ttetst123.V", "sTenti1g ,23t tset2t1V3.")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "aTesting 123, tTesti3ng 123.Te1sting 123, tes1ting 123..", "eaTist ng312t, sTe3ti ng312e.Tt1sgin2 1 3,stei1t ng312..")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "The quick brown fox jumTesting567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 1Testing 123,aTesting 123, tTesti3ng 123..estii3ng 123.ab ti3ng 123.23, testing 123. testingabc 123.1234567890 lazy dog.", "eThu qkicr bnowo fjx Tumtesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o er tnxfou jsmpv orreh tle yazo d0g.2 1T3,tesginT 1tesgin2 1a3,sTenti1g ,23T ttesni31g .23s.eitig3n2 1a3.tb ni31g .23,23e tist ng312t. tesgincab2 113.423756089a l zygdo.")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "Te1stingTesting 123, testi3ng 12a3.. 123, tes1ting 123..", "1TeistTngtesgin2 1 3,ste3ti nga12.3.2 1 3,stei1t ng312..")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "aTesting 123, testi3ng 123..caabc", "eaTist ng312t, tesni31g .23a.ccab")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "c", "c")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "Te2sting 123, ttetstTesting 123, ttetst123.V123.V", "2Teist ng312t, tteTsttesgin2 1 3,etttts3121.V.23V")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefgTesting,g5670 123, testing3abc 123.hijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdTfgtesgin5,g0672 1 3,stentiag3 bc312i.hljkomnrpqustxvw,yzsTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 113.423756089")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "cc", "cc")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqzcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the la", "eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabdzcgefjhimklpnosqrvtuywxTz,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312x.ou jsmpv o eretha l")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqzcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the laabcdefgghijk", "eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabdzcgefjhimklpnosqrvtuywxTz,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312x.ou jsmpv o eretha lcabfdehggkij")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "TeaTesting 123, tTesti3ng 123..estii3ng 123.absting567The quick brownn fox jump", "aTesTenti1g ,23T ttesni31g .23s.eitig3n2 1a3.tbsgin756eThu qkicr bnowfn  oxmjup")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.TestingaTesteing 123, tTesting 123, testi3ng 123..esti3ng 123.ab567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgineaTestgin2 1 3,etTist ng312t, tesni31g .23s.e3ti ng312b.a756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "Testing 1Testing567The quick Testing567The quick brown fox jumps over tn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.123456789023, tsessting 123.", "sTenti1g sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.1534867290 3,etstssgin2 13.")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "Testing,g56123456789070 123, testing3abc 123.", "sTentigg,156423756089 70312t, tesginb3a1c .23")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "2Testing567Tohe quick brown fock brown fox jumps over the lazy dog.0 123,Testing 123, teaing 123, testi3ng 123.bsting 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.bc", "e2Tist5ngT67eohu qkicr bnowo f ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, iea ng312t, tesni31g .23tbsgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312c.b")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "aTesting 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.esti3ng 123..caabc", "eaTist nge1Tist5ngT67 heiqu cksTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1e3.istg3n2 1.3.acabc")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "Testisng 123, tes1ting 123..", "sTesti ng312t, 1esnti1g .23.")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "Tabcdefghijklmnopqrstyzesting 123t, testi3ng 123..", "bTaecdhfgkijnlmqoptrseyzist ng312 t,ste3ti ng312..")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "Te1stingTesting 123, testTesting567The quick Testing567The quick bro1wn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.i3ng 12a3.. 123, tes1ting 123..", "1TeistTngtesgin2 1 3,steetTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk 1ro wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23ni31g 32a ..312t, 1esnti1g .23.")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "Te1sting 123, tesng 123..", "1Teist ng312t, nes1g .23.")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "abcdefghfijk", "cabfdefghkij")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "aing 123, 2gtesti3ng 123.b", "nai1g ,23g 2ste3ti ng312.b")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "aTesteinbg 123, tTesting 123, testi3ng 123..esti3ng 123.ab", "eaTestbin1g ,23T ttesgin2 1 3,ste3ti ng312e..istg3n2 1a3.b")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 12cc3, testing 123. testingabc 123.", "sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g c2c 3,stenti1g .23e tistang bc312.")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "Testing 123, aaTesbting 123, testi3ng 123.babctesti3ng 12a3..", "sTenti1g ,23a asTeibt ng312t, tesni31g .23bbaectistg3n2 1.a3.")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "aTesting 123,aTesting 123, tTesting 123, testi3ng 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.23.ab3..", "eaTist ng312T,atesgin2 1 3,etTist ng312t, tesni31g sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3123.2b.a.3.")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "Testing567The quick brownz fox jumps over the lazy dog.0 123,Testing 123, testing 1203. testingabc 123.", "sTenti6g5h7Tqe cuibk wro nzxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1.03e tistang bc312.")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "Testing567The quick Testing567The qujick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890", "sTenti6g5h7Tqe cuiTk tesgin756eThu qcjibk wrofn  oxmju pseovtr fn  oxmju psrov eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .233126459780")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "Tesbting 123, aaTesbtin3g 123, testi3ng 123.babctesti3ng 12a3..", "sTeibt ng312a, eaTtsb3in1g ,23e tistg3n2 1b3.cabste3ti nga12.3.")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "aTeststi3ng g123.ab", "eaTsst3ti ng2g1a3.b")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "aTesting 123, tTesti3ng 123..estii3ng 123.Te2sting 123, ttetstTesting 123, ttetst123.V123.V", "eaTist ng312t, sTe3ti ng312e..istni31g .232Teist ng312t, tteTsttesgin2 1 3,etttts3121.V.23V")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "Te1stingTesting 123, testTesting567The quick Testing567The quick bro1wn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testincg 123. testingabc 123.i3ng 12a3.. 123, tes1ting 123..", "1TeistTngtesgin2 1 3,steetTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk 1ro wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tescin1g .23e tistang bc3123.i nga12.3.2 1 3,stei1t ng312..")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "thisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecly")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "hjghgicuegtfbawqwemumeuifsunakjqskjpskabdh", "ghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbd")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWYZ")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "abcd", "cabd")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "abcdefghijklmno", "cabfdeighljkomn")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "abcdefghijklmnop", "cabfdeighljkomnp")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "123456", "312645")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "ababccdd", "aabcbcdd")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "ababccdababccdd", "aabcbcbdacabdcd")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "abcdefghijklmnopqrstuvwxyzabc", "cabfdeighljkomnrpqustxvwayzbc")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "abcdefghjijklmnopqrstuvwxyzabc", "cabfdejghkijnlmqoptrswuvzxycab")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "aabcdefghijklmnopqrstuvwxyzbcd", "baaecdhfgkijnlmqoptrswuvzxydbc")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "abcdefghijklmnopqrstuvwxy", "cabfdeighljkomnrpqustxvwy")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "abcdefghijklmnopqrstuvwxyzbabc", "cabfdeighljkomnrpqustxvwbyzcab")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "ababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccdd", "aabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbcdd")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "abcdefghjijklnopqrstuvwxyzabc", "cabfdejghkijolnrpqustxvwayzbc")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "thisisaverylongstringbutitshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly", "ithssieavlrygonrstgintbusituhosldltialbdbcgefjhimklpnoneedcoaeddndoecddercocrely")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "abcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbac")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "ababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccdd", "aabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcd")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljkomnbpzcab")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "abcdefghijklmnopqrstuvbc", "cabfdeighljkomnrpqustcvb")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "hjghgicuegtfbawqwemeuifsunakjqskjpskabdh", "ghjihgecufgtwbaeqwumesifaunqkjjskkpsdabh")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzbc")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmno", "cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmo")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfgc")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "abcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaecdhfgljkomnbpzcab")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskfoiwnmddd*f%y^&cttbccunjukfgc")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "hhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgicuegtfbawqwemumeuifsunakjqskjpskabdh", "jhhaghdbcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuicgecufgtwbaeqwmmuieuufsknasjqpkjaskhbd")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "4%^&*876tylrmlskoukfug", "^4%8&*t76rylsmlukoukfg")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "abccdd", "cabdcd")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "abcdefghijklmunopqrstuvbc", "cabfdeighljknmuqoptrsbuvc")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "abcdefghijklmnopmqrstuvwxyzbabc", "cabfdeighljkomnqpmtrswuvzxybbac")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "abcc", "cabc")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "abcdefghijklmunopqrstnuvbc", "cabfdeighljknmuqoptrsvnubc")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "abcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno", "cabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcno")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "abcdefghjijklnopqlsbnjukfuguvwxyzabc", "cabfdejghkijolnlpqnsbkjugfuwuvzxycab")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "abcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdhfgljkomnbpzbalc")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectly", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercocreytl")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "SVmyrpYEn", "mSVpyrnYE")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "thisisaverylongstringbueencodedanddecodedcorrecly", "ithssieavlrygonrstginebuceneodndaedddcocedrorlecy")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbbc")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc", "baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycab")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "thisisaverylongstringbllbeencodedanddecodedcorrectly", "ithssieavlrygonrstginlblebeoncddedancdeeododcerrlcty")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzac")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "aabcdefghijdklmnopqrzbd", "baaecdhfgdijmklpnozqrbd")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "SVmyrSpYEn", "mSVSyrEpYn")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "abcdefghjdijklnopqrstuvwxyzabc", "cabfdejghjdinklqoptrswuvzxycab")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "abcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc", "cabfdeughkijtlmshiaiseevlrygonrstgintbusituhoalddbcgefjhimklsnoltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuayzbc")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "adabcdefghijklmnopqrstuvwxyzbcd", "aaddbcgefjhimklpnosqrvtuywxczbd")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "4%^&*8%*^&yttcccbnj123456kfug", "^4%8&*^%*t&yctcncb2j1534f6kug")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycab")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjukfgc")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjakfdbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryl^mt^%*t&yctcncbkjugfugcuc")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "ababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddcab")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc", "baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzac")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "thisisaverylongstringbllbieencodedanddecodedcorrectly", "ithssieavlrygonrstginlblebiceneodndaedddcocedrortecly")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwcabfdejghkijolnrpqustxvwayzybcbzac")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "aabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "abcabcdefghijklmnopdefghijklmunopqrstuvbc", "cabcabfdeighljkomnepdhfgkijulmpnosqrvtubc")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "abcdefghijklmunopqrstuvbcaabcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljknmuqoptrsbuvacadbcgefjhimklpnosqrvtuywxczbd")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "ababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoec%d4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbbc")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "acbcc", "baccc")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "abcdefghijklmnopxqrstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkomnqpxtrswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "abkcdefghijklmno", "kabecdhfgkijnlmo")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "abcddefghijklmnop", "cabeddhfgkijnlmop")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "abcdefghjdijklnopqrstuvwxyzeabc", "cabfdejghjdinklqoptrswuvzxybeac")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "abcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugc", "cabfdelghtrmklsioomfndwd%df&*^tytcccjbnfukcug")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbbc")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklm123456nopqrstuvwxyzabc", "baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkij1lm423n56qoptrswuvzxycab")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "xabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "bxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "abkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno", "kabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcno")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynwpqzxycab")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "abababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "aabcdabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaacddbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabgefjhimklpnosqrvtuywxcabfdejghmklpnoazbbbcecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc", "fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "awxyabcdefghijklmnopzbazbc", "xawbyaecdhfgkijnlmzopzbabc")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "hhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh", "jhhaghdbcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkadh")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababcmnobc", "baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbancmcob")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "thisisaverylongstringbutitshouldstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoegeoncddedancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "abcabcdefghijklmnopmqrstuvwxyzbabccdd", "cabcabfdeighljkomnqpmtrswuvzxybbadccd")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "thisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectly", "ithssieavlryncotgsnriugbttioshdulistbllneedcoaeddndceleododcerrlcty")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "thisisaverylongstrinababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbijklmnopzbabclmnvwxyzabccddbabcdanddelcod4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugrectly", "ithssieavlrygonrstainbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltiilbljkomnbpzcabnlmxvwayzcbcbddcabndaeddolc%d4*^&687ytymlrstlokonifdmwbdaecdhfgkijnlmqoptrswuvzxybbafcdrfrfeh^yj^%*t&yctcncbkjugfucreytl")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "abcdefghjijklmncopqrstuvwxyzabc", "cabfdejghkijnlmpcosqrvtuywxbzac")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "thiedanddecodedcorrectly", "ithaeddndoecddercocreytl")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "thisisaverylongstringbllbeencodeabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZdanddecodedcorrectly", "ithssieavlrygonrstginlblebeoncadedbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXaZddndoecddercocreytl")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc", "cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabzopbbamclwnvzxycabdcdbbac")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabcabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbabccbkfdejghmklanodbcgefjhiaklcabfdejghkijolnqhpmrsvtuywxbzancmo")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "cabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabc", "bcaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbac")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "thisisaverylongstringbllbeencodedanddecyodedcorrectly", "ithssieavlrygonrstginlblebeoncddedancdedyocedrortecly")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "abcdefghijklmnhhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgicuegtfbawqwemumeuifsunakjqskjpskabdhbcdefghijklmopzbabc", "cabfdeighljkhmnghjbhaecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugcgiguebtfqawmweeumfuinsujakkqssjpbkabdhecdhfgkijolmbpzcab")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "abcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln", "cabfdejghadidbcgefihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjln")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclabccddbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabbladccadbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnoplmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmlopomncpbfdeighljkomnepennyqoptrswuvzxycab")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^fghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmg^fihjljkomnrpqustxvwzhy4ab&%^7*8y6tryl^mt^%*t&yctcncbkjugfugcuc")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplbabc")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "aabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaecdhfgjiumklpnorqhustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "aabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefmnopzbabc", "baaecdhfgjiumklpnorqhustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcmefpnoazbbc")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjkijolnrpqustxvwayzlbctdslilabadbcgefjhidbcgefjhimkln")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "abfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc", "fabecdhfgjjimklpnosqrvtuywxithssieavlrygonrstginlblebeoncddedancdedyocedrorteczly4ab&%^7*8y6tryllmtoskfoiwnmddd*f%&^^tytcccjbnfukcug")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "aabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafceighljkomnrpqustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "abcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkmnlounrpqustcvb")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "hhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh", "jhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbd")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "adabcdefghijklmnopqrstuvwxyzbcSVmyrSpYEnd", "aaddbcgefjhimklpnosqrvtuywxczbmSVSyrEpYnd")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "bcdefghijklmnopzbazc", "dbcgefjhimklpnoazbzc")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "abcdefghijklmnopqrsctuvwxyabcdefghjklmnopzbabc", "cabfdeighljkomnrpqtscwuvaxydbcgefkhjnlmzopbbac")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "abcdnopqvrstuvwxyzabc", "cabodnvpqtrswuvzxycab")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "JFkV", "kJFV")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzbc")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlSbcyVmprSnYEd")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "12341556", "31254156")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc", "cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXZ")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "abcdef4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugghjijklnopqrstuvwxyzaxbc", "cabfde^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukgugihjljkpnosqrvtuywxxzabc")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxybauc")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "abcdefghijklmnopqrstuvwxyabcdefghibc", "cabfdeighljkomnrpqustxvwbyaecdhfgcib")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcifnmwdddf%*^&yttcccabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcbnjukfugc", "cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskboacabacddbcgefjhibkaecdhfgkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbafciwnmddd*f%y^&cttaccdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabjbnfukcug")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugc", "fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdftd^%*y^&cttbccunjbkaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzfbccug")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "thisisaverylongstringbutitdshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly", "ithssieavlrygonrstgintbuditoshdulistbllcabfdeighljkomnepeoncddedancdeeododcerrycl")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tytcccjbnfukcugcedrortecblyVcSrmyYSpdEn")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "4%^&*876tylrmlskothisisaverylongstringbllbeencodedanddecyodedcorrectlykug", "^4%8&*t76rylsmltkoshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctuykg")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEd")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnopqrstuvwxyzabc", "cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkomnrpqustxvwayzbc")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrecl", "cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrel")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnosqrbtadccvduywxcabfdehigljkomnbpzbalc")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "aabcdefghijdklomnopqrzbd", "baaecdhfgdijoklomnrpqdzb")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "bpcdefghijklmnopzbazc", "cbpfdeighljkomnbpzcaz")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKOMNRPQUSTXVWYZ")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctcncbkjugfudcercocreytlSbcyVmprSnYEd")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "abcdefghijkabcdefghijkzabccddbabc", "cabfdeighajkdbcgefjhiakzcbcbddcab")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "4%^&*876tyylrmtlskifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsnifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "abcdefghijklmunopqabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcrstnuevbc", "cabfdeighljknmuqopcabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbascrutnbevc")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "thisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly", "ithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "abcdefghuijklmtxyzabc", "cabfdeughkijtlmzxycab")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "ababccdabcdefghijkabcdefghijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcobtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancde4od&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddcab")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "SVmyrSpYEnhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh", "mSVSyrEpYhnhhjgcabfdejghkijnlmqoptrswuvyzxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugbgaecdhfgkijnlmqoptrswuvzxyuictegafbwwquemumesifaunqkjjskkpsdabh")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "abcdelmno", "cabldeomn")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "SVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEn", "mSVbyaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepedncoecddercocrenlyqoptrswuvzxycabnYE")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "abccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdd", "cabbcaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcd")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopawxyabcdefghijklmnopzbazbcencodedanddecodedcorreclynopqrstuvwxyzaubcddeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmaopcbccabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoxawbyaecdhfgkijnlmzopzbaebconcddedancdeeododcerryclpnosqrvtuywxuzadbcedeoncddedancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "4%^&*876tylrmlskooifnmwddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76rylsmlokonifdmwfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd", "aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEd")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXZ")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcastcbcuddxvwbyaecdgfikhjnlmzoplbabc")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "ahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugc", "bahecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfuc")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc", "cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "ababdccdababccdd", "aabcbdacdbbadccd")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcastcbcuddxvwbyaecdgfikhjnlmzoplbabc")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "abcdefghiabcdjklmnopqrstuvwxybc", "cabfdeighcabkdjnlmqoptrswuvbxyc")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "bcdefghijklmnopzbaabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcreclynopqrstuvawxyzabcc", "dbcgefjhimklpnoazbcabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxybaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycabcrenlyqoptrsauvywxbzacc")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "123414556", "312441655")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnosqrbtadccvduywxcabfdehigljkomnbpz1al42351456")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "1243456", "4125346")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodeddanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcodeddancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "abkcdefghijeklmno", "kabecdhfgeijmklno")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "thisisaverylcongstringbutitshouldstillbeencodedadelcodedcorrectly", "ithssieavlryncotgsnriugbttioshdulistbllneedcoaedldedcocedrortecly")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "thisisaverylongstringblglbeencodedanddecodedcorrectly", "ithssieavlrygonrstgingblelbceneodndaedddcocedrortecly")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "abcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzac")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "abcdefghijklmnopqrstuvxwxyabcdefghibc", "cabfdeighljkomnrpqustwvxaxydbcgefbhic")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "aabcdefababccdthisisaverylongstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc", "baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilbbadcchdgkij1lm423n56qoptrswuvzxycab")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZ", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHMKLPNOSQRVTUYWXZ")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytqtcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^qytctcncbkjugfuc")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "abcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc", "cabfdejghkijnlmjopsqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuc")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "ababdccdaabccdd", "aabcbdacdcabdcd")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "abcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubc", "cabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzabc")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "abcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstuvwxyzabc", "cabcabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcgefihjljkcmnqoptrswuvzxycab")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "abcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjklmnopzbabccmno", "cabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzbbaecdhfgkijnlmqopcrscabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugjghmklpnoazbcbcomn")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzbc")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "gabcdefghijklmnopqrstuvwxy", "bgaecdhfgkijnlmqoptrswuvxy")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "abcdefghijklmnopmqrrstuvwxyzbabcadabcdefghijklmnopqrstuvwxyzbcSVmyrSpYEnd", "cabfdeighljkomnqpmsrrvtuywxazbabcbdaecdhfgkijnlmqoptrswuvzxySbcyVmprSnYEd")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "4%^&*876tyylrmtlskifnmwdddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&yttcccbnjukfug", "^4%8&*t76lyytrmklsnifdmwfddrfrfeh^yj^%*axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXyZ&cttbccunjukfg")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "abccc", "cabcc")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "thissisaverylongstringbllbieencodedanddecodedcorrectly", "ithissvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "abcdefghjdijklnyopqrstuvwxyzabc", "cabfdejghjdinklpyosqrvtuywxbzac")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "abcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvtwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuxtwayzbc")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "12556", "51256")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxabfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugcyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvbxadfcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwddt*f%&^^tytcccjbnaukdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabgfuzcy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc", "cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrteculyxvwayzbc")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "thiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectly", "ithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytl")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "abaxabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZbccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccdd", "aabbxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbcdd")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "aoabcdefghijklmnopqrstuvwxyzbcd", "aaodbcgefjhimklpnosqrvtuywxczbd")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "abcdefghuijklmthisisaverylongstringbutitshiouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstcuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsuiosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrutcxvwayzbc")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "abkcdefghijeknlmnabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbco", "kabecdhfgeijlknamndbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalco")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzcbcjbnfukcugcedrortecblyVcSrmyYSpdEn")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighdjdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "ivGgx", "Givgx")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "thisisavlerylongstringbutitdshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly", "ithssilavyernlotgsnriugbttihdsloutdslilbbaecdhfgkijnlmeopceneodndaedddcocedrorlecy")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "ababccdabcdefghijkabcdefghijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbadbc", "aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcobtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancde4od&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddbadc")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "ababccdababcthisisaverylongstringbllbeencodedanddecyodedcorrectlycdd", "aabcbcbdacabithssieavlrygonrstginlblebeoncddedancdedyocedrortecclydd")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "thiedandorrectly", "ithaedonderrlcty")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzajYcnklulmpnosqrvtubc")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "abcdefghijklmumnopqrstnuvbc", "cabfdeighljkmmupnosqrutncvb")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc", "dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabjhimklpnoazbzc")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%abc*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^cab&*^tytcccjbnfukug")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibc", "cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzcbcfdeighbc")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjbpcdefghijklmnopzbazcukfug", "^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbpjbecdhfgkijnlmzopzbakcugfu")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "ahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstuvwxyzbabctcccbnjukfugc", "bahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrvtuywxazbtbccccjbnfukcug")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdhfgkijnlmqoptrscabdcdwuvaxydbcgefkhjnlmzoplbajbcnklqoptrswuvzxycabsldltialbcabfdeighcjbfdeighljkmn")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "ahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugc", "bahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrttccccjbnfukcug")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "abcabcdefghijklmnopddefghijklmunopqrstuvbc", "cabcabfdeighljkomndpdgefjhimklounrpqustcvb")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectlystuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodndaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcab")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "abcdefghijklmnorabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijolmbpzcab")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttgc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytgc")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreatldbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdacabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabdndoecddercocreytlaabcbcmddpnomqrustxvwcabfdejghkijolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "abcdefghjijkdlnopqrstuvwxyzabc", "cabfdejghkijndlqoptrswuvzxycab")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "abcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln", "cabfdejghadidbcaefdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabughkijtlmshiaiseevlrygonrstgintbusituhoalddbcgefjhimklsnoltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuayzjbcnkl")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclba4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjbpcdefghijklmnopzbazcukfuglmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalb^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbpjbecdhfgkijnlmzopzbakcugfunlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "abcdefghijkabcdefghabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "cabfdeighajkdbcgefbhaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbac")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "abcdecfababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabcdebfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycab")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "thisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklm123456nopqrstuvwxyzabcedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly", "ithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcobaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkij1lm423n56qoptrswuvzxycabcedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedabcabcdefghijklmnopddefghijklmunopqrstuvbcanddelcodedcorrectlystuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodbdabcaecdhfgkijnlmdopfdeighljknmuqoptrsbuvncaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcab")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjdijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgijdljkpnosqrvtuywxbzazcycab")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdeabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcfghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcbeaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrscabdcdwuvaxydbciefjghmklpnoazbclbhfgkijnlmbopecdhfgkijnlmgopneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "abocdefijklmnop", "oabecdjfimklpno")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "almno", "malno")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlosglitrbngiuthtsloutdslilabadbcgefjhipdddbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdcccdbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "X", "X")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "abcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbac")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcouvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcwuvzxycabayzbc")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc", "cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXbZatcslilebeoncddedanldedcocedaoadbcgefjhildkomnrpqdzberrlctvyuywxbzac")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "ababdccdaabcdefghjijklmncopqrstuvwxyzabcbabcdd", "aabcbdacdcabfdejghkijnlmpcosqrvtuywxbzaacbdbcd")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "aobcabcdefghijklmnopddefghijklmunopqrstuvbc", "baobcaecdhfgkijnlmdopfdeighljknmuqoptrsbuvc")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "awxyabcdefabcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopzbalbcghijklmnopzbazbc", "xawbyaecdbfaecdhfgkijnlmqoptrscabdcdwuvaxydbciefjghmklpnoazbclbighljkomnbpzbazc")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "aboacdefijklmno", "oabdaciefljkomn")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "abcdefababccdthisisaverylongstringbutitshouldstillebeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc", "cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistellebeoncddeaardbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbnbcedddcocedrortecalybbadccndmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycab")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopSVmyrSpYEnzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmSopyVmprSnYEazbclb")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "abcdefghijklmnopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnqfptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "abcccdd", "cabdccd")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "aabcdefghijdkaabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcpqrzbd", "baaecdhfgdijakadbccabfdeighkjpnlmqoptrswuvaxydbcgefjhimklpnoazbebchfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabrpqdzb")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "abccddabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabdcdcabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyj^%*^&ytqtcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76^yj^%*t&ycqtbccunjukfgc")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclba4%^&*876tylrmlskooifnmwdddffrrehfyjabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc^%*^&yttcccbnjbpcdefghijklmnopzbazcukfuglmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalb^4%8&*t76rylsmlokonifdmwfddrfrfehayjdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycab*^%y^&cttbccbnjdpcgefjhimklpnoazbuzcukfmglpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencodedanddecodedcorreclynopqrstuvtwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepfceneodndaedddcocedrorlecoynrpqustwvtzxycab")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaveryaobcabcdefghijklmnopddefghijklmunopqrstuvbclongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyaabcdbcgefjhimklpnoeddhfgkijulmpnosqrvtulbcgonrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "4%^&*8%*^&yttcccbnj123456kfugg", "^4%8&*^%*t&yctcncb2j1534f6kgug")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "abcdefghijklmunopqrstuvbthisisaverylongstringbueencodedanddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuceneodndaedddcocedrorlecayccabfdeighljkomnrpqustxvwbyzcd")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "aabcabcdefghijklmnopddeadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndfghijklmunopqrsuvbc", "baabcaecdhfgkijnlmdopadebdaecdhfgkijnlmqopithssieavlrygonrstginlblebiceneodndaedddcocabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&tdtaccdbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdadndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYfndighljknmuqopurscvb")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUnVWXYZabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc", "cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRnTUXVWaYZsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrteculyxvwayzbc")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzqbabc", "bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnobzqcab")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzqbc", "bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnobzqc")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "abcabcdefijklmnopddefghijklmunopqrstuvbc", "cabcabfdekijnlmdopfdeighljknmuqoptrsbuvc")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectlabcdefghijklmnopabcdefghuijklmthiabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcy", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercocreatldbcgefjhimklpnocabfdeughkijtlmahibbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbybc")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "4%^&*8%*^&y&ttcccbnj123456kfug", "^4%8&*^%*&&ycttbcc1nj423k56gfu")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "abkcdefghijeeklmn", "kabecdhfgeijlekmn")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaaabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbalbcbcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllaaadbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazbclbdbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccd")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbdcorreclynopqrstuvwxyzabcccddbc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllodcerryclpnosqrvtuywxbzacccbddc")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "thisisaverylongstringbutitshoabcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstiaabcdefghijdklmnopqrzbdlabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibceencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitahodbcgefjhimklpnosqrvtuywxaabdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldaticabfdeighkjdnlmqopbrzadldbcgefjihkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabecdhfgcibneedcoaeddndoecddercocreytl")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorrebc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobrec")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "124345abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc6", "412534cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab6")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabc", "cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFKHINLMQOPTRSWUVZXYqoptrswuvzxycab")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcug")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "bPRUlgbabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnoluX", "RbPgUlbbadkcgefkhjnlmboaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxycabomnXlu")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "abfcdefghjijklmnopqrstuvwxythisisaverylodcorrectlyzabb4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc", "fabecdhfgjjimklpnosqrvtuywxithssieavlrycodrorteczlybab^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "abcdefghjdiabcdefghuijklmthisisaeveSVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEneclynopqrstuvyzabcjkln", "cabfdejghadidbcgefihuljkhmtiisesaSveyVmcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeecddcocedrorlecoynrpqustxvwayzYbceEnyclpnosqrvtuayzjbcnkl")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABEcDHFGKIJOLNRPQUSTXVWYZ")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "abababcdefghuijklmthisisaveryelongstringbutitshouldstilthisisaverylongstringbllbeencodedanddecodedcorrectlylbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulisthltiisvsayernlotgsnrilgbelbceneodndaedddcocedrortecllyabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccd")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "aabcmnopqrzbd", "baancmqopbrzd")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "SVmyrrpYEn", "mSVryrEpYn")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "ivxGgx", "xivxGg")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "1lmnopeencodedanddecodedcoorreclynopqrstuvwxyzabc6", "m1lpnoneedcoaeddndoecddeocoerryclpnosqrvtuywxbzac6")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdeefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclbljkpnosqrvtuywxbzadclistbllbaaecdhfgbijecdhfgkijnlm")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzajYcnklulmpnosqrvtuibcljkomnbpzcab")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "aabthisisaverylongstringbllbeencodeabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZdanddecodedcorrectlycdefghijklmnopqrstuvwxyzbcd", "baaithssieavlrygonrstginlblebeoncadedbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXaZddndoecddercocreytlecdhfgkijnlmqoptrswuvzxydbc")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcast2b1534c6cuddxvwbyaecdgfikhjnlmzoplbabc")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "abcdefgxXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorresctly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZhijklmnopxqrstuvwxyabcdefghijklmnopzbabc", "cabfdeXgxcabfdeighljkamadbcithssieavlrygonrstginlblebiceneodndaedddcocedrorcesytl423756A89cBCFDEIGHLJKPNOSQRVTUYWXiZhljkomnqpxtrswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabc", "cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedboaecdhfgauidbcljkhmtiisvsayernlotgsnriugbttiosh1ul423515x6wayzrbccrenlyqoptrswuvzxycabbyzcab")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijaklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhilakomncpbfdeighljkomnepennyqoptrswuvzxycab")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvabcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmnyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsauvdbcgefihuljkhmtiisvsayernlotgsnriugbttioshbuaecdhfgijdljkpnosqrvtuywxbzadclistbllbaaecdhfgbijecdhfgkijnlmayzbc")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "abcdefghjijklnonpqrstuvwxyzabc", "cabfdejghkijolnqnptrswuvzxycab")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrsabc", "cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqbsac")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "abcdefghijklmnopmqrstuvabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijaklmnopbcdefghijklmnopeenynopqrstuvwxyzabcwxyzbabc", "cabfdeighljkomnqpmtrsauvdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgaijmklpnodbcgefjhimklpnoneeoynrpqustxvwayzwbczxybbac")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "abcdefgkhjijklnopqrstuvwxyzabc", "cabfdehgkjjinklqoptrswuvzxycab")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "hjghhgicuegtfbawqwemeuifsunakjqskjpskh", "ghjghhuictegafbwwqeemfuinsujakkqssjpkh")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "abcdefghijkabababcdefghuijklmthisisaverylongsabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabctringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngcabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarctgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrs1ab423c56dcdwuvaxydbciefjghmklpnoazbclb")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttccabcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabccbnjukfug", "^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctccabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbabccunjukfg")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "abcdefghuijklmtxabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjklmnopzbabccmnobc", "cabfdeughkijtlmbxaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxyaabdbcgefjhimklpnosqrbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuhcgljkomnbpzcabncmcob")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "ababccdabcdefghijkabcdefgabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugchijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc", "aabcbcbdaecdhfgkijcabfdebgaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tytcccjbnfukcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjukfugchgckijnlmqoptrswuvaxybbabaodccithssieavlrygonrstgintbusituhosldltielbceneodndaedddco^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukeugodcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbac")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "abcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencabcccdecodedcorrectly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieanccbcecddcocedrortec2ly534867B9ADCcGEFJHINKLQOPTRSWUVZXY")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "abcdefghijklmnopqrstuvwxyzabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclabccddbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabcbabc", "cabfdeighljkomnrpqustxvwayzdbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbccabdcdabadbcgefjhibkaecdhfgkijaladbcgefihjljkhnorpqustxvwayzmbclnoomncpbfdeighljkomnepennyqoptrswuvzxycabbbac")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "ababdccdaabcdefghjijklmncopqrstuvwxyzabcdbabcdd", "aabcbdacdcabfdejghkijnlmpcosqrvtuywxbzabcdcabdd")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "thissisaverylongstringbllbieencodedanddecoddcorrectly", "ithissvsayernlotgsnrilgbilbneedcoaeddndoeccddrortecly")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoeyeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrscabdcdwuvaxydbciefjghmklpnoazbclb")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "4%^&*8%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfug", "^4%8&*^%*&&ycttbccanjdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhiaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccckddolmbpzcab312645ukfg")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjilykomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzbc")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "abcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaasbcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstuvwxyzabc", "cabcabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbbasecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubfdejghkijnlmpcosqrvtuywxbzac")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "nalmno", "lnaomn")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvywxyabcdefghijklmnopzbabc", "cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuxywbyaecdhfgkijnlmzopbbac")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "ivabcdefghijklmnopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabcGgx", "aivdbcgefjhimklpnoaqrdbcgefjhimklfnorpqustxvwsyzvtuywxcabfdeighljkomnbpzcabxGg")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabclnonpqrstuvwxyzabc", "cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbanclponsqrvtuywxbzac")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "abcabcdecfababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcd", "cabcabcdebfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycabd")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaadddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmsopvtuywxbzacceeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVabcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnmyrSpYEnd", "aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcbVaecdhfgijdcabfdecabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzahcgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkynmprSnYEd")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "abcdefghijklmnopqrabcdefghiaabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcjklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc", "cabfdeighljkomnrpqcabfdeighbaaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafceighljkomnrpqustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbjbcmklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbac")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz01abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrecl23456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxya01dbcgefihuljkhmtiisvsayerklonlmbopecdhfgkijnlmeopceneodndaedddcocedrorlec423756A89DBCGEFJHIMKLPNOSQRVTUYWXeZryclpnosqrvtuayzcbYljkmnlounrpqustcvb")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnorqvustxvwzhy4ab&%^7*8y6tryl^mt^%*d&ycttbcaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgjifmklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYnd")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncbdaecdhfgkijnlmqoptrswuvaxydbcgefbhircrtec2ly534867B9AECDHFGKIJOLNRPQUSTXVWYZ")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "4%^&*8%*^&y&ttcccabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbnj123456kfug", "^4%8&*^%*&&ycttaccdbcgefjhimklpnosqrvtuywxcabfdejghmklpnoazbbbc1nj423k56gfu")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "4%^&*876tyylrmtlskifnmwdabcccddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&yttcccbnjukfug", "^4%8&*t76lyytrmklsnifdmwcabdccfdferryhf%j^x*^bXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYt&yctcncbkjugfu")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "abcdefcghijklmnopqrstuvwxy", "cabfdehcgkijnlmqoptrswuvxy")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "1labfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugcmnopeencodedanddecodedcoorreclynopqrstuvwxyzabc6", "a1lcbffdejghkijnlmqoptrswuvtxyshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctayz%b4*^&687ytymlrstlokonifdmwfdd^%*y^&cttbccunjukfmgcpnoneedcoaeddndoecddeocoerryclpnosqrvtuywxbzac6")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "abcdefghijklmunopqrstuvbthisisaverylongstringbueencodedajnddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuceneodjdadndoecddercocreclybaaecdhfgkijnlmqoptrswuvzxydbc")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "abkcdefghijklabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcmno", "kabecdhfgkijblaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepyceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalncmo")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "bPRUlgbabkcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnoluX", "RbPgUlbbaakcdbcgefihuljkhmtiisvsarewoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxybauecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbclnouX")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "aijklmnopddefghijklmuvbc", "jaimklpnoeddhfgkijulmcvb")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "XX", "XX")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "xXabcdefghijklmaabcdthisisaverylongstringbllbieencodOPQRSTUVWXYZ", "axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncPdOSQRVTUYWXZ")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "abcabcdefghijklmnopdefghijklmmunopqrstuvbc", "cabcabfdeighljkomnepdhfgkijmlmounrpqustcvb")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "abcdefghijklaabcdefabcdefnghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjijklnohpqrsmtuvwxyzabcmno", "cabfdeighljkbaaecdbfaecdgfnihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggcihjljkhnorpqtsmwuvzxycabomn")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "abcdefghijkabababcdefghuijklmthisisaverylongstrinabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabcgbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbnaecdhfgauidbcljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnodbcgefjhimklpnoneeoynrpqustxvwayzgbctbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrs1ab423c56dcdwuvaxydbciefjghmklpnoazbclb")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "SVmabababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddyrSpYEn", "mSVaabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdSyrEpYn")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstrinqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnrisqrvtuayzcbYljkmnlounrpqustcvbkijnlmzopbbac")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklodedcorreclynopqrstuvwxyzabcccdd", "aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijdlocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "ababdccdaabcdefghjijklmnbcopqrstuvwxyzabcdbabcdd", "aabcbdacdcabfdejghkijnlmobcrpqustxvwayzdbcbbadcd")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "ababcabcdefghijklmnopdefghijklmmunopqrstuvbcababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "aababcdbcgefjhimklpnofdeighljkummpnosqrvtuabcbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "abcdefghuijklmtxabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytabcdefghijklmnotcccbnjukfugcghjklmnopzbabccmnobc", "cabfdeughkijtlmbxaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxyaabdbcgefjhimklpnosqrbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&ycabfdeighljkomnctcncbkjugfuhcgljkomnbpzcabncmcob")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "thisisaverylongstringbutitdshoiuldstillbabcdefgly", "ithssieavlrygonrstgintbuditoshliutdslilbbaecdlfgy")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcddorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc", "dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedcabbcaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcrdocrenlyqoptrswuvzxycabbyzcabighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaichljkomnbpzcaz")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnowdddffrrehfyj^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfnkabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcwnodddrffhrejfy*^%y^&cttbccunjukfgc")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "abcdefghijklmnopqrstabccdefghjklmnopzbalbc", "cabfdeighljkomnrpqastcbcfdejghmklpnoazbclb")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "abcdefghuijklmthisisaverylongstringbutitsbhouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiutbtsuhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcddefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcfdejghadidbcgefihuajkdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXeZryclpnosqrvtuayzcbYljkmnlounrpqustcvbkijnlmzopbbac")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "abcabcdefghijklmnopdekfghijklmunopqrstuvbc", "cabcabfdeighljkomnepdgkfjhimklounrpqustcvb")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "1labfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugcmnopeencodedbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddqrstuvwxyzabc6", "a1lcbffdejghkijnlmqoptrswuvtxyshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctayz%b4*^&687ytymlrstlokonifdmwfdd^%*y^&cttbccunjukfmgcpnoneedcobedaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlosglitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedanbdaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomntpswuvzxycaboecddercocrenlyqoptrswuvzxycabdccrdqustxvwayz6bc")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "abcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugczabc", "cabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwhyadbcgefrhllmtoskfoiwnmddd*f%y^&cttbccunjukfzgccab")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "4%^&*8d%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfug", "^4%8&**d%y^&t&tcccjbncabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighbjaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdmklzopbba2c1534f6kug")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcd", "^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucabd")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "1lmnopeencodedanddecodeudcoorreclynopqrstuvwxyzabc6", "m1lpnoneedcoaeddndoecudeodcrorlecoynrpqustxvwayz6bc")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefathisisaverylongstringbutitshoabcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstiaabcdefghijdklmnopqrzbdlabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibceencodedanddecodedcorrectlybcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc", "dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdehatiisvsayernlotgsnriugbttioshcabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistbaaecdhfgdijmklpnozqrlbdcabfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzadccgefbhieceoncddedancdeeododcerrlctcybfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabjhimklpnoazbzc")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "hhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&abcdefghijklmnopjpskabdh", "jhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%a^&dbcgefjhimklpnosjpbkadh")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "abcdefghijklmnopqrstuvwxyabcdefabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcddghijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaecdbfaaccdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubgddjhimklpnoazbbc")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "hjghgicuegtfbawqwemeuifsunakjqskjabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugcpskabdh", "ghjihgecufgtwbaeqwumesifaunqkjjskcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcugkpsdabh")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "dabkcdefghijeeklmn", "bdadkcgefjhikeenlm")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "ieencodedanddecoddcorrectly", "eieoncddedancdedodrcocreytl")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccdabcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcdlmnopqcrstabccdduvabcdefghijkabababcdefghuijklmthisisaverylongsabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabctringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbcwxyabcdefighjklmnopzbalbc", "cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoeyeoncddedancdeeododcerryclpnosqrvtuywxbzacccbdaecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfulcdomncpqtrscabdcdauvdbcgefjhibkaaabdbcgefihuljkhmtiisvsayernloagsdbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycabitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcast2b1534c6cuddxvwbyaecdgfikhjnlmzoplbawbcaxydbciefjghmklpnoazbclb")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "1456", "5146")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "abkcdefghijeklmhjghgicuegtfbawqwemeuifsunakjqskjabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugcpskabdhno", "kabecdhfgeijmklghjihgecufgtwbaeqwumesifaunqkjjskcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcugkpsdabohn")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyabcdefghijklmnopqrstuvwxyzzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxbyaecdhfgkijnlmqoptrswuvzxybza^4%8&*t76lyytrm*^%y^&tdtcccjbnfukcugcedrortecblyVcSrmyYSpdEn")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklomnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljknomzopbbac")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreb", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobre")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "anbcdefghjijklnonxpqrstuvwxyzabc", "banecdhfgjjinklxonrpqustxvwayzbc")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "abccabcdefghuijklmthisefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdd", "cabbcaecdhfgjuimklithfseighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcd")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "abcdefghuijklmthisisaverylongstringbutitsbhouldstillbaabcdefghijklmnopbcdefghijklmnopeencocorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiutbtsuhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncrcocrenlyqoptrswuvzxycab")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc", "cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbutiyoshdulistbllneedcoaedbnaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzapcoazblbcvmnywxbzadccadbbc")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "abcabcdefghijklmnopddefghijklmunopqrabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorrebcstuvbc", "cabcabfdeighljkomndpdgefjhimklounrpqcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobretcsbuvc")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "abacbccdababdccdd", "aabccbacdbbacdcdd")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "babcdefghijklmnop", "bbaecdhfgkijnlmop")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "uabcdefghjijklnonpqrstuvwxjyzabc", "buaecdhfgjjinklponsqrvtujwxayzbc")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "thietyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectly", "ithyetryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytl")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "ababdccdaabaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccdefghjijklmncopqrstuvwxyzabcbabcdd", "aabcbdacdaabcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzcbcfdejghkijnlmpcosqrvtuywxbzaacbdbcd")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "abcdefghjijklnonpqrstuvwxyzabcabocdp", "cabfdejghkijolnqnptrswuvzxycaboabpcd")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "abaxabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZbccdthisisaabccdd", "aabbxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcbchdtiisasacbcdd")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "babababcdefghijklmahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstuvwxyzbabctcccbnjukfugcfghijklmnopeeancodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklbahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrvtuywxazbtbccccjbnfukcughfgkijnlmeopneadcoaeddndoecddercocrenlyqoptrswuvzxycabdccd")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "abcdefghabcdefgkhjijklnopqrstuvwxyzabcjijkdlnopqrstuvwxyzabc", "cabfdeaghdbcgefjkhkijolnrpqustxvwayzjbckijndlqoptrswuvzxycab")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "abcdefghijkabcdefghjdiabcdefghuijklmthisgisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuimklithisgesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "thisisaverylongstringbutitdshoiuldstillbabcdgly", "ithssieavlrygonrstgintbuditoshliutdslilbbagcdly")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "4%^&*8%*^&ytcbnj123456kfug", "^4%8&*^%*t&yncb2j1534f6kug")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "ivabcdefghijklmnopqrabcdeabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvtwxyzabcfghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabcGgx", "aivdbcgefjhimklpnoaqrdbcbeaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustwvtzxycabhfgkijnlmpofsqrvtuywxtzswuvaxydbcgefjhimklpnoazbGbcgx")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnoabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcpzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmboaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjkjynlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabbpzbalc")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "abcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvzxycabomndwdfdferryhf%j^a*^bdaecdhfgkijalmdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZqustxvwbyzVcSrmyYSpdEnt&yctcncbkjugfuc")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "abcdefghijkabababcdefghadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndopzbalbc", "cabfdeighajkbbacabfdeaghbdaecdhfgkijnlmqopithssieavlrygonrstginlblebiceneodndaedddcocabfdejghkijnlmqopsvrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighkfjnlmqoptrswuvzxycabncbkjugfudcercocreytlSbcyVmprSnYEpdoazbclb")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "rthiedabcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabcandorrectlyababccdd", "hrtdiecabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFKHINLMQOPTRSWUVZXYqoptrswuvzxycabdanrortecalybbadccd")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "awxyabcdefghijklmnopzbazc", "xawbyaecdhfgkijnlmzopzbac")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "abkcdefghijeknlmnabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcnopzbalbco", "kabecdhfgeijlknamndbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkhmadbcgefrhllmtoskfoibnmdwd%df&*^aytdbcgefjhimklpnormqcstctcncbkjugfuocnbpzbalco")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "abcdefghijkabababcdefghuijklmthisisavnerylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabfdeughkijtlmshiaisevnlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljknmmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazb2l11345456")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "thisisaverylongstringbutbitdshoiuldstillbabcdefgly", "ithssieavlrygonrstgintbutbihdsuoisldltialbdbcgefly")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreatldbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdacabfdeighljkomnrpqbaaecdhfgkijnlmcobfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabdndoecddercocreytlaabcbcmddpnomqrustxvwcabfdejghkijolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "thisisaverylongstringbutitshouldstillbeencodedanddelcodbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddedcoaabcdefghijdklmnopqrzbdrrectly", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcadbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuimklithssieavlrygontlsnriugbttioshdulistbllbaaecdhfgkijnlmboabcaecdhfgkijnlmmopsqrvtuywxazbcbcpdddbcgefjhimklpnoneedcoaeddndcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzebcdcocedrorlecoynrpqustxvwayzcbcdcdcedaoadbcgefjhildkomnrpqdzberrlcty")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongnlstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoylnngtlsnriugbttioshdulistbllbaaecdhfgdijbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "thisisasverylongstringbutitdshoiuldstillbabcdgly", "ithssivasyernlotgsnriugbttihdsuoisldltialbdbcygl")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "abcdefghijklmnopqrstuvwxyabcdefghijkabcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabclmnopzbabc", "cabfdeighljkomnrpqustxvwbyaecdhfgkijcabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwayzlbcomnbpzcab")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "abkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxthisisaveabcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbcyyzabcmnabcdo", "kabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwithssieavcabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkmnlounrpqustcvbzyycabamndbco")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijabcdefgkhjijklnopqrstuvwxyzabcwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcstillbeababdccdababccddrrectlyuvwxyzabc", "cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihubjaecdkfgihjljkpnosqrvtuywxbzaxcw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWaYZsbcltielbaabcbdacdbbadccrdrteculyxvwayzbc")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "abcdefghijkabababcitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabsituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "abcdefgefghibc", "cabfdefgeighbc")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "abkcabcdefghijklmnodefghijeeklmn", "kabbcaecdhfgkijnlmeodhfgeijlekmn")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijrlmcrenlyqoptrswuvzxycab")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnodbcgefjhimklpnoneeoynrpqustxvwayzbc")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "ababdccdaabcabcabcdefghijklmnopdefghijklmunopqrstuvbccdd", "aabcbdacdcabcabcabfdeighljkomnepdhfgkijulmpnosqrvtucbcdd")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "abcdefghjijklmnopqrstuvwx%^&*876tyylrmt^%*^&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuv^x%8&*t76lyytrm*^%y^&cttbccunjukfgc")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddabcyzbabc", "cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaaddybcazbbc")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "4%^&*876tyylrmtlskooifnmwddabcdefghijacbccklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsioomfndwdcabfdeighcjacbcmklpnosqrvtuywxazbdbcrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "abcdefghijkldmnthiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectlyopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "cabfdeighljkndmithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytlqopbraecdhfgkijnlmpofsqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmboaecdhfgkijulmpnosqrvtuabcxabbXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcocabfdeighljkomnrpqustxvwbyaecdhfgciberrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXdZcgefjhimklpnosqrvtuywxczbd")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabddefghijklmunopqrstuvbclongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwadabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVabcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnmyrSpYEndxyzabcccdd", "bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabdabfdeighljknmuqoptrsbuvoclsngitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtudwacabfdeighljkbmaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYsqrvtuywxczbaSVdbcgefdhjbiaecdbfaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzgbcihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjmlnSyrEpYxndayzcbcdcd")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "thisisaverylongstringbutitshouldstillbeencodedanddelcodbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijkbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongnlstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddedcoaabcdefghijdklmnopqrzbdrrectjly", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcadbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuiakbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuimklithssieavlrygonsnlitrbngiuthtsloutdslilabadbcgefjhipdddbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlithssieavlrygontlsnriugbttioshdulistbllbaaecdhfgkijnlmboabcaecdhfgkijnlmmopsqrvtuywxazbcbcpdddbcgefjhimklpnoneedcoaeddndcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzebcdcocedrorlecoynrpqustxvwayzcbcdcdcedaoadbcgefjhildkomnrpqdzberrjctly")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "abcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnabcdefghjijkdlnopqrstuvwxyzabcostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln", "cabfdejghadidbcgefihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmcabfdejghkijndlqoptrswuvzxycabtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjln")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "ababdccdaabcabcabcdefghijklmnopdefghijklmunopqrstuvbccddabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "aabcbdacdcabcabcabfdeighljkomnepdhfgkijulmpnosqrvtucbcadddbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycab")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "abcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrsabcdefghijklmunopqabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcrstnuevbctuvwxyzaubc", "cabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrcabfdeighljknmuqopcabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbascrutnbevuctxvwayzcub")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "XabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcX", "bXaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadccndmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycabX")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "abcdefghijklmnopqrstuvwxyzbaabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcbc", "cabfdeighljkomnrpqustxvwbyzbaaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecddeacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbaccb")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "ababdccdaabaabcdefababccdthisisaverylongostringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccdefghjijklmncopqrstuvwxyzabcbabcdd", "aabcbdacdaabcabfdeaabcbchdtiisvsayernlosgoitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycabecdhfgjjimkloncrpqustxvwayzbbccabdd")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "VPchkSpKkj", "cVPShkkpKj")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "abcdefghijklaaabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcdbcdefghjijklnohpqrstuvwxyzabcmno", "cabfdeighljkaaadbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomncabfdeighljknmuqoptrsbuvacaXbxcabfdeighljkamadbcithssieavlrygonrstginlblebicenaoddbcgefjhimklpnosqrvtuywxcabfdeighrbccreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYecdhfgkijnlmqoptrswuvzxydbcdbcgefihjljkhnorpqustxvwayzmbcno")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZrecabaabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefmnopzbabccdefghijklmnopqrstuvwxyzabcpqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcreaabcabfdeighkujnlmqopshrvtuywxcabfdejghmklpnoazbbbcecdhfgkijnlmqopbraecdnfmzopbbadccgefjhimklpnosqrvtuywxbzaqcptrsbuvc")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabc", "cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcoxawbyaecdhfgkijnlmzopzbadceacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbac")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "4%^&*8%*^&yttcccbnj123456kfababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcug", "^4%8&*^%*t&yctcncb2j1534f6kaabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoec%d4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbubcg")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnoabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdeqfghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcpzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmboaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcfeqjghyijmklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzazcplbabc")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "abcdefpqrstuvwxyabcdefghibc", "cabfderpqustxvwbyaecdhfgcib")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "abfcdefghjijklmnopqrababccdababccddstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc", "fabecdhfgjjimklpnoaqrbbadccaabcbcsddvtuywxbza^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgnjyqoptrswuvzxycab")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "abcdefghuiagbcdjklmthisdisaverylongstrinbcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughgiadbcljkhmtdisaisrveoylsngitrcnbfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabcopabcdefghuijklmthiabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcy", "ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercobraecdhfgauidbcljkhmtiisvsayernlotgsnriugbttioshdulistbladcagefihjljkomnrpqustxvwayzlbcabadbcgefjhimklerryclpnosqrvtuywxbzapcocabfdeughkijtlmahibbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbybc")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "4%^&*876tyylrmtlskifnmw4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyytrmklsnif4mw&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgdfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "thisisaverylongstringbllbieencodedanddecodrrectl", "ithssieavlrygonrstginlblebiceneodndaedddcoerrlct")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedagabcdefghijklmnopqrstuvwxynddecodabcdefghjijklmnopqrstuvwxhyabcdefghijklmnopqrstuvwxyzzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaedbgaecdhfgkijnlmqoptrswuvnxyedddcocabfdejghkijnlmqoptrswuvyxhcabfdeighljkomnrpqustxvwzyz4ab&%^7*8y6tryl^mt^%*d&ycttbccunjukfegcodcerrlctcybmSVSyrEpYnd")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrabcdefgefghibceclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercobraecdefghfgciblecoynrpqustxvwayzbc")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "aabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbuabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopabubbcecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "abcdefababccdthisisavertringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjdijklnopqrstuthissisaverylongstringbllbieencodedanddecoddcorrectlyvwxyzabcyzabc", "cabfdeaabcbchdtiisvsaternriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgijdljkpnosqrttushissieavlrygonrstginlblebiceneodndaedddcoodcerrlctwyvzxycabayzbc")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopaabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectlystuvwxyabcdefghijklmopzbabcbccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopawxyabcdefghijklmnopzbazbcencodedanddecodedcorreclynopqrstuvwxyz4%^&*8%*^&yttcccbnj123456kfuggdedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmaopcabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodndaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcabcbccabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoxawbyaecdhfgkijnlmzopzbaebconcddedancdeeododcerryclpnosqrvtuywx%z4*^&*8%y^&cttbcc1nj423k56gfuegdndaedddcocedrorlecoynrpqustxvwayzbc")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "abcdefghjiaboacdefijklmnojklmnopqrsbtuvwx%^&*876tyylrmthisisaverylongstringbueencodedanddecodedcorreclyt^%*^&yttcccbnjukfugc", "cabfdejghbiacoafdekijnlmkojnlmqopbrsvtu%wx*^&687ytymlrithssieavlrygonrstginebuceneodndaedddcocedrorlec^yt^%*t&yctcncbkjugfuc")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "abcdefghijklmnopqrstuvwxyabcdefghijklmnabcdefghjijklnopqrstuvwxyzabcopzbabc", "cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmcabfdejghkijolnrpqustxvwayzobcbpzcab")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "abcdefghjdijklnyopqrstuvfwxyzabc", "cabfdejghjdinklpyosqrvtuxfwayzbc")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "4%^&*8%*^&yttcccbnjxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "^4%8&*^%*t&yctcncbXjxcabfdeighljkamadbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdaddncdeeododcerrlctcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqoparadbcgefjhimklbnoecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzybcaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXZ")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaaabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabmcdefighjklmnopzbalbabkcdefghijklabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcmnoabcccdd", "aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllaaadbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxycbmfdehigljkomnbpzbalkabecdhfgkijblaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepyceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalncmboacccdd")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabc", "cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnoabcdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghyijmklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzavcuywxbzac")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd", "aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYnd")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooiabcdef4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugghjijklnopqrstuvwxyzaxbcfnmwddtdf%*^^&yttcccbnjukabcdpqrstuvwxyzabcfugc", "fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioocabfde^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukgugihjljkpnosqrvtuywxxzafbcwnmtdd%df^*^t&yctcncbkjucabqdptrswuvzxycabgfuc")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "abcabcdefghijklmnSVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEn", "cabcabfdeighljkSmnyVmcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeecddcocedrorlecoynrpqustxvwayzYbcEn")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "abcdefabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabchjijklmncopqrstuvwxyzabc", "cabfdecabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbhbcjjimkloncrpqustxvwayzbc")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "abacbccdababdccdabcdefghjdijklnopqrstuvwxyzeabcd", "aabccbacdbbacdcbdaecdhfgijdljkpnosqrvtuywxazedbc")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "abcdefghuijklmthisisaverylongstringbutiabcdefghijkabcdefghijkzabccddbabctshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiutcabfdeighajkdbcgefjhiakzcbcbddcabhtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "abcdefghabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabcjijklnopqrstuvwxyzabc", "cabfdeaghdbcgefjhibkaecdhfgkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiutsytuhosldltielbceneodndacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabzopbbamclwnvzxycabdcdbbaicjljkpnosqrvtuywxbzac")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "abcdefghijklmunopqrstuvbthisisaverylongstringbueababccddencodedanddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuaabcbceddoncddedancdeeododcerryclacadbcgefjhimklpnosqrvtuywxczbd")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "thisisaverylongstrinababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthiseisaverylongstringbutitshouldstillbijklmnopzbabclmnvwxyzabccddbabcdanddelcod4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugrectly", "ithssieavlrygonrstainbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithisevsayernlotgsnriugbttioshdulistbllkijnlmzopbbamclwnvzxycabdcdbbaacddndcel4od&%^7*8y6tryllmtoskfoiwnmadddbcgefjhimklpnosqrvtuywxazbdbcrffhrejfy*^%y^&cttbccunjukfegrlcty")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "hhjghabcdefghjiijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&abcdefghijklmnopjpskabdh", "jhhaghdbcgefihjkijnlmqoptrswuvyzxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^cabfdeighljkomnppjaskhbd")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "abcdefghjijklrmtlskooifnmwdddf%*^&yttcccbnjukfugc", "cabfdejghkijmlrstlokonifdmwfdd^%*t&yctcncbkjugfuc")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "abcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstutvwxyabcdefghijklmopzbabc", "cabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzsvutywxcabfdeighljkpmoazbbc")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "aabc4%^&*8%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfugklmnopqrstuvwxyabcdefghjklmnopzbuabcbcdefghijklmnopqrabcdefgpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baa%c4*^&*8%y^&t&tcccjbncabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighbjaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdmklzopbba2c1534f6kkugnlmqoptrswuvaxydbcgefkhjnlmzopabubbcecdhfgkijnlmqopbraecdpfgsqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "abcdefghuijklmthisisaverylongstringbutitsabcdefghijklmnohouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorrecrthiedabcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabcandorrectlyababccddlynopqrstuvwxyzabc", "cabfdeughkijtlmshiaisrveoylsngitrbngiutatsdbcgefjhimklhnoloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorrecithaeddbchefghjbhaecdhfgjjimklpnosqrvtuxwzayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkagdhjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGLIKOMNRPQUSTXVWoYZrpqustxvwayzabconderrlctbyacabdcdnlyqoptrswuvzxycab")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "thisisavlerylongstringbutitdshouldstillbabcdefghijklmnopeencoahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcdednanddecodedcorrecly", "ithssilavyernlotgsnriugbttihdsloutdslilbbaecdhfgkijnlmeopcenhoadbcgefrhllmtoskfoiwnmddd*f%y^&cttbccunjukfdgcneddancdeeododcerrycl")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "abcdefghijklmnopqrstabccdduvwxyabcdefighabcdefghijkabababcdefghadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndopzbalbcjklmnopSVmyrSpYEnzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyaecdgfibhaecdhfgkijaabbbaecdhfgaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnorqvustxvwzhy4ab&%^7*8y6tryl^mt^%*d&ycttbcaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgjifmklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYondbpzbalkcjnlmSopyVmprSnYEazbclb")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "acbcabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytqtcccbnjukfugc", "bacbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&ycqtbccunjukfgc")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "abcdabcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabcefghijklmnopqrstuvwxy", "cabbdaecdhfgauidbcljkhmtiisaesrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhibkaecdhfgkijaladbcgefihjljkhnorpqustxvwayzmbclnoomncpbcabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjilykomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzubcxvwayzebchfgkijnlmqoptrswuvxy")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "abcdefghuiabcdjklmthisilsaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithlsivsayernlotgsnriugbttioshdulistbladcagefihjljkomnrpqustxvwayzlbcabadbcgefjhimklerryclpnosqrvtuywxbzac")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcabclnonpqrstuvwxyzabc", "cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecwdaaxydbcgefjhimklpnoazbezcodccabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarcrlecoynrpqustxvwayzybcazbabclbcnnorpqustxvwayzbc")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "thiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttncccbnjukfugcdecodedcorrectly", "ithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&nttcccjbnfukcugcdeeododcerrlcty")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "abcdefghijkabababcdefghuijklmthisadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEndnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabfdeughkijtlmshiaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEodncpbfdeighljknmmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazb2l11345456")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "abcdefghijklmualmnonopqrstnuvbc", "cabfdeighljkamunlmoonrpqnstbuvc")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "aabcdefababccdthisisaverylolngstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc", "baaecdbfacabtcdshiaisrveoylglnrstgintbusituhosldltialbcbcgddjhimkl312645pnosqrvtuywxbzac")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdefghibc", "cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnribgaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccfdeighbc")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "abcdefghijklmnopqrstabccdduvwxyabcabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopzbalbc", "cabfdeighljkomnrpqastcbcuddxvwbyabcaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmzoplbabc")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "tarbAuy", "rtaubAy")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstriIngbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcd", "cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmboaecdhfgkijulmpnosqrvtuabcxabbXaecdhfgkijalmcabhdtiisvsayernlotgsIribngblleieoncbdaecdhfgkijnlmqoptrswuvaxydbcgefbhircrtec2ly534867B9AECDHFGKIJOLNRPQUSTXVWcYZfdeighljkomnrpqustxvwbyzcd")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEndnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibc", "cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEodncpbfdeighljkomnepennyqoptrswuvzxycabecdhfgcib")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "abcdefghuijklmthisisaveryylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencodedanddecodedcorreclynopqrstuvtwxyzabc", "cabfdeughkijtlmshiaisrvelyygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmfopneedcoaeddndoecddercocrenlyqoptrstuvywxbzac")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijnklmnoplmnopbcdefghijklmnopeenynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghnijmklpnonlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "abcdabcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabawxyabcdefghijklmnopzbazccdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzaabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcbclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabcefghijklmnopqrstuvwxy", "cabbdaecdhfgauidbcljkhmtiisaesrveoylsngitrbngiuthtsloutdsailwbaaxydbcgefjhimklpnoazbczcfdejghkijnlmqoptrswuvzxycabalbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopbcaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjkjynlmqoptrswuvzxybaaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecddeacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbaccbalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabwuvzxycabgefjhimklpnosqrvtuywx")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "abababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxhhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhyzabcccdd", "aabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuhwxghjbhaecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugbgaecdhfgkijnlmqoptrswuvzxyuictegafbwwquemumesifaunqkjjskkpsdabzhycabdccd")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "4%^&*8%*^&yttcccbnjxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjiivGgxjklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "^4%8&*^%*t&yctcncbXjxcabfdeighljkamadbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdaddncdeeododcerrlctcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqoparadbcgefjhimklbnoecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgijigvGkxjolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabclghijbcdefghijklmn", "cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjkijolnrpqustxvwayzlbcighcjbfdeighljkmn")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcderfghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc", "cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbutiyoshdulistbllneedcoaedbnaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabrdehfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzobcbpzcabnlmxvwayzcbcbddcab")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "abcdefghijklaaabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthWXYZcdefghijklmnopqrstuvwxyzbcdbcdefghjijklnohpqrstuvwxyzabcmno", "cabfdeighljkaaadbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomncabfdeighljknmuqoptrsbuvacaXbxcabfdeighljkamadbcWthZXYecdhfgkijnlmqoptrswuvzxydbcdbcgefihjljkhnorpqustxvwayzmbcno")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabgcdahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabc", "cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnoabcdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghyijmklpnosqrvtuywxbzabclbaadgcbahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrttccccjbnfukcuggefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzubcxvwayzbc")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "abcdefghuiabcdjklmthisisaverylongstringbutitshoculdstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughbiajcdmklithssieavlrygonrstgintbusitchodulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgnimbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "abcdefghijklmunopqrgsabcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdeefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxvyzabcldstillbaabcdefghijbcdefghijklmntnuvbc", "cabfdeighljknmuqopsrgcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclbljkpnosqrvtuvwxayzlbctdslilabadbcgefjhidbcgefjhimklnntbuvc")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "abcdefghijklmnopqrstuvwxyabcdefghijklmnabcdefghjijklnopqrstuvwxyzabcopzjbabc", "cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmcabfdejghkijolnrpqustxvwayzobcjpzbbac")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "aabcdefabab4%^&*8%*^&yttcccbnj123456kfababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcugccdthisisaverylolngstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc", "baaecdbfa4ab&%^%*8&*^tytcccjbn312645akfbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddco^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukeugodcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbagcudccithssieavlrynoltgsnriugbttioshdulistbllcabdcdighljk2m1534o6nrpqustxvwayzbc")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjbukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugc", "fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdftd^%*y^&cttbccbnjaukdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabgfuc")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "abcdryylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencoalmnodedanddecolynopqrstuvtwxyzabc", "cabydroylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepfcenloaomnddedancdeyolpnosqrvtuxtwayzbc")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "abcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwgxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvygxbzancmdowfddrfrfeh^yj^%*aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEyd&cttbccunjukfgc")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "abcdefghijklaabcdefabcdefnghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*gcghjijklnohpqrsmtuvwxyzabcmno", "cabfdeighljkbaaecdbfaecdgfnihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%ggcihjljkhnorpqtsmwuvzxycabomn")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "abcdefghijklmnthisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectlybcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc", "cabfdeighljktmnshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedanldedcocedrortecblyecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "4%^&*876tyylrmtlskifnmwdabcccddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&Vyttcccbnjukkfug", "^4%8&*t76lyytrmklsnifdmwcabdccfdferryhf%j^x*^bXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYy&Vcttbccunjfkkug")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcdefghijklmnopabcdefghuijahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcabclnonpqrstuvwxyzabc", "cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbaecdhfgkijnlmaopdbcgefihuhjadbcgefrhllmtoskfoibnmdwd%df&*^aytdbcgefjhimklpnormqcstctcncbkjugfulckhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecwdaaxydbcgefjhimklpnoazbezcodccabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarcrlecoynrpqustxvwayzybcazbabclbcnnorpqustxvwayzbc")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "abcdefghuiatbcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc", "cabfdeughtiadbcljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgnimbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "abcabcdefghuijklmthisisavewrylongstringbwutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstquvwxyzabc", "cabcabfdeughkijtlmshiaiswvelrygonrstginubwttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubfdejghkijnlmpcosqrutqxvwayzbc")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "abcdefghijkabababcdefghuijklmthisisavnerylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklabcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwgxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugcmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556", "cabfdeighajkbbacabfdeughkijtlmshiaisevnlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkcabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvygxbzancmdowfddrfrfeh^yj^%*aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEyd&cttbccunjukfmgcomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "abcdefghjijklmnopqrstuvwxhyzab4%^&**876tyj^%*^&ytqtcccbnjukfugc", "cabfdejghkijnlmqoptrswuvyxhbza^4%*&*687jty*^%y^&ttqcccjbnfukcug")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "abcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencoababdccdaabcdefghjijklmnbcopqrstuvwxyzabcdbabcddqrstuvbc", "cabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopcenboadabdccbaaecdhfgjjimklcnbqoptrswuvzxycabadbdbcrdqustcvb")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "aabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc", "baaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafcebahecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfuhcgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcddefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWSVmyrrpYEnXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc", "cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcfdejghadidbcgefihuajkdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUVWSrmyYrpXEnrYZlecoynrpqustzvyYabkcjllnnmuqoptrsbuvjcimklpnoazbbc")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "thisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbc", "ithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalydbcgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclb")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "XabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnxopqrmstuvwxabcdefghjiuvwxyzabcyzabcX", "bXaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadccndmpxomqrustxvwcabfdejghviuywxbzazcycabX")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*8uabcdefghjijklnonpqrstuvwxjyzabc76tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabc", "cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^u*8cabfdejghkijolnqnptrswuvyxjbza6c7ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkagdhjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGLIKOMNRPQUSTXVWoYZrpqustxvwayzbc")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTVZ")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "hjghgicuegtfbawqwemumeuifsunaikjqskjpskabdh", "ghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "abcdefghijklmnoabcd", "cabfdeighljkomncabd")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "abcdefghijklmgnopqrstuvwxyz", "cabfdeighljknmgqoptrswuvzxy")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "habcdefghijklmgnopqrstuvwxyzbawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxazbwwquemumesifaunjikkqssjpbkadh")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "ad", "ad")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "abcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdeighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbc")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUV")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "121234563456", "112423356645")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "abbcd", "babcd")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboacd")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "abccd", "cabcd")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "athisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabd")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "habcdefghijklmgnopqrstuvwxyzbsawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "abcdefghijkabccdpqrstuvwxyz", "cabfdeighajkcbcqdptrswuvzxy")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomncabd")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "adabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "aaddbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUZ")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "abcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "cabfdeighljkomnrpqustxvwsyz201534867B9AECDHFGKIJNLMQOPTRSZUV")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdh", "dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "acbcd", "baccd")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "1211234563456", "1123126455346")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "abcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "abLcdefghijklmnopqrstuvwxyz0123456789ABvCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy201534867B9ADvCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "1212314563456", "1121236455346")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "abLcdefghijklmnopqrstuvwxyz012b3456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy2014b3756A89DBCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "abcbcd", "cabdbc")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "4%^&r*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%*&r687ltylrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ", "cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "abLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUV")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "athisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "13233456", "21343356")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "acbcdhabcdefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bachcdcabfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboacd")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "abcdefghijklmnopqrstuvwxyzs0123456789ABCDEUVZ", "cabfdeighljkomnrpqustxvwsyz201534867B9AECDZUV")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "abcdefghijklmn123456o", "cabfdeighljk1mn423o56")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "abLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV", "Labecdhfgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201b3aecdhfgkijnlmqoptrscabfdeighljknmgqoptrswuvzxy5Z4867B9AECDHFGKIJNLMQOPTRSUV")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "abLcd3efghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "Lab3cdgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "abLcdefghijklmnopqrsz0123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV", "Labecdhfgkijnlmqopzrs201b3aecdhfgkijnlmqoptrscabfdeighljknmgqoptrswuvzxy5Z4867B9AECDHFGKIJNLMQOPTRSUV")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "abcabcdefghijklmgnopqrstuvwxyzbcd", "cabcabfdeighljknmgqoptrswuvzxydbc")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "athisisaverylongstabcdringbutitshouldstillbeencodedecodedcorrectlybcdefghijklmnohabcd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddeoecddercocreytldbcgefjhimklhnocabd")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "dabccd", "bdadcc")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnor7qustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVmklanodbc")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpseabdh")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "1234656", "3125466")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "1212313456", "1121235346")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "abbacbcdcd", "babbacccdd")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "hjgathisisaverylongstabcdringbutitshouldstillbeencodedecodedcorrectlybcdefghijklmnohabcdhgicuegtfbawqwemumeuifsunaikjqskjpskabdh", "ghjhatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddeoecddercocreytldbcgefjhimklhnocabgdhuictegafbwwquemumesifaunjikkqssjpbkadh")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534867B9AECDHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "4%^&u*876t*ylfrmlskyooifnmwdadabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug", "^4%*&u687yt*rlfsmlokyfoiwnmddacabfdeighbjaecdhfgkijnlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfukug")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUV")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "addhjghgicuegtfbawqwemumeuinaikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieuinaqkjjskkpseabdh")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "abcdefghijklmn12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o", "cabfdeighljk1mnt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "thisisaverylongstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytl")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaiskjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinajskkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "4%^&*876tylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug", "^4%8&*t76fyllrmyskioomfndwdfdferryhf^^j^%*t&yctcncbkjugfu")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "abbbcd", "babdbc")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "51212313456", "25131241356")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "addhjghgicuegtfbawqwemumeuinaikjqskjpaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhskabedh", "dadghjihgecufgtwbaeqwmmuieuinaqkjjskdpajdhgghuictegafbwwquemumesifaunjikkqssjpbkasdhbkahed")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdacd")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "abcdefg23456o", "cabfde3g2645o")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "abcbdefghbijklmnop", "cabebdhfgjbimklpno")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "51habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaiskjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh212313456", "h51cabfdeighljknmgqoptrswuvzxyabshddhjgcgiguebtfqawmweeumfuinsusaiqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdab1h21235346")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "4%^&*876ehfyj^%*^&yttcccbnjukfug", "^4%8&*e76yhf%j^&*^tytcccjbnfukug")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "4%^&&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%*&&687ltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yttcccbnjukfug", "^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZHrpX", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWHYZXrp")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "abcdefghadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdijklmn123456o", "cabfdeaghbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUlZkomncabjdimkl2n15346o")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "512313456", "251331645")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "athisisaverylongstabcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgscabidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoeeddancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnju*kfug", "^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncb*juukfg")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "121231456abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd", "112123645cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdacd")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "Mveen", "eMven")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "abLcdefghijklmnopqrstuvwxyz012b3456789ABVZ", "Labecdhfgkijnlmqoptrswuvzxy2014b3756A89ZBV")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCabcdefghijklmn12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6oDEFGHIJKLMNOPQRSTUVZodabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABcabfdeighljk1mnt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcbD6oGEFJHIMKLPNOSQRVTUdZocabd")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "addhjghgicuegtabcdefghijklmnopqrstuvwxyzifsunaikjqskjpskabdh", "dadghjihgecuagtdbcgefjhimklpnosqrvtuywxfzinsukaisjqpkjaskhbd")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "abcdefghijklmno1212313456p", "cabfdeighljkomn1121235346p")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh", "dadghjihgecufgt112123534a6bwwquemumeainjikkqssjpakqdbeh")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbneqdcoaeddndoecddercocreytl")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditsheouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdieshloutdslilebeoncddeneaedddcocedrortecblyecdhfgkijnlmboajcdmklanobbcd")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "abbc", "babc")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "athisisaverylongstabcdrdingbutitshouldstillboeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgscabddrgintbusituhosldltiolbneedcoaeddndoecddercocreytldbcgefjhimklanodbc")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "athisisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd", "hatiisvsayernlotgsnrihatiisvsayernlotgscabddrfdeighljkomncabd")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "YcX", "XYc")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89FBCIGHLJKOMNRPQUSToVZcabd")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascdpkjaskhbd")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "4%ttcccbnjukfug", "t4%ctcncbkjugfu")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "121231345", "112123534")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabd")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabc1212314563456", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomncab1121236455346")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "121231abbacbcdcd4563456", "112123babbacccd5d446356")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o2345678athisisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd9ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867hatiisvsayernlotgsnrihatiisvsayernlotgscabddrfdeighljkomncabAd9DBCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "4%^&*876tyrlrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76lyrlrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "abbacabLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd", "babaaccbLfdeighljkomnrpqustxvwcabfdeighljkomn0yz312645978CABFDEIGHLJKOMNRPQUSTbVZccdd")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456", "213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST4VZ56")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "abcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcd", "cabfdecabhdgkijnlmcabfdeighljkjmhgghuictegafbwwqbeadccmmuieuufsknasjqpkjaskhbdbdacd")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbc")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "thisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitaehdbcgefjhibkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlcty")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "abcdefghijklmnopqrstuvwxyzs0123456789AkBCDEUVZ", "cabfdeighljkomnrpqustxvwsyz201534867k9ADBCVEUZ")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcor4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbneqdcoaeddndoecdderco^4%8&*t76fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukrugtecly")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfu")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "4%^&*876tylfrmlskyooifn13233456mwdddffrre3hfy^j^%*^&yttcccbnjukfug", "^4%8&*t76fyllrmyskioo1fn332534w6mdddrff3reyhf^^j^%*t&yctcncbkjugfu")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "adabcdefghijabcdefghijklmnopc1212314563456", "aaddbcgefjhicabfdeighljkomn1pc221431356645")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "abcbdefghbiaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhjklmnop", "cabebdhfgabihddhjgcgiguebtfqawmweeumfuinsukaisjqpkjaskhbdljkomnp")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "112346356", "211634635")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "adabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645B78B9AECDHFGPNOSQRVTUlZkomncabd")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMabcdefghijklmgnopqrstuvwxyzNOPQRSTUVZ", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKbMaecdhfgkijglmpnosqrvtuywxOzNRPQUSTVZ")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "4%ttcabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfug", "t4%atcdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcbccunjukfg")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "YcYX", "YYcX")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "9abLcd3efghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "b9adLcf3eighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTVZ")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmncoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkcmnboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "4%^&*876tyrlrmlskooifnmwdddffrrehfyj^%*^&yabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUUVZoabcdukfug", "^4%8&*t76lyrlrmoskfoiwnmdddrffhrejfy*^%y^&cabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSVUUaZodbcfukug")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPScRVTUZ")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbutitshouldstillbectlybcdefghijklmnoabcdskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrgintbusituhosldltielblctcybfdeighljkomncabkdssjpbkadh")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "abLcdefghijklmnopqrstuvwxyz01abckdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxya01kbcfdeighljk1mn423o56423756A89DBCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "abbcabcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "babbcaecdbfagcdjhimklbnaecdgfBjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "abcdeathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdfghijklmno", "cabadeithssieavlrygonastbbadcbgefihbljkomndpcnriugbttioshaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbchfgkijnlmo")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "YcXabbacbcdcd", "XYcbabbacccdd")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "Ycabcdefg23456oX", "aYcdbcgef423o56X")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "HbLl", "LHbl")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "123athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456", "312hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboa4cd56")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867h9ADBCGEFJHIMKLPNOSQRVTUaZodbc")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "4112346356%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yttcccbnjukfug", "141423563^6%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "123athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456", "312hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblygcdgefjhimklanodbcugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc645")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc", "^4%*&&r87y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccb")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "abcdefghijklmgnpopqrstuvwxyz", "cabfdeighljknmgpposqrvtuywxz")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "ddabccd", "addcbcd")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "abcdefghij", "cabfdeighj")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqneodndaedddcocedrortecly")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvkwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrskuvywx1z0423756A89ChBFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456", "213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSThatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabZdV645")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGzHIJKLMNOPQRSTbUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEHGzKIJNLMQOPTRSVbUlZkomncabd")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbc")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "abLcdefghijklmnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ", "Labecdhfgkijnlmsopsqrvtuywx1z0423756A89DBCQEFIGHLJKOMNcPQTRSZUV")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "athisiisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd", "hatiisaisrveoylsngitrtnashiaisrveoylsngbtarcdeddhfgkijnlmboacd")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "4%^&*&yttcccbnjukfug", "^4%&&*tytcccjbnfukug")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodcorrectlybcdefghijklmnoabcdVZ456", "213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSThatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdecodrortecblyecdhfgkijnlmboaVcd5Z46")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "abLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZ", "Labecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUZ")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "addhjghgicuegtfbawqwemumeuifsunaiiikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjaskdbeh")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortec1l5221331645cybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "acbcdhabcadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bachcdcabaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbcfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "adabcdefghijabcd123145663456", "aaddbcgefjhicab2d14316565346")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug", "^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjtkfshiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ123456o", "cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST1VZ423o56")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "addhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedh", "dadghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahed")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "4%^&*&ytttcccbnjukfug", "^4%&&*tytctcncbkjugfu")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug", "^4%8&*a76bdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboatcdfyllrmyskioomfndwdfdferryhf^^j^%*t&yctcncbkjugfu")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "adabcdefghijabcdefghijklmnopqrstuvwx", "aaddbcgefjhicabfdeighljkomnrpqustxvw")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpsikabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskipsbkadh")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "abcdefghijkabccdpqkrstuvxyz", "cabfdeighajkcbcqdpskrvtuzxy")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456o", "cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "habcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeuminaqkjjskkpsdabh")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "16", "16")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "thisisaverylongabbcdstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonbabscditrbngiuthtscabfdeighajkbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "Hbl", "lHb")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "12123145634", "11212364534")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "abcdefg234c56o", "cabfde3g254c6o")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "abcdefghijklmnaebcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcd12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o", "cabfdeighljkamncebfdecabhdgkijnlmcabfdeighljkjmhgghuictegafbwwqbeadccmmuieuufsknasjqpkjaskhbdbda1cdt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "47r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc", "r47y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccb")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoaabcd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomnbaacd")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "adthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "tadshiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytl")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlcty")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "12313456", "31241356")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "abbacbcdc", "babbacccd")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789Aoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctaybdbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867o9Acabkdjnlmboadcb")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "acbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bachcdcabfdeighljknmggonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "athisislaverylongstabcdmnoabcdjklmnoabcbd", "hatiisaslrveoylsngbtamcdanodbcljkomncabbd")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "habcdefgaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhhijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh", "bhaecdafghddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahedjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkadh")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "abbacbcdbcd", "babbacbcdcd")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "123athisisaverylongstrinathisisaverabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcdylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456", "312hatiisvsayernlotgsnrihatiisvsaaerdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUoZccabldygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybedghfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboa4cd56")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "4%^&&*876tylfrmlskyooifnmwdabLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZdodffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug", "^4%*&&687ltymfrklsoyonifdmwLabecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUoZdfdferryhf%j^&*^tytcccjbnfukithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrorteculyg")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "abbaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhacbcdc", "babdadghjihgecufgt112123534a6bwwquemumeainjikkqssjpakqdbechadbcc")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "AfhJawayHw", "hAfwJaHayw")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZ", "LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNORQcUSTVZ")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "thisisaverylongabbcdstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorhrectly", "ithssieavlrygonbabscditrbngiuthtscabfdeighajkbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedhorcreytl")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "abLcdefadabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcdghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecddfacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867AB9DBCGEFOHNRPQUSTkVZnlmboagcdjhimklpnosqrvtuywx1z0cabfdeighljk1mn423o56423756A89DBCGEFJHIMKLPNOSQRVTUZ")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "abcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyz", "cabfdeighljkomn%p4*^&t&ycttbccunjukfrgqustxvwyz")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "abcd6efg234c56o", "cabed62fgc34o56")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "habcdefghijklmgnopqrstuvwxyzbawqwemumeuh", "bhaecdhfgkijglmpnosqrvtuywxazbwwquemumeh")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMoabcd", "cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLboacd")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456o", "cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonif5mwdddrffhrejfy*^%y^&cttbccunjukfbgaccb534867B9AECDHFGKIJNLMQOPTRSZUV312645o")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456", "251%14&^&7*8y6trlfsmlokyfoiwnmoddfdferryhf%j^&*^3yt645")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "abcdefghijklmnabLcdefghijklmnopqrstuvwxyzabLcdefghijklmnopqrstuavwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd6o", "cabfdeighljkamncbLfdeighljkomnrpqustxvwayzcbLfdeighljkomnrpqustwavzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboa6cdo")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZkathisislaverylongstabcdmnoabcdjklmnoabcbdlmnoabcd", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVtkashiliseavlrygonastdbcomncabkdjnlmboadcbnlmboacd")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz3126458a7B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "abcdefghijklmn12athisisav112346356erylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o", "cabfdeighljk1mnt2ashiais1v1423563r6eoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456", "112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylgnlrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaVcd5Z45646")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "addhjghgicuegtfbawqwemumeuiabcdefghijklmno1212313456pfsunaikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieucabfdeighljkomn112123534f6pnsukaisjqpkjaskdbeh")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "4%ttcccbnjabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdukfug", "t4%ctcncbbjaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaucdukfg")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFadabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdGHIJKLMNOPQcRSTUVZ", "LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCaEFbdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboaGcdJHIMKLPNORQcUSTVZ")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV", "Labecdhfgkijnlmqopzrs10Ia23dbcgefjhimklpnosqrbtaecdhfgkijglmpnosqrvtuywx4zZ756A89DBCGEFJHIMKLPNOSQRVTU")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "athisisaverylongstabcdreingbutitshouldstillbeencodedanddecodeditsheouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabedrgintbusituhosldltielbceneodndaedddcoiedhtsueosldltielbceneodadedndoecddercocreytldbcgefjhimklanodbcljkomncabbd")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "adabcdefjghijabc", "aaddbcjefighbjac")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlctbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^g", "^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%^g")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodeadcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecadeodcerrlctcybfdeighljkomncabkdjnlmboadcb")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "abbaddhjghgicuegtf1212313456bawqwemujmeuinaikjqskjpskqabedhacbcdc", "babdadghjihgecufgt112123534a6bwwquemejmnuikaisjqpkjqskeabadhccbdc")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdljkomncabbd")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "abcdefghijklmnopqrstabcdefghijklmgnuvwxyzZ", "cabfdeighljkomnrpqastdbcgefjhimklugnxvwZyz")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "121231456ababcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456oDEFGHIJKLMNOPQRSTUVZodabcd", "112123645aabdbcgefjhimklbnadLcgefjhimklpnosqrvtuywx1z0%24&^&7*8tr6fyllrmyskioomfndw5fddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56FDEIGHLJKOMNRPQUSToVZbdacd")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "habcdefghijklmgnopqrstuvwxyzbsabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdabh")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "abcdefghthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyijklmnopqrstuvwxyzs012356789AkBCDEUVZ", "cabfdetghshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlctjyimklpnosqrvtuywx0zs312756A89CkBUDEVZ")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "athisiisaverylongstrinathisisaverylongstabcaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhdrddefghijklmnoabcd", "hatiisaisrveoylsngitrtnashiaisrveoylsngbtadcajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabddhdrdgefjhimklanodbc")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "4%^&*876tylrmlskyooifnmwdddffrrehfyjj^%*^&yttcccbnjukfug", "^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy%j^&*^tytcccjbnfukug")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "H", "H")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoHbLld", "aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomnLHbld")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "abcdefghijklmnopqrstabcdefgh4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbcijklmgnuvwxyzZ", "cabfdeighljkomnrpqastdbcgef%h4&^&7*8tr6fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukaugbbcjcimklugnxvwZyz")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "4%^&u*876t*ylfrmlskyooifnmwdadabcdefghijabcdefghijklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug", "^4%*&u687yt*rlfsmlokyfoiwnmddacabfdeighbjaecdhfgkijolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfg")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "abLcdefghijklmnopqrstuvwxyz0123456789ABCDAEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy201534867B9AACDGEFJHIMKLPNOSQRVTUZ")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad", "t4%atccbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKQMNQOPTRSZUVsqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcbccunjukfdga")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "5kyooifnmwddodffrrehfyj^%*^&yt3456", "y5kioomfndwdfodrfrfeh^yj^%*t&y5346")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtf4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugbawqhabcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdhwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoadwdhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedhabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgt^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfuwbaaqhdbcgefjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkawdhcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZoddwghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahedcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhadtcgefjhibkadccrpqustxvwoyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "4%^&*&ytttcccbnadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdjukfug", "^4%&&*tytctcncbaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortec1l5221331645cybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabudjukfg")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqnboacbadbcdbcodcerrlcty")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "4%ttcccbnug", "t4%ctcncbug")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOcd", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMdOc")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGwHIJKLMNOPQRSTUVZcoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEHGwKIJNLMQOPTRSZUVacodbc")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "abLcdefghijklmnopqrshabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhKLMNOPQRSTUVZ", "Labecdhfgkijnlmqophrscabfdeighljknmgqoptrswuvzxyabshddhjgcgiguebtfqawbwaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabLhKOMNRPQUSTVZ")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "adabcdefghijabcdefghijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdeighajkbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUlZkomncabkdlomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboacd")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "abcdefa3bcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd", "cabfdeba3gcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbc")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnoprqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeenicodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456", "112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnorrqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulistbllneeoicddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabZdV645645")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstjuvwxyz0123456789ABCthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectlyDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskdjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqjstwuvzxy201534867B9AhCtiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustxvwoyzdultsashiaisrveoylsngbtarcdndiugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqacoabbccbcdbcddrortecDlyGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqspdjaskhbdqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "4%ttcabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEiFGHIJKLMNOPQRSTUVZoabcdccbnjukfug", "t4%atcdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCFEiIGHLJKOMNRPQUSToVZcabcdcjbnfukug")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "abcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUHbLlVZ", "cabfdeighljkomnrpqustxvwsyz201534867B9AECDHFGKIJNLMQOPTRSbUHVLlZ")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "dLK", "KdL")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "4u%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "%4u*^&687ltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "abcdefghijklmnabLcdefghijklmnopqrstuvwxyzabLcdefghijklmnopqrstuavwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIxJKLMNOPQRSTUVZcoabcd6o", "cabfdeighljkamncbLfdeighljkomnrpqustxvwayzcbLfdeighljkomnrpqustwavzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHKxJNLMQOPTRSZUVacodbc6o")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "adabcdefghijabcdefgddabccdhijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdedgdcabhcdkijaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboalcdnkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVmklanodbc")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "adabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbc")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHI51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456JKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFG1I5421&%^8&*t76fyllrmyskioomfndwdfodrfrfeh^yj^%*t&y534K6JNLMQOPTRSZUV")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "abcdefghijkabcabcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyzcdpqkrstuvxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcdz", "cabfdeighajkabcdbcgefjhimklpno^4%&&*tytctcncbkjugfusqrvtuywxdzckpqtrsxuvbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbcz")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "addhjghgicuegtfbawqwemumeuifs4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugunaiiikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieu4fs&%^7*8d6acabfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOhQRhjgcgiguebtfqawmweeumfuinsujakkqssjpbkaSdhVTUlZkomncabydtrlfsmlokyfoiwnmdddrffhre^fy%j^&*^tytcccjbnfukuuginakiisjqpkjaskdbeh")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "abbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd", "babaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUVdbccd")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVaddhjghgicuegtfbawqwemumeuinaikjqskjpskabedhZ", "cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTdVajdhgghuictegafbwwquemumeainjikkqssjpbkahedZ")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "121231abbacbdcd4563456", "112123babbacddc6455346")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "athisislaveryabbaddhjghgicuegtf1212313456bawqwemujmeuinaikjqskjpskqabedhacbcdclongstabcdmnoabcdjklmnoabcbd", "hatiisaslrvebyadbajdhgghuicteg2f1312413b56qawmwemujieuinaqkjjskkpsbqahedbacccdnlotgscabndmboajcdmklanobbcd")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "abcdefghijklmgstuvwxyz", "cabfdeighljksmgvtuywxz")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "thisisaverythisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcor4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugrectlylongstringbutababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavtryshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebecqneodndaedddcoced4or&%^7*8y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfegrlctoylsngitrbngautbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "123456thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "312645ithssieavlrygonrstgintbusitbhadtcgefjhibkadccrpqustxvwoyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghiwjklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgjiwmklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "hjghgicuegtfbawqwemumeuif4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugadabdh", "ghjihgecufgtwbaeqwmmuieu%f4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugbdadh")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "abbacbcdhabcadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd", "babbachcdcabaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbcfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabchdd")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtf4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugbawqhabcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdhwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoadwdhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedhabcdemumeuifsunaikjqsabcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456odh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgt^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfuwbaaqhdbcgefjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkawdhcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZoddwghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahedcabmdeeumfuinsukaisjqcabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonif5mwdddrffhrejfy*^%y^&cttbccunjukfbgaccb534867B9AECDHFGKIJNLMQOPTRSZUV312645hod")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "4%^&u*876t*ylfrmlskyooifnmwdadabdcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug", "^4%*&u687yt*rlfsmlokyfoiwnmddadabecdhfgaijdbcgefjhimklpnosqrvtuywx1z0QOPTRSZUVmklanodbcncbkjugfu")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "adabzcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOcd", "aadcbzfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLcNOd")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcoradrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqnboacbadbcdbcodcdracreytl")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "abLcdefghijklmnoMpsqrstuvwxyzA0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ", "LabecdhfgkijnlmpoMrsqustxvwAyz201534867B9AECDGFQJHIMKLPNORQcUSTVZ")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "adabcdefghijabcdefgddabccdhijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789Zklmnoabcd", "aaddbcgefjhicabfdedgdcabhcdkijaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboalcdnkmqoptrswuvzxy201534867k9Znlmboacd")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "121231abba4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcbcdcd4563456", "112123bab%a4*^&687ltylrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgcccd5d446356")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad", "t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabadshddhjgcgiguebtfqawmweeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd756A89DBCGEFJHIMKLONQRPQUSTqVZtrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaccdncbkjugfuad")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnoprqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillhbeenicodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456", "112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnorrqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulisthllebecnieodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaVcd5Z45646")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "abbbacbcdcd", "babcbadbccd")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "abcdefghijklmnopqrstuvwxyzs012345678i9AkBCDEUVZ", "cabfdeighljkomnrpqustxvwsyz201534867Ai9CkBUDEVZ")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyzw0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvwwyz201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbc")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "thisisaverythisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqnc4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^gbbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavtryshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebecqn^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%b^gcbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "abLcdefghijklmnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZabbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0abcdefghijklmnoabcd123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd", "Labecdhfgkijnlmsopsqrvtuywx1z0423756A89DBCQEFIGHLJKOMNcPQTRSZUVbabaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoyb0aecdhfgkijnlmboa1cd423756A89DBCGEFJHIMKLPNOSQRVTUcZbddc")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "athiathisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbdsisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hattiashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcoiedhtsloutdslilebeoncddeneaedddcocedrortecblyecdhfgkijnlmboajcdmklanobbcidsvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitwshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiutstwuhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "adabc", "aadbc")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "HHH", "HHH")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "abcdefghijklmnopqrstuvAwxyzs012345678i9AkBCDEUVZ", "cabfdeighljkomnrpqustwvAzxy1s042375698iBAkECDZUV")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "pa", "pa")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabtcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDjEFGHIJKLMNOPQRSTUVZcoabcd", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVtabecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AjCDGEFJHIMKLPNOSQRVTUoZccabd")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "4abbacbcdcbcbdefghbijklmnopnmwdHbLlddffrrehfyj^%*^&yttcccbnjukfug", "b4acbadbcccbebdhfgjbimklpnownmbdHdLlfdferryhf%j^&*^tytcccjbnfukug")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "abbacbcdhabcadabcdefghijabrcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd", "babbachcdcabaaddbcgefjhirabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVlkpomncabeddhfgkijglmpnosqrvtuywxazbithssieavlrygonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaddhcd")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnor7qustxvw0yz312645978CABFDEIGHtJashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaKcdNLMQOPTRSZUVboacd")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "athisisaverylongstabcdringbutitshouldstillbexencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilxbecencabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijadlcbcddncdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeadabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcduifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad", "t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabadshddhjgcgiguebtfqawmweeumaaddbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaucdsifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbka5dh867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugd")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "hjghgicuegtfbawqwemumeuif4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGIHIJKLMNOPQRSTUVZoabcdccbnjukfugadabdh", "ghjihgecufgtwbaeqwmmuieu%f4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEHGIKIJNLMQOPTRSZUVboaccdncbkjugfuaadhbd")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "abcdefghijklmn123a456o", "cabfdeighljk1mna23645o")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "1215kyooifnmwddodffrrehfyj^%*^&yt34562313456", "112y5kioomfndwdfodrfrfeh^yj^%*t&y53436241356")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "abcdefghijklmniopqrstabcdefghijklmgnuvwxyzZ", "cabfdeighljkimnqoptrscabfdeighljknmgwuvzxyZ")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "abcdefabcdghijklmnab7cdefBghijklmnopqrstuvwxyz012m3456789ABCFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlm7abecdgfBjhimklpnosqrvtuywx1z032m645978CABHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "4%^&*876tylfrmlskyooifn13233456mwdddf4%ttcccbnuge3hfy^j^%*^&yttcccbnjukfug", "^4%8&*t76fyllrmyskioo1fn332534w6mddd%f4cttbccgnuhe3^fy%j^&*^tytcccjbnfukug")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "abcdefghijkllmnopqrstuvwxyzs012345678i9AkBCDEUVZ", "cabfdeighljknlmqoptrswuvzxy1s042375698iBAkECDZUV")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "addhjghgicuegtfbawqwemumeuifs4%^&*876adabcdefghijabcdefghijklkmnopqrabbbacbcdcdstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugunaiiikjqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieu4fs&%^7*8d6acabfdeighbjaecdhfgkijmlkpnoaqrbbbbacccdtdswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbcltymfrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfnguiaijikkqssjpbkahed")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "abcdefghijklmnopqrstuvwxyzs0123456789ABCoDEFGHIJKLMNOPQRSTUVZ", "cabfdeighljkomnrpqustxvwsyz201534867B9ADCoGEFJHIMKLPNOSQRVTUZ")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "412345", "241534")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabtcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDIjEFGHIJKLMNOPQRSTUVZcoabcd", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVtabecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AICDFjEIGHLJKOMNRPQUSTcVZboacd")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "athisisaverylongstabcdringbutitshouldstillbexencabcdefghijklmnabcdefghijklmnopqrstabcdefgh4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbcijklmgnuvwxyzZopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilxbecencabfdeighljkamndbcgefjhimklpnosqrbtaecdhfg^4%*&&r87y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccbkijglmvnuywxozZrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijadlcbcddncdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "adabcdefghijabcdefgh4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugijklmnopqrstuvwx", "aaddbcgefjhicabfde4gh&%^7*8d6acabfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOhQRhjgcgiguebtfqawmweeumfuinsujakkqssjpbkaSdhVTUlZkomncabydtrlfsmlokyfoiwnmdddrffhre^fy%j^&*^tytcccjbnfukiugljkomnrpqustxvw")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "4%^&*876tylabcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyzrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukftabcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456ohisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug", "^4%8&*t76ayldbcgefjhimklpno^4%&&*tytctcncbkjugfusqrvtuywxmzrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjuaftdbcgefjhimklbnadLcgefjhimklpnosqrvtuywx1z0%24&^&7*8tr6fyllrmyskioomfndw5fddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56shiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "admabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd", "madcabfdeighbjaecdhfgjwimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, "abcdefghthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyijklmnopqrstDEUVZ", "cabfdetghshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlctjyimklpnosqrEtDZUV")
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, "4%^&*876ehfyj^%*addhjghgicuegtabcdefghijkabcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUVZlmnopqrstuvwxyzifsunaikjqskjpskabdh^&yttcccbnjukfug", "^4%8&*e76yhf%j^d*ajdhgghuictegcabfdeighajkdbcgefjhimklpnosqrvtuywx0zs312645978CABFDEIGHLJKOMNRPQUSTlVZomnrpqustxvwiyzufsinaqkjjskkpsdab&h^tytcccjbnfukug")
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, "habcdefghijklmgnopqrstuvwx", "bhaecdhfgkijglmpnosqrvtuwx")
    puts "ok 1008 HEP_OK_TOKEN"
    check(1009, "adabcdefghijabcdefghijklmnopqrstuvwxyaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabedhz01OPQRSTUVZklmnoabc1212314563456", "aaddbcgefjhicabfdeighljkomnrpqustxvwdyajdhgghuictegafbwwquemumesifaunjikkqssjpbkahed1z0QOPTRSZUVmklano1bc221431356645")
    puts "ok 1009 HEP_OK_TOKEN"
    check(1010, "XuDTtLIY", "DXuLTtIY")
    puts "ok 1010 HEP_OK_TOKEN"
    check(1011, "abcdefghijklmn12athisisaathisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdv112346356erylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o", "cabfdeighljk1mnt2ashiaishatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboavcd211634635yernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncab6bdo")
    puts "ok 1011 HEP_OK_TOKEN"
    check(1012, "hjghgicuegtfbawqwemumeuifsunadhabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvkwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd", "ghjihgecufgtwbaeqwmmuieuufsdnabhaecdhfgkijnlmqoptrswuvaxydbcaefdbcighljkamndbcgefjhimklpnosqrvtuxkw0yz312645978BAhECDHFGKIJNLMQOPTRSZUVboacd")
    puts "ok 1012 HEP_OK_TOKEN"
    check(1013, "athisisaverylongstabcdringbuteanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngeutdancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb")
    puts "ok 1013 HEP_OK_TOKEN"
    check(1014, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstjuvwxyz0123456789ABCthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwadabcdefghijabcdefgh4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugijklmnopqrstuvwxxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectlyDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskdjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqjstwuvzxy201534867B9AhCtiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustavwbdaecdhfgaijdbcgef%h4*^&687aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbcltymfrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfjgimklpnosqrvtuxwxoyzdultsashiaisrveoylsngbtarcdndiugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqacoabbccbcdbcddrortecDlyGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqspdjaskhbdqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 1014 HEP_OK_TOKEN"
    check(1015, "15abLcdefadabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcdghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ3233456", "a15cbLfdeaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645B78B9AECDHFGPNOSQRVTUlZkomncabhdgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUV3325346")
    puts "ok 1015 HEP_OK_TOKEN"
    check(1016, "thisisaverylongstringabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcdedanddecodedcorrectly", "ithssieavlrygonrstgincabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdaecdndaedddcocedrortecly")
    puts "ok 1016 HEP_OK_TOKEN"
    check(1017, "Ycabcdefg23456o", "aYcdbcgef423o56")
    puts "ok 1017 HEP_OK_TOKEN"
    check(1018, "12124%^&u*876t*adabdcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug34563456", "112%24u^&7*8*6taadcbdfdeighbjaecdhfgkijnlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfuk3ug6455346")
    puts "ok 1018 HEP_OK_TOKEN"
    check(1019, "abbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMCNOPQRSTUVZbcdcd", "babaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJCLMPNOSQRVTUcZbddc")
    puts "ok 1019 HEP_OK_TOKEN"
    check(1020, "addhjghgicuegtfbawqwemumeuif12123145634sunaikjqskjpskabdh", "dadghjihgecufgtwbaeqwmmuieu2f1312514463nsukaisjqpkjaskhbd")
    puts "ok 1020 HEP_OK_TOKEN"
    check(1021, "addhjghgicuegtfbawqwemumeuin4%^&*876tylrmlskyooifnmwdddffrrehfyjj^%*^&yttcccbnjukfugqskjpskabedh", "dadghjihgecufgtwbaeqwmmuieu%n4*^&687ltylrmyskioomfndwdfdferryhf^jj^%*t&yctcncbkjugfukqssjpbkahed")
    puts "ok 1021 HEP_OK_TOKEN"
    check(1022, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoaVbcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZocVbmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd")
    puts "ok 1022 HEP_OK_TOKEN"
    check(1023, "Mvee", "eMve")
    puts "ok 1023 HEP_OK_TOKEN"
    check(1024, "abcdefghijklmnopqrstuvwxyz0123456789AB4%ttcccbnjabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdukfugCDEFGHIJKLMNOPQRSTUVaddhjghgicuegtfbawqwemumeuinaikjqskjpskabedhZ", "cabfdeighljkomnrpqustxvw0yz3126459784ABt%tcccjbncabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabkdugfuECDHFGKIJNLMQOPTRSaUVhddhjgcgiguebtfqawmweeumnuikaisjqpkjaskdbehZ")
    puts "ok 1024 HEP_OK_TOKEN"
    check(1025, "adabcdefghijabcdefghijklkmnopqrstuvwxyz012345678adabcdefghijabcdefghijklmnopqrstuvwxVZkathisislaverylongstabcdmnoabcdjklmnoabcbdlmnoabcd", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867aaddbcgefjhicabfdeighljkomnrpqustxvwkVZhatiisaslrveoylsngbtamcdanodbcljkomncablbdomncabd")
    puts "ok 1025 HEP_OK_TOKEN"
    check(1026, "adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZkathisislaverytlongstabcdmnoabcdjklmnoabcbdlmn", "aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVtkashiliseavtrynlotgscabndmboajcdmklanobbcmdln")
    puts "ok 1026 HEP_OK_TOKEN"
    check(1027, "abcdefabcdghijklmna6789ABCFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlm7a6A89FBCIGHLJKOMNRPQUSToVZcabd")
    puts "ok 1027 HEP_OK_TOKEN"
    check(1028, "athisisaverylongstrinabbacbcdbcdathisisaverylongstabcdrddefghijklmnoabcd", "hatiisvsayernlotgsnribabbacbcdacdithssieavlrygonastdbcdrdgefjhimklanodbc")
    puts "ok 1028 HEP_OK_TOKEN"
    check(1029, "9abLcd3efghijklmnopqrstuvwxyz0123456789ABMCDEFGHIJKLMNOPQRSTUVZ", "b9adLcf3eighljkomnrpqustxvw0yz312645978MABECDHFGKIJNLMQOPTRSZUV")
    puts "ok 1029 HEP_OK_TOKEN"
    check(1030, "4%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug", "^4%*&u687yt*rlfsmlokycabfde3g2645kojolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfg")
    puts "ok 1030 HEP_OK_TOKEN"
    check(1031, "adbbacbcdc", "badcbadbcc")
    puts "ok 1031 HEP_OK_TOKEN"
    check(1032, "4%^&&*876tylfrmlskyooifnmwdabLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZdodffrrehfyj^%*^&yttcccjbnjukfthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug", "^4%*&&687ltymfrklsoyonifdmwLabecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUoZdfdferryhf%j^&*^tytcccnjbkjuhftiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug")
    puts "ok 1032 HEP_OK_TOKEN"
    check(1033, "thisisaverylongstringbutitshabtcdefpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhadtcpefsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlctbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc")
    puts "ok 1033 HEP_OK_TOKEN"
    check(1034, "HbLadabcdefghijabcdefghijklmnopqrstuvwxl", "LHbaaddbcgefjhicabfdeighljkomnrpqustxvwl")
    puts "ok 1034 HEP_OK_TOKEN"
    check(1035, "habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbuabcdefghijklmn123a456otitsho13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456uldstillbectlybcdefghijklmnoabcdskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrginabudbcgefjhimkl2n143ao56ttiosh213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST4VZu56sldltielblctcybfdeighljkomncabkdssjpbkadh")
    puts "ok 1035 HEP_OK_TOKEN"
    check(1036, "habcdefghijklmgnopqrstuvwuxyzbawqwemumeuh", "bhaecdhfgkijglmpnosqrvtuxwubyzqawmweeumuh")
    puts "ok 1036 HEP_OK_TOKEN"
    check(1037, "1212314563", "1121236453")
    puts "ok 1037 HEP_OK_TOKEN"
    check(1038, "adabcdefj51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456ghijabc", "aaddbcjef251%14&^&7*8y6trlfsmlokyfoiwnmoddfdferryhf%j^&*^3yt645ighbjac")
    puts "ok 1038 HEP_OK_TOKEN"
    check(1039, "athisisaverylongstababcbdefghbijkldcorrectlybcdefghijklmnoabcd", "hatiisvsayernlotgsaabbbcfdebghkijcldrortecblyecdhfgkijnlmboacd")
    puts "ok 1039 HEP_OK_TOKEN"
    check(1040, "a4u%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugbcdefghijklmgnopqrstuvwxyz", "ua4&%^7*8y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfcgbfdeighljknmgqoptrswuvzxy")
    puts "ok 1040 HEP_OK_TOKEN"
    check(1041, "ANHbWTTWvF", "HANTbWvTWF")
    puts "ok 1041 HEP_OK_TOKEN"
    check(1042, "4%^&&*876tylfrmlskyooifnmwddodffrrelhfyj^%*^&yttcccbnjukfug", "^4%*&&687ltymfrklsoyonifdmwddorfflreyhf%j^&*^tytcccjbnfukug")
    puts "ok 1042 HEP_OK_TOKEN"
    check(1043, "4%^&&*8y76tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%*&&78yy6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 1043 HEP_OK_TOKEN"
    check(1044, "athisiisaverylongstrinathisisaverylongstabcaddhjghgibcuegtf1212313456bawqwemumeuinaikjqskjpskqabedhdrddefghijklmnoabcd", "hatiisaisrveoylsngitrtnashiaisrveoylsngbtadcajdhgghcibgue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahedddrfdeighljkomncabd")
    puts "ok 1044 HEP_OK_TOKEN"
    check(1045, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencod1212314563edanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdABCDEFGHIJKLMNOPQRSTUVZodabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbcen1od221431356aeddndoecddercocreytlcabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaAcdDBCGEFJHIMKLPNOSQRVTUdZocabd")
    puts "ok 1045 HEP_OK_TOKEN"
    check(1046, "athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefgabcdefghijklmnopqrstabcdefghijklmgnuvwxyzZhijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdafgdbcgefjhimklpnosqrbtaecdhfgkijglmvnuywxhzZkijnlmboatcdljkomncabbd")
    puts "ok 1046 HEP_OK_TOKEN"
    check(1047, "4%^&&*876t8ylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "^4%*&&687yt8rlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 1047 HEP_OK_TOKEN"
    check(1048, "12512314563", "51231251463")
    puts "ok 1048 HEP_OK_TOKEN"
    check(1049, "habcdefgaddhjghgicuegtf1212313456bawqwemumeu12123145634inaikjqskjpskqabedhhijklmgnopqrstuvwpxyzbsawqwemumenaikjqskjpskabdh", "bhaecdafghddhjgcgigue1tf221331645wbaeqwmmu1eu221431356n4ikaisjqpkjqskeabhdhkijglmpnosqrvtuxwpbyzwsaeqwmmuaenjikkqssjpbkadh")
    puts "ok 1049 HEP_OK_TOKEN"
  end

  def test_0021
    check(1050, "abLcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUV", "LabecdhfgkijnlmqoptrsAuvDBCGEFJHIMKLPNOSQRVTU")
    puts "ok 1050 HEP_OK_TOKEN"
    check(1051, "abbacbcdhabcadabcdefghijabrcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd1212314563", "babbachcdcabaaddbcgefjhirabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVlkpomncabeddhfgkijglmpnosqrvtuywxazbithssieavlrygonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaddh1cd221431356")
    puts "ok 1051 HEP_OK_TOKEN"
    check(1052, "YGsOGZacb", "sYGZOGbac")
    puts "ok 1052 HEP_OK_TOKEN"
    check(1053, "thisisaverylongstringbutitshabcdefghijkabccdpqitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdtqioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqdcoaeddndoecddercocreytl")
    puts "ok 1053 HEP_OK_TOKEN"
    check(1054, "thisisaverylongstringbutitsehabcjkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly", "ithssieavlrygonrstgintbusitaehjbcbkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlcty")
    puts "ok 1054 HEP_OK_TOKEN"
    check(1055, "4%^&*876tyrlrmlskooitcccbnjukfug", "^4%8&*t76lyrlrmosktoicccjbnfukug")
    puts "ok 1055 HEP_OK_TOKEN"
    check(1056, "addhjghgicuegtf1212313456bawq1wemumeuinaikjqsk4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcororectlyugjpskqabedh", "dadghjihgecufgt112123534a6b1wqmweeumnuikaisjq%k4*^&687ltylrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukithssieavlrygonrstgintbusitaehdbcgefjhibkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcrroteculypgjqskeabdh")
    puts "ok 1056 HEP_OK_TOKEN"
    check(1057, "123athisisaverylongstrinathisisaverabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcdylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghiijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456", "312hatiisvsayernlotgsnrihatiisvsaaerdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUoZccabldygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybedghfgjiimklanodbcugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc645")
    puts "ok 1057 HEP_OK_TOKEN"
    check(1058, "4u%^&*876tylfrmlsky^ooifnmwdddffrrehfyj^%*^&yttcccbnjukfug", "%4u*^&687ltymfrklsoy^foiwnmdddrffhrejfy*^%y^&cttbccunjukfg")
    puts "ok 1058 HEP_OK_TOKEN"
    check(1059, "14%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug211234563456", "%14u^&7*8*6tfyllrmyskboaecd2fg534j6omklqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfuk2ug21153446356")
    puts "ok 1059 HEP_OK_TOKEN"
    check(1060, "habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskHbLadabcdefghijabcdefghijklmnopqrstuvwxldh", "bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjHskabLbdaecdhfgaijdbcgefjhimklpnosqrvtulwxdh")
    puts "ok 1060 HEP_OK_TOKEN"
    check(1061, "thisisaverylongstringbutitshabtcdefpqrxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd", "ithssieavlrygonrstgintbusitbhadtcpefxqroyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 1061 HEP_OK_TOKEN"
    check(1062, "abLcdefghijklmnopqr4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugadstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ", "Labecdhfgkijnlmqop%r4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugtdswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUV")
    puts "ok 1062 HEP_OK_TOKEN"
    check(1063, "abcdehabcdefghijklmgnopqrstuvwxyzbawqwemumeuhhijklmn123456o", "cabhdecabfdeighljknmgqoptrswuvzxywbaeqwmmuheujhimkl2n15346o")
    puts "ok 1063 HEP_OK_TOKEN"
    check(1064, "athisiisaveryladabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdongstrinathisisaverylongstabcdrddefghijklmnoabcd", "hatiisaisrveaylbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlct251312413y56dbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcgonrstainithssieavlrygonastdbcdrdgefjhimklanodbc")
    puts "ok 1064 HEP_OK_TOKEN"
    check(1065, "abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFadabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnotabcdGHIJKLMNOPQcRSTUVZ", "LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCaEFbdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmaotdbcIGHLJKOMNcPQTRSZUV")
    puts "ok 1065 HEP_OK_TOKEN"
    check(1066, "abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHI51214%^&&123456thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456JKLMNOPQRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFG1I5421&%^2&1534h6tiisvsayernlotgsnriugbttiashcbtfdeighajkcbcqdptrswuvzxyloutdsyilelbneqdcoaeddndoecddercocreytlcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534867B9AECDHFGKIJNLMQOPTRSZUVboa*cd687ltymfrklsoyonifdmwddorffhrejfy*^%y^&4t3J56MKLPNOSQRVTUZ")
    puts "ok 1066 HEP_OK_TOKEN"
    check(1067, "4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfthisisaverylongstringbutitshabtcdefpqrxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcdrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug", "^4%8&*a76bdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboatcdfylithssieavlrygonrstgintbusitbhadtcpefxqroyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabmdrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfg")
    puts "ok 1067 HEP_OK_TOKEN"
    check(1068, "abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklmno", "cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghuictegafbwwqcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaedhhfgYijXcYmklno")
    puts "ok 1068 HEP_OK_TOKEN"
    check(1069, "habcdefghijklmgnopqrstuvwxyzbsawqwemumeath4abbacbcdcbcbdefghbijklmnopnmwdHbLlddffrrehfyj^%*^&yttcccbnjukfugisisaverylongstabcdrdingbutitshouldstillbectlybcdefghijklmnoabcdskjpskabdh", "bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatb4acbadbcccbebdhfgjbimklpnownmbdHdLlfdferryhf%j^&*^tytcccjbnfukiugssieavlrygonastdbcirdbngiuthtsloutdslilcbeytldbcgefjhimklanodbcjskkpsdabh")
    puts "ok 1069 HEP_OK_TOKEN"
    check(1070, "abLcdefghiaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhjkl", "Labecdhfgdiajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabjdhkl")
    puts "ok 1070 HEP_OK_TOKEN"
    check(1071, "addhjqghgicuegtfbawqwemumeuifsunaiakjqskjpskabedh", "dadqhjgghuictegafbwwquemumesifaunkiasjqpkjaskdbeh")
    puts "ok 1071 HEP_OK_TOKEN"
    check(1072, "abcdefghijklmgnpopqrstuvwx4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugyz", "cabfdeighljknmgpposqrvtu4wx&%^7*8y6tmlrklsioobfadcbgefihbljkomnmpndwdfdferryhf%j^&*^tytcccjbnfukyugz")
    puts "ok 1072 HEP_OK_TOKEN"
    check(1073, "abcdefghi4%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfugj", "cabfdeigh^4%*&u687yt*rlfsmlokycabfde3g2645kojolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfgj")
    puts "ok 1073 HEP_OK_TOKEN"
    check(1074, "abLcdefghijklmvnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ", "Labecdhfgkijvlmpnorsqustxvw0yz312645978CABFDEHQGKIJNLMQOPScRVTUZ")
    puts "ok 1074 HEP_OK_TOKEN"
    check(1075, "abLcdefghijklmnopqrstuvwxyz012b3456789ABCDEFGHIJKLMNOP3QRSTUVZ", "Labecdhfgkijnlmqoptrswuvzxy2014b3756A89DBCGEFJHIMKLPNOR3QUSTVZ")
    puts "ok 1075 HEP_OK_TOKEN"
    check(1076, "abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklgmno", "cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghuictegafbwwqcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaedhhfgYijXcYgklomn")
    puts "ok 1076 HEP_OK_TOKEN"
    check(1077, "athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrecabLcdefghijklmnopqrstuvwxyz012b3456789ABVZtlybcdefghijklmnoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreLabecdhfgkijnlmqoptrswuvzxy2014b3756A89ZBVytldbcgefjhimklanodbcljkomncabbd")
    puts "ok 1077 HEP_OK_TOKEN"
    check(1078, "sO", "sO")
    puts "ok 1078 HEP_OK_TOKEN"
    check(1079, "habcdefghijdklmgnopqrstu", "bhaecdhfgdijmklognrpqust")
    puts "ok 1079 HEP_OK_TOKEN"
    check(1080, "4%^lmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug", "^4%nlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfukug")
    puts "ok 1080 HEP_OK_TOKEN"
    check(1081, "athisisaverylongstabcdringbutitshoulpdstillbeencodedanddecodedcorrectlybabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789Aoabcdjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtslouspdltielbceneodndaedddcocedrortecblycabfdeighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89boajcdmklanobbcd")
    puts "ok 1081 HEP_OK_TOKEN"
    check(1082, "athisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlabcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcdoabcd", "hatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblaecdbfagcdjhimklbnaecdhfgkijhlmhjgcgiguebtfqawawecbcudmumesifaunqkjjskkpsdabahddbcboacd")
    puts "ok 1082 HEP_OK_TOKEN"
    check(1083, "abcgdefghijklimnop", "cabegdhfgkijmlipno")
    puts "ok 1083 HEP_OK_TOKEN"
    check(1084, "abLcdefghijklmnoTUVZ", "LabecdhfgkijnlmUoTVZ")
    puts "ok 1084 HEP_OK_TOKEN"
    check(1085, "habathisislaverylongstabcdmnoabcdjklmnoabcbdcdefghijklmgnopqnrstuvwxyzabcdefghijklmnojghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpsikabdh", "bhahatiisaslrveoylsngbtamcdanodbcljkomncabcbdfdeighljknmgqopsnrvtuywxbzaecdhfgkijnlmgojihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskipsbkadh")
    puts "ok 1085 HEP_OK_TOKEN"
    check(1086, "1231456", "3125146")
    puts "ok 1086 HEP_OK_TOKEN"
    check(1087, "123athisisaverylongstrinathisisa13233456verylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456", "312hatiisvsayernlotgsnrihatiis1sa332534e6vlrygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabbdgiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncab5d46")
    puts "ok 1087 HEP_OK_TOKEN"
    check(1088, "1HbLadabcdefghijabcdefghijklmnopqrstuvwxl2512314563", "b1HdLacabfdeighbjaecdhfgkijnlmqoptrswuv2xl251431356")
    puts "ok 1088 HEP_OK_TOKEN"
    check(1089, "abLcdefabLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ", "LabecdbfadLcgefHhiljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNcPQTRSZUV0yz312645978CABFDEHQGKIJNLMQOPScRVTUZ")
    puts "ok 1089 HEP_OK_TOKEN"
    check(1090, "thisisaverylongstringbutitshouldadmabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdddecodedcorrectly", "ithssieavlrygonrstgintbusituhoaldadmdbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcedddcocedrortecly")
    puts "ok 1090 HEP_OK_TOKEN"
    check(1091, "athisisaverylongstabcdringbabbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMCNOPQRSTUVZbcdcdodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngbabaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJCLMPNOSQRVTUcZbddceodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb")
    puts "ok 1091 HEP_OK_TOKEN"
    check(1092, "abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicyuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklmno", "cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghyicguebtfqawbwaecdtfadbcighljkamndbcgefjhimklpnosqrvtuywx1z0423a56978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbdgefjhiYYclXkomn")
    puts "ok 1092 HEP_OK_TOKEN"
    check(1093, "4%4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^g^&*&ytttcccbnjukfug", "44%&%^8&*t76fyllrmyskioomfndwdfodrfrfeh^yj^%*&g^y*&tttcccjbnfukug")
    puts "ok 1093 HEP_OK_TOKEN"
    check(1094, "athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefgabcdefghijklmnopqrstabcdefghijkllmgnuvwxyzZhijklmnoabcdtjklmnoabcbd", "hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdafgdbcgefjhimklpnosqrbtaecdhfgkijmllugnxvwZyzjhimklanodbcktjnlmboadcb")
    puts "ok 1094 HEP_OK_TOKEN"
    check(1095, "abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m34567habcdefgaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhhijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh89ABCDEFGHIJKLMNOPQRSTUVZoabcd", "cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534h67cabfdedgajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabhdhkijglmpnosqrvtuywxszbqawmweeuminaqkjjskkpsdab9h8CABFDEIGHLJKOMNRPQUSToVZcabd")
    puts "ok 1095 HEP_OK_TOKEN"
    check(1096, "adabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedaqnddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd", "aaddbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddqncdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd")
    puts "ok 1096 HEP_OK_TOKEN"
    check(1097, "4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad", "t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrangjikkqssjpbkaadhwwquemumesifaunjikkqssjpbka5dh867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugd")
    puts "ok 1097 HEP_OK_TOKEN"
    check(1098, "addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabhabcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbuabcdefghijklmn123a456otitsho13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456uldstillbectlybcdefghijklmnoabcdskjpskabdhdh", "dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpshabcabfdeighljknmgqoptrswuvzxyabswwquemameithssieavlrygonastdbcirdbngbuaecdhfgkijnlm3125a4t6osit1ho332b3adLcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTU5Z4l6utdslilcbeytldbcgefjhimklanodbcjskkpsdabhhd")
    puts "ok 1098 HEP_OK_TOKEN"
  end
end
