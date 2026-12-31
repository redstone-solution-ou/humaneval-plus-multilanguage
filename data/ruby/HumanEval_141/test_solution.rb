require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, file_name, expected)
      got = file_name_check(file_name)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "example.txt", "Yes")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "1example.dll", "No")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "s1sdf3.asd", "No")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "K.dll", "Yes")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "MY16FILE3.exe", "Yes")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "His12FILE94.exe", "No")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "_Y.txt", "No")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "?aREYA.exe", "No")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "/this_is_valid.dll", "No")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "this_is_valid.wow", "No")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "this_is_valid.txt", "Yes")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "this_is_valid.txtexe", "No")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "\#this2_i4s_5valid.ten", "No")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "@this1_is6_valid.exe", "No")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "this_is_12valid.6exe4.txt", "No")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "all.exe.txt", "No")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "I563_No.exe", "Yes")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "Is3youfault.txt", "Yes")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "no_one\#knows.dll", "Yes")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "1I563_Yes3.exe", "No")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "I563_Yes3.txtt", "No")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "final..txt", "No")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "final132", "No")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "_f4indsartal132.", "No")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ".txt", "No")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "s.", "No")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "example.py", "No")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "my.docx", "No")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "hello world.exe", "Yes")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "alice.123.txt", "No")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "abc123def.exe", "Yes")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "1script.bat", "No")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "validfile.txt", "Yes")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ".exe", "No")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "123.txt", "No")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "file.doc", "No")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ".ex", "No")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "heello world.exe", "Yes")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "ffile.docile.doc", "No")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ".exalice.12123.txt3.xtxte", "No")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ".exalice.123.txt", "No")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ".exmy.docx", "No")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "fle.doc", "No")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "1script.batt", "No")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ".exalic1script.bate.123.txt", "No")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ".exalice.123..exalice.123.tx.t", "No")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "my.dcx", "No")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ".exmy.docx.exe", "No")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "..ex", "No")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "abc123defexe", "No")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "hello world.exe.exmy.docx.exe", "No")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "alice.123.taxt.i.ex", "No")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "abcheello world.exe123defexe", "No")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "heell.exalice.12123.txt3.xtxteo world.exe", "No")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ".exalice.12123.ex.txt3.xtxt.e", "No")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "filc", "No")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ".eex", "No")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "alice.123.i.ex", "No")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ".e.ex", "No")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ".exal.123.txt", "No")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "123.ttxt", "No")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ".efile.doc.ex", "No")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "1script.ba.exet", "No")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "alice.123.i.1script.batex", "No")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ".exali123.ttxtc1script.bate.123.txt", "No")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "alice.123.i.exalice.123.txt", "No")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "hello world1script.bat.exe.exmy.docx.exe", "No")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "alice.exali123.ttxtc1script.bate.123.txt.123.i.ex", "No")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ".efile.dex", "No")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "alice.l12l3.i.exalice.123.txt", "No")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ".efil.exal.123.txte.dex", "No")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "validftile.txt", "Yes")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "1script.ba.eexert", "No")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "hello world1script.bat.exe.exmy.docx.exealice.12i.ex", "No")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ".exmy.docx.efil.exal.123.txte.dex.exe", "No")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "hehello world.exe.exmy.docx.exello world.exe", "No")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "1script.ba.xet", "No")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ".exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dext", "No")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ".exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.defile.docxt", "No")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "FX", "No")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ".heello world.exeexalice.123..exalice.123.tx.t", "No")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "alice.123.i.exalice..123.txt", "No")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "file.dolc", "No")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "hehello world.exe.exmy.docx.exelwlo world.exe", "No")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ".exalict1script.bate.123.txt", "No")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "....ex", "No")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "validfilve.txtFX", "No")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ".exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dex.exm1y.docxt", "No")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "....e.eexx", "No")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "mhello world.exe.exmy.docx.exey.dcx", "No")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "valfile.txit", "No")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "alicealice.exali123.ttxtc1script.bate.123.txt.123.i.ex.l12l3.i.exalice.123.txt", "No")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ".eex1script.ba.exet", "No")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "alice.l12validfile.txtl3.i.exalice.123.txt", "No")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "1.txt", "No")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "...ex", "No")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ".eeex", "No")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ".exmy.docx.FXexe", "No")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ".exali123.ttxtc1sc..exript.bate.123.tx.efil.exal.123.txte.dext", "No")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "hello worl.d.exe", "No")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "....e.eeheell.exalice.12123.txt3.xtxteo world.exe", "No")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "abcheelrld.exe123defexe", "No")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "alice.l12validfile.txtlalice.exali123.ttxtc1script.bate.123.txt.123.i.ex3.i.exalice.123.txt", "No")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ".exali123.ttxtc1scriptt.bate.123.txt", "No")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ".heello world.exheell.exalice.12123.txt3.xtxteo world.exeeexalice.123..exalice.123.tx.t", "No")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ".exalice.12121232d.efexexte", "No")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ".exalice.l12validfile.txtl3.i.exalice.123.txtal.123.txt", "No")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ".exalice.l12validfile.txtl3.i.my.docx", "No")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ".exhello worl.d.exealic1script.batFXe.12.txt", "No")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ".exmya.docx.efil.emy.docxxal.123.txte.dex.exe", "No")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ".exali123c.ttxtc1script.bate.123.txt", "No")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ".exali123alice.exali123.ttxtc1script.bate.123.txt.123.i.exc.ttxabc123defexetc1script.bate.123.txt", "No")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "alice.l12validflile.txtl3.i.exalice.123.ttxt", "No")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "1script.batt.exalic1script.bate.123.t", "No")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ".e.exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dextfile.doc.ex", "No")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ".exalice.12123.txxtxte", "No")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "1script.bai.exet", "No")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ".exa.exalice.12123.txt3.xtxteli123.ttxtc1scriptt.bate.123.txt", "No")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "ffile.d.efile.doc.exocile.doc", "No")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "validfilalice.l12validflile.txtl3.i.exalice.123.ttxte.txt", "No")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, ".efil.exal.validftile.txt123.txte.dex", "No")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ".eee", "No")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ".exalice.123.txt.exalice.123..exalice.123.tx.t", "No")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ".exal.123my.docx.txt", "No")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ".efile.dxoc.ex", "No")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ".exmy.docx.FX1script.ba.exetexe", "No")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "therearemorethan3digits1234567890inthisname.exe", "No")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "example.", "No")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ".example", "No")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "alreadyexists.txz", "No")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "\u{e9}xample.exe", "No")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ".tx.to.", "No")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "example", "No")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "123.exe", "No")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "I_have_no_digits_or_dots", "No")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "abcd.txtt", "No")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "Qflg", "No")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "abctxtt", "No")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "examQflgple", "No")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "abcd.x.txtt", "No")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ".exam123.exeple", "No")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "I_have_n_dots", "No")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "abcd.x.txtt.tx.to.", "No")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "abctxatt", "No")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "e.example", "No")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "I_have_no_digits_or_dotsalreadyexists.txz", "No")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "alreadyexists.example.txz", "No")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "e", "No")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "1.exam123.exeple23.exe", "No")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "abcd.x.txtt.tx.to.I_have_no_digits_or_dots", "No")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "I_have_no_de.exampleigits_or_do_ts", "No")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "Qalreadyexists.txzflg", "No")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "abctxI_have_no_de.exampleigits_or_do_tsatt", "No")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "I_have_no_de.exampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts", "No")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts", "No")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "alralreadyexists.txzeadyexists.example.txz", "No")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "e.exampleabctxtt", "No")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txz", "No")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "abctxI_have_no_de.exampleigits_or_do_I_have_no_de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsatt", "No")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "l\u{e9}xample.exe", "Yes")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "T", "No")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "ab1.exam123.exeple23.exetxtt", "No")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "abcd.ctxxtt", "No")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "alreadI_have_n_dotsyexists.example.txz", "No")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "I_have_no_de.exaampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts", "No")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "abct", "No")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "abctx\u{e9}xample.exett", "No")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "therearemorethan3digits1.tx.to.234567890inthisname.exe", "No")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "I_have_n_dos", "No")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "examlplI_have_n_dose.", "No")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "lQflg", "No")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "123.I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexe", "No")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts", "No")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "therearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe", "No")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "I_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "\u{e9}xample.exae", "No")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "Q", "No")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "ee.example", "No")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ".exam123.exeplee", "No")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "aabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbct", "No")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "I_have_\u{e9}xample.exaeno_digits_or_dotsalreadyexists.txz", "No")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "examlplexample._have_n_dose.", "No")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, ".3.exeeplee", "No")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ".3.exeeplabcd.ctxxtt", "No")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "1.exaem123.exeple23.exe", "No")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "1.exexamQflgpleam123.exeple23.exe", "No")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "CFP", "No")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "e.examplctxtt", "No")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txz", "No")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teslg", "No")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattempleigits_or_do_teslg", "No")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "therearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exe", "No")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "example.T", "No")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "I_have_\u{e9}xample.exaeno_digits_or_dotsalreadyexists.txzQ", "No")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "p.3.exeeplee", "No")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exett", "No")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "I_have_no_digits_or_dotsaltreadyexists.txz", "No")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxtt", "No")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "\u{e9}xtherearemorethan3digits12345123.exe67890inthiisname.exeample.exae", "No")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "abt", "No")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "I_have_no_de.Qalreadyexists.txzf1.exam123.exmpleigits_or_do_ts", "No")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "exam123.exeple", "No")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "1.exe.examplctxttaem123.exeple23.exe", "No")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ".exam123.exepleeexample", "No")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "ee", "No")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "therearemoreI_have_n_dotsthan3digits1234567890inthisname.exe", "No")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "aabcd.xI_have_no_digits_or_dotsbct", "No")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "p.3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "\u{e9}xampl1.exaem123.exeple23.exee.exae", "No")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "oI_have_no_digits_or_dots", "No")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.", "No")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "I_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQ", "No")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "alreadI_have_ists.example.txz", "No")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz", "No")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "alreadI_have_ists.example.txzee", "No")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "CF", "No")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "ealreadI_hlave_ists.example.txz", "No")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "alralreadyexists.txzeadyexiI_have_n_dotssts.example.txz", "No")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "1.exexamQflgpleam123.exeple23.exeabctxatt", "No")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "therearemorethan3digits1.tx.to.23456i7890inthisname.exe", "No")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.", "No")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "p.lQflg3.exeeplee", "No")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "eealreadI_hlave_ists.example.txzxample", "No")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, ".3.exeeplabcd.ctp.lQflg3.exeepleexxtt", "No")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "therearemexample.Torethan3digits1.tx.to.23456i7890inthisname.exe", "No")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct", "No")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnz", "No")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "e.examplleabctxtee.examplet", "No")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttdo_ts", "No")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "1.exexamQflgpleam123.exepltherearemorethan3digits1.tx.to.23456i7890inthisname.exee23.exeabctxatt", "No")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "exmple", "No")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "abctx\u{e9}xeealreadI_hlave_ists.example.txzxampleample.exett", "No")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "ab1.exam123.exeple23.exetxett", "No")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, ".exam12.tx.to.xepl", "No")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.123.exe", "No")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "exmmple", "No")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "abctI_have_n_dotsxI_have_no_de.exampleigits_or_do_tsatt", "No")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "I_have_no_dde.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttdo_ts", "No")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "alreadI_have_n_dotsyexists.example.txvz", "No")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "alreadI_have_n_dotsyexists.exam1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exeple.txvz", "No")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "thaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisname.exe", "No")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "therearemorethan3digits123456890inthisname.exe", "No")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "examplee.exampleabctxtt", "No")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "alralreadyexists.txzeadyexiexample.sts.example.txz", "No")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "therearemorethan3digits1.tx.to.23456789r0inthisname.exe", "No")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "1.exaem123.exeple23.exee", "No")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "atbcd.txtt", "No")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_ts", "No")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "ealreadI_hlavtherearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "I_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz", "No")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ".exampleealreadI_hlave_ists.example.txz", "No")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "\u{e9}xa1mpl1.exaem123.exeple23.exee.exae", "No")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "ealrep.3.exeepleeabcd.xt.txtt.tx.to.adI_hlave_ists.example.txz", "No")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "1.exaem123.exeple2ee", "No")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, ".exam", "No")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "mple.", "No")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "NVPsZuOM", "No")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ".3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtt", "No")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "alralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez", "No")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_or_do_tsvz", "No")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, ".3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txQalreadyexists.txzflgzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtt", "No")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "", "No")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "Qflgexmple", "No")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "alreadI_have_n_dotsyexistsI_have_\u{e9}xample.exaeno_digits_or_dotsalreadyexists.txz.example.txvz", "No")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "therearemorethan3digits1.tx.toabct.234alralreadyexists.txzeadyexiexample.sts.example.txz56123.exe7890inthisname.exe", "No")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "\u{e9}xampl1.exaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae", "No")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "alreadI_have_n_dotsyeCFxists.example.txvz", "No")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "1.exexamQflgpl123.exeeam123.exepltherearemorethan3digits1.tx.to.23456i7890inthisname.exee23.exeabctxatt", "No")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "I_have_no_digits_Qalreadyexixsts.txzflgor_dotsalreQflgists.txz", "No")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "abctx\u{e9}xaoI_have_no_digits_or_dotsmple.exett", "No")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\u{e9}xample.exettxxttdo_ts", "No")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "therearemorethan3digealreadI_hlave_ists.example.txzits1234567890inthisname.exe", "No")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, ".exam123.e2xeple", "No")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "therearemorethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe", "No")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalrieadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "\u{e9}xample.e.3.exeeplI_have_\u{e9}xample.exaeno_digits_or_dotsalreadyexists.txzQabcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "alreadI_have.tx.to._ists.ep.3.exeepleexample.txzee", "No")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, ".exam112.tx.to.xepl", "No")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "I_have_no__or_dotsaltreadyexistsexample..txz", "No")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "alreadyexists.exampp.3.exeepleetxz", "No")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "p.3.exeepleeabcd.xto.", "No")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "therearemorethant3digits1.tx.to.234567890inthisname.exe", "No")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "therearemoreethan3digits123456890inthisname.exe", "No")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "alralereadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez", "No")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos", "No")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "\u{e9}xample.pexaae", "No")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits__or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "1.exe.examplctxttaem123.exeple23xe", "No")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "1.exaem123..exeple2ee", "No")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "abcQalreadyexists.ttxzflxgt", "No")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "e.examplleabctxtee.extherearemorethan3digits1.tx.to.23456i7890inthisname.exeamplet", "No")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "eealreadI_hlave_iststxzxample", "No")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, ".tabctx\u{e9}xample.exettxexamlplexample._have_n_dose..to.", "No")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.", "No")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "alreadI_havab1.exam123.exeple23.exetxette_ists.example.txzee", "No")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxaeF", "No")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "alreadI_have_n_dotsyexists.exoample.txvz", "No")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgplea1.exaem123.exeple2eem123.exeple23.exe", "No")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, ".examplempmle.", "No")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "examplee.", "No")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts", "No")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "p.3.eI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tsxeeplee", "No")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "abcttx\u{e9}xample.exett", "No")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exz", "No")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "therearemorethan3digits1.tx.to.234561eabcd.ctxxttexe", "No")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "at", "No")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "examxm123.exeple", "No")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.ethefrearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_ts", "No")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "therearemrorethan3digits1.tx.to.234561eabcd.ctxxttexe", "No")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "ealreadI_hlavthe.tabctx\u{e9}xample.exettxexamlplexample._have_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "exap.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to..T", "No")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "atat", "No")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "examlplexa.3.exeeplabcd.ctp.lQflg3.exeepleexxttle._have_n_dose.", "No")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, ".3.e123.exexeeplabcd.ctp.eexxtt", "No")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "alQfllgtbcd.txtt", "No")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "alreadI_have_ists.example.txe.examplez", "No")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "e.examplleabctxtee.exthere.aremorethan3diabctxttname.exeamplet", "No")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "e.exampl", "No")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "1.exe.examplctxttaem123.etherearemorethan3digits1234567890inthisname.exexeple23.exe", "No")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "NVZuOMM.3.exeeplee", "No")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "I_have_no_de.exampltherearemoretha\u{e9}xampl1.exaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaen3digits1234567890inthisnamae.exeeigits_or_do_ts", "No")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "examexamxm123.exeple.", "No")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "\u{e9}xampl1.exaem123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae", "No")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits__or_do_tsattexis1ts.txzf1.exam123.exeple23.exemplei1.exe.examplctxttaem123.exeple23.exegits_or_do_tes", "No")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "oI__have_no_digits_or_dots", "No")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "I_have_no_dtigits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz", "No")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123example..exeple23.exempleigits_or_do_ts.3.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teseeplabcd.ctxxttdo_ts", "No")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "e.exa", "No")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "ab", "No")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "alreadyyexists.exampp.3.exeepleetxz", "No")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "1.examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txzexexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "I_have_no_de.exaaTmpltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts", "No")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.eexample.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "eaalreadI_hlave_ists.example.txz", "No")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "alreadI_have_atatn_dotsyexists.exoample.txvz", "No")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "\u{e9}xample.e.3.exeepltherearemorethan3digits1.tx.to.23456789r0inthisname.exe_digitI_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tess_or_dotsalreadyexists.txzQabcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "ab1.exam123.exeple23.exeett", "No")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "alreadI_have_iists.example.txzee", "No")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "ots", "No")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "bab", "No")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "therearemoreI_have_n_dotsthan3digits1234567890inthisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsatte", "No")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "I_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts", "No")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae", "No")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzfe1.I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttpexam123.exeple23.exempleigits_ores", "No")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, ".examalreadI_have_n_dotsyexists.example.txz123.e2xeple", "No")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "alrea.exam123.e2xeples.txz", "No")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeplQe23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe", "No")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgplea1.exaem123.exeple2eem123.exI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teseple23.exe", "No")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "abcd.x.txtt.txe.to.I_have_no_digits_or_dots", "No")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "aabcd.x.txtt.tx.to.I_alreadyyexists.exampp.3.exeepleetxzhav_doct", "No")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "I_have_no_de.exampltherearemoretha\u{e9}xampl1.exaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexistealrep.3.exeepleeabcd.xt.txtt.tx.to.adI_hlave_ists.example.txzs.txzQct.exeple23.exee.exaen3digits1234567890inthisnamae.exeeigits_or_do_ts", "No")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts", "No")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple2", "No")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ".exxaem", "No")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "e.examplcttxtt", "No")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "examxem123.exeplabctx\u{e9}xeealreadI_hlave_ists.example.txzxampleample.exette", "No")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "1.exxaem123.exeple2ee", "No")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "there.aremorethan3digits1.tx.to.234567890inthisname.exe", "No")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "I_haveI_n_dots", "No")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "\u{e9}xa1mplx1.exaem123.exeple23.exee.exae", "No")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "NPsZuOM", "No")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "eaalreadI_hlave_ists.examtherearemorethan3digits1.tx.to.234567890inthisname.exeple.txI_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_tsz", "No")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexistsalralreadyexists.txzeadyexiI_have_n_dotssts.example.txzm.txzf1.exam123.exeple23.exempleigitthaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisname.exes_or_do_ts.3.exeeplabcd.ctxxdttdo_ts", "No")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_rists.example.txz", "No")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "therearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe", "No")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "I_hQave_no_de.Qalreadyexists.ts", "No")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "abctaxatt", "No")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "p.lQQfI_have_no_de.Qdo_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.", "No")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exemple.ttxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_rists.example.txz", "No")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "there.aremorethan3digitms1.tx.to.234567890inthisname.exe", "No")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeebab", "No")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "e.examplmeabctxtt", "No")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "12I_have_no_digits_or_dots3.ex_\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaee", "No")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_.exam112.tx.to.xeplor_do_tsvz", "No")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "I_haabctxI_have_no_de.exampleigzflgists.txz", "No")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "I_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxttdo_ts", "No")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "I_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_ts", "No")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "1.exaem123..exepealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.eexample.txzttexies1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzle2ee", "No")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "exaQmple.T", "No")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "abcd.x.txtt.txe.to.I_have_no_digits_aobr_dots", "No")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "1.exexamQI_have_nao_de.Qalream123ts_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "\u{e9}xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae", "No")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxttlctxtt\u{e9}xample.exaeaem123.exeple23xe", "No")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "I_have_no_dtigits_Qalreadyexists.txzflgor_dotasalreQzflgists.txz", "No")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts\u{e9}xample.pexaae", "No")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "I_haxempleigits_or_dxo_ts.3.exeeplabcd.cexamlplI_have_n_dose.txxttdo_ts", "No")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "therearemor", "No")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "NVPsZM", "No")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzfe1.I_have_no_de.QalreadyexistsI_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttpexam123.exeple23.exempleigits_ores", "No")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "I_haabctxI_have_no_de.exampleigzflgiaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbctsts.txz", "No")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, ".eam", "No")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_txtt.tx.to.123.exe", "No")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "alreadye1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxttlctxtt\u{e9}xample.exaeaem123.exeple23xe.txz", "No")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "abctx\u{e9}xe.exett", "No")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "I_have_no_dae.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exe", "No")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "\u{e9}xampl1.exaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQc\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxaet.exeple23.exee.exae", "No")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "alralreadyexists.txzeadyexistabctxI_have_no_de.example_tsatts.example.p.3.exeepleez", "No")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "alreadI_have_n_dotsyexists.exam1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exeple.txvzb", "No")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "alreadI_havab1.exam123Qalreadyexists.txzflg.exeple23.exetxette_ists.example.txzee", "No")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "therearemorethan3digits1.tx.to.9r0inthisname.exe", "No")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "F", "No")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "exampleec.exampleabctxtt", "No")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "therearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890insthisname.exe", "No")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "e.examplcttxtet", "No")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzee", "No")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "cd.x.NVPsZMtxtt", "No")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "I_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos", "No")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exdam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "oI_have_no_digits_o", "No")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\u{e9}xample.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "alreadI_have_n_dotsyexists.exa1.exe.examplctxttaem123.exeple23xemple.txvz", "No")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "exam\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exexm123.exeple", "No")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "alreadI_have_n_dotsyI_have_no_de.exaaTmpltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_tseCFxists.example.txvz", "No")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "I_have_no_dtigits_Qalreadyexists.txztxz", "No")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "therearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe", "No")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "abctx\u{e9}xeexaQmple.Ttt", "No")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "eealreadI_hlave_istI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tess.example.txzxample", "No")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts\u{e9}xatherearemrorethan3digits1.tx.to.234561eabcd.ctxxttexemple.pexaae", "No")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "1.exexamQflgpleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exe", "No")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "p.lQQfI.eameple23.exempleigits_or_do_txtt.tx.to.", "No")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "oI__have_no_digits_or_dotrs", "No")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "abctabcd.x.txtt.txe.to.I_have_no_digits_or_dots", "No")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "alreadyextists.txz", "No")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "examlplexample._have_n_dose.I_hp.3.exeepleeabcd.xto.salreQflgists.txnz", "No")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "ex\u{e9}xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaeple", "No")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "12I_have_no_digits_or_dots3.ex_\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.ep.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_txtt.tx.to.123.exexeple23.exee.exaee", "No")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "I_have_mno_de.Qalreab1.exam123.exeplem23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts", "No")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "therearemexample.T.to.23456i7890inthisname.e", "No")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, ".31.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe.e123.exexeeplabcd.ctp.eexxtt", "No")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "alreadI_have_n_dotsyeCFxists.nexample.txvz", "No")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1ts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam12its_or_do_teslg", "No")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "ealhreadI_hlave_ists.example.txz", "No")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "therearemoreI_have_n_dotabcQalreadyexists.ttxzflxgtsthan3digits1234567890inthisname.exe", "No")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "\u{e9}xample.e.3.exeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "1.exe.examplctxttaem3123.exeple23xe", "No")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "therearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tse", "No")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnz", "No")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "\u{e9}xa1mpl1.exaem123.exoI__have_no_digits_or_dotrseple23.exee.exae", "No")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "therearemor1.exe.examplctxttaem123x.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe", "No")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "NPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exeuOM", "No")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "exam1ple", "No")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dottssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.", "No")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "I_have_no_dtigits_Qalreadyexists.txzflgor_dotsalreQzflgistI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tess.txz", "No")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23e.exe", "No")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, ".ep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.am", "No")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleirtdo_ts", "No")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "I_have_mno_de.Qalreab1.examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzs\u{e9}xample.pexaae", "No")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "\u{e9}xampl1.exaI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tseam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae", "No")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, ".exam112.tx.toI_have_no_digits_oepl", "No")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.texettxexamlplexample._abcttx\u{e9}xample.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "Otherearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxettI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tseKI", "No")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_istss.example.txz_or_do_ts", "No")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexistsalralreadyexists.txzeadyexiI_have_n_dotssts.example.txzm.txzf1.exam123.exeple23.exempleigitthaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisalralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleezname.exes_or_do_ts.3.exeeplabcd.ctxxdttdo_ts", "No")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "\u{e9}x", "No")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe", "No")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalrexamplee.exampleabctxtteQflgists.txz", "No")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "\u{e9}xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttexaeF", "No")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "exaexamplee.exampleabctxttmlplI_have_n_dose.", "No")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeplQe2e3.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe", "No")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "1.exam123.exeple23\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.t.exeple23.exee.exaee", "No")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple.23e.exe", "No")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "I_have_no_de.exampleigits_or_I_have_no_de.Qtalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\u{e9}xample.exettxxttdo_ts", "No")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "examI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tslplI_have_n_dose.", "No")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digitsi_Qalreadyexists.txzflgor_dotsalreQflgists.txnz", "No")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "aalreadI_have_n_dotsyexists.exa1.exe.examplctxttaem123.exeple23xemple.txvzbcd.ctxxtt", "No")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "gudadVYH", "No")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "therearemor1.exe.examplctxttaem123x.ep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.xeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe", "No")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_t_xtt.tx.to.", "No")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "1.exexamQI_have_nao_de.Qalream1alreadI_have_atatn_dotsyexists.exoample.txvz23ts_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "abI_haveI_n_dots1.elxam123.exeple23.exetxett", "No")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "ab1.examplpe23.exeett", "No")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\u{e9}xampI_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "exp.lQQfI.eameple23.exempleigits_or_do_txtt.tx.to.amplee.", "No")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "abcd.ct567890inthisname.exett", "No")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "NOVPsZuOM", "No")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "1.exexamQI_have_no_deealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.ethefrearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "CCF", "No")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "exam123.etherearemoreethan3digits123456890inthisname.exexeple", "No")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "I_hQave_n_de.Qalreadyexistse.ts", "No")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "alralreadyexists.txzeadyexiexample.ss.example.txz", "No")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "therearemoreI_have_n_dotsthan3digits1234567890inthisname.exealreadI_have_n_dotsyexists.example.txvz", "No")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_istsabcttx\u{e9}xample.exett.example.txz", "No")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "eexaQmple.T", "No")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "p.3.exeepleealralreadyexists.txzeadyerxiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.", "No")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "alreadI_have_atatn_dotsyexists.exmple.txvz", "No")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "abeealreadI_hlave_iststxzxamplectx\u{e9}xeexaQmple.Ttt", "No")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "abcdI.x.txtt.txe.to.I_have_no_digits_or_dots", "No")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, ".exampleealreadI_hlave_ists.example.examplempmle..txz", "No")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "I_have_no_de.QalreadyabctxI_atathave_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos", "No")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "ex\u{e9}xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exoee.exaeple", "No")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "e.exampltleabctxtee.examplet", "No")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "ab1.exam123.exeplep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.23.exeett", "No")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "therearemorethan3digits123456890inththere.aremorethan3digitms1.tx.to.234567890inthisname.exeisname.exe", "No")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, ".3.exeeplabcd.ctp.lQflg3.exeepleexxttp.3.exeeplee", "No")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeebababctx\u{e9}xepealreadI_hlave_ists.example.txzxampleample.exett", "No")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "\u{e9}xample.e.3.xexeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "I_have_no_de.Qalre1.exam123.exeple23\u{e9}xampl1.exaeam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.t.exeple23.exee.exaeeadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "I_have_no_de.Qalreadyexists.ttherearemorethan3digits1234567890inthisname.exexzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxtt", "No")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "tI_hQave_no_de.Qalreadyexists.txzf1.e.examplctxttexam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe", "No")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "I_haeve_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do", "No")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam1233.exempleigits_or_do_tesflgpleam123.exeple23e.exe", "No")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, ".3.exeeplabcd.ctp.lQflg3.exeeplee", "No")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "examQflgpltherearemorethan3digits1.tx.to.23456i7890inthisname.exee", "No")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesamplctxttaem123.exeple23xe", "No")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "eealrxeadI_have_n_dotsyeCFxists.nexample.txvz", "No")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "alreaadI_have_n_dotsyexists.exoample.txvz", "No")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "I_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txz", "No")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "ab1.exam123.exeple23.exetxettherearemorethant3digits1.tx.to.234567890inthisname.exet", "No")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "I_haxempleigits_or_dxo_alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzeets.3.exeeplabcd.ctxxttdo_ts", "No")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempNVZuOMM.3.exeepleeleigits_or_do_tesamplctxttaem123.exeple23xe", "No")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "thaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan.exe", "No")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "I_have_nalreaadI_have_n_dotsyexists.exoample.txvzos", "No")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "alreadyyexists.", "No")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "there.aremorethan3digitms1.tx.to.234567890ointhisname.exe", "No")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "eealreadI_hlave_eistse.exaImpale.txzxample", "No")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "gudadVtherearemexample.T.to.23456i7890inthisname.eH", "No")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "abctx\u{e9}xeexTaQmple.Ttt", "No")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "1.exaem2123.exeple2ee", "No")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "alrea_have_n_dotsyeCFxists.example.txvz", "No")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "I_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.ex.empleigits_or_do_ts", "No")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "ba.exampleealreadI_hlave_ists.example.txz", "No")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, ".exam123.e2xepl1xe", "No")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123..exe7890inthisname.exe", "No")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "p.3.exeepleealralreadyexists.txzeadyerxiI_have_n_dotssts.example.txxzabcd.xt.txtt.tx.to.", "No")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "\u{e9}xamI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttple.exae", "No")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "1.exaem2123.exeple1.exexamQI_have_no_de.Qalreadyexis1ts.tpxzf1.exam1233.exempleigits_or_do_tesflgpleam123.exeple23e.exe2ee", "No")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_t_xtt.tx.toalralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez.", "No")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "therearemorethan3digi9ts1.tx.to.9r0inthisname.exe", "No")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamtep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "I_have_no_de.QalreadyabctxI_have_no_de.example1.exe.examplctxttaem123.exeple23xeigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes", "No")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "ealCCFtxexamlplecttx\u{e9}xampI_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "alreadI_have_atatn_therearemoreI_have_n_dotsthan3digits1234567890intdhisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_examplee.de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsattedotsyexists.exmple.txvz", "No")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "exmmleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.atxz", "No")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "I_haxempleigits_or_dxo_ts.3.exeeplabcdc.ctxxtabttdo_ts", "No")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exe", "No")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "I_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exemealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_istsabcttx\u{e9}xample.exett.example.txzpleigits_or_dos", "No")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "therearemoexamlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzrethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7isname.exe", "No")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "abctxI_have_no_de.extherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890insthisname.exeampleigits_or_do_tsatt", "No")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "ex1ple", "No")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "I_ahave_no_digits_Qalreadyexixsts.txzflgor_dotsalreQflgists.txz", "No")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.xQalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "aabcd.xI_have_noNVZuOMM.3.exeeplee_digits_or_dotsbct", "No")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "\u{e9}xa1mpl1.exaem123.exoI__have.exae", "No")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "1.exexamQflgpleam123p.exeple23.exeabctxatt", "No")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "abctxat1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exet", "No")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "therearemorethant3digits1.tx.to.234567890inthiI_have_mno_de.Qalreab1.examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzs\u{e9}xample.pexaaesname.exe", "No")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "ab.exxaemctx\u{e9}xe.exett", "No")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "I_e.examplctxttalreadyexistse.ts", "No")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "e.examplleabctxtebe.examlet", "No")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1lts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "alreadI_have_n_dotsyeC\u{e9}xampl1.exaem123.exeple23.exee.exaeFxists.nexample.txvz", "No")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "e.examplleabctxtee.exthere.aremorexamlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digitsi_Qalreadyexists.txzflgor_dotsalreQflgists.txnzethan3diabctxttname.exeamplet", "No")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "p.3.exeepleeabcd.xt.txtt.txp.to.", "No")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "I_hQave_n_de.yexeistse.tsexett", "No")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.texettxexamlplexample._abcttx\u{e9}xample.exettts.example.txz", "No")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "1.exexamQflgpleealreadI_hlave_is\u{e9}xamI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttple.exaets.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exe", "No")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "NZPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exeuOM", "No")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, ".3.exctp.lQflg3.exeepleexxtt", "No")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "aldyexists.txzeadyexiI_have_tn_dotssts.example.txz", "No")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_eadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleeeaem123.exeple23xe", "No")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "therearemor1.e\u{e9}xampl1.exaI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tseam123abI_hCFave_\u{e9}xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaexe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe", "No")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "ealreadI_hlavthe.tabctx\u{e9}xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\u{e9}xampI_haxempleigitxs_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz", "No")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "NPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigiQts_or_do_te3.exeuOM", "No")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "alreadI_have_atatn_.txvz", "No")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "abat", "No")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.xe7890inthisname.exe", "No")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "\u{e9}xa.mpl1.exaem123.exeple23.exee.exae", "No")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, ".exampleealreadtherearemorethan3digits1234567890inthisname.exeI_hlave_ists.example.txz", "No")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "\u{e9}xa1mplx1.exaem123.exeple23.exee.exalQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam12its_or_do_teslge", "No")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "I_have_no_de.exampleigits_or_I_have_no_deI_have_no_digits_or_dotsalreadyexists.txz.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\u{e9}xample.exettxxttdo_ts", "No")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "NOVPsI_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txzZuOM", "No")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "\u{e9}xa1.exee.exae", "No")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "ee.exam.example", "No")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexample.txzttexis1ts.txzf1.exam123.exeple23.exz", "No")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "\u{e9}xample.e.3.xexeeplaeQxaQmple.Tbcd.ctp.lQflg3.exeepleexxttxa", "No")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "\u{e9}xtherearemorethan3digits12345123.exe67890inthiisnample.exae", "No")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "ab1.exam123.exeple23.exetxettherabearemorethant3digits1.tx.to.234567890inthisname.exet", "No")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempNVZuOMM.3.exeepleeleigits_or_do_tI_have_no_de.QalreadyabctxI_atathave_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dosesamplctxttaem123.exeple23xe", "No")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "examI_hQave_no_de.Qalreadyexists.txzgits_or_do_tslplI_have_n_dose.", "No")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "l\u{e9}xaxmple.exe", "Yes")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "ealreadI_hlave_ists.exp.lQQfI_have_no_de.xQalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexI_haxempleigits_or_dxo_alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzeets.3.exeeplabcd.ctxxttdo_tsis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz", "No")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "exampexampleec.exampleabctxttle.T", "No")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "\u{e9}xtherearemorethan3digits12e345123.exe67890inthiisnample.exae", "No")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "\u{e9}xa1mplxe1.exaem123.exeple23.exee.exae", "No")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "alreadyyexists.aexampp.3.exeepleetxz", "No")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_eadyexists.example.txzttherearemorethan3digits1234567890inthisname.exetexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleeeaem123.exeple23xe", "No")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_123.exe", "No")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "\u{e9}xa1mpl1.exaem123.exoI__have_no_digiseple23.exee.exae", "No")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "therearemorethan3digits123456890inththere.aremorethan3digitms1.tx.to.r234567890inthisname.exeisname.exe", "No")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "I_have_no_de.exampleigits_or_I_have_no_de.QalreadyeI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tests.txzf1.exam123.exeple23.exempleirtdo_ts", "No")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesamplctxttaem123.exeple23alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeee", "No")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "examlplexample._have_n_I_have_no_digits_or_dotsaltresadyexistseQflgists.txnz", "No")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "abctxxtt", "No")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "1.exexamQflegpleam123.exeple23.exe", "No")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "oI_have_I_have_no_de.exampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_tsno_digits_o", "No")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "ab1.exampt", "No")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "abctxat1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exepl.e23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exet", "No")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "NO_VPsI_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txzZuOM", "No")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "\u{e9}xaI_have_\u{e9}xample.exaeno_digits_or_dotsalreadyexists.txzQmple.e.3.xexeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae", "No")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, ".alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_or_do_tsvz", "No")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ".exam112e.tx.to.xepl", "No")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "l\u{e9}xaxmple.e.xe", "No")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "I_have_\u{e9}xample.exaen1.exam12ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexample.txzttexis1ts.txzf1.exam123.exeple23.exz3.exeple23.exeo_digits_or_dotsalreadyexists.txzQ", "No")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "alreadyyexisealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exzts.aexampp.3.exeepleetxz", "No")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, ".3.exeep", "No")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, ".3.exeeplabcd.ctp.lQflg3.exeepleexxtalreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_.exam112.tx.to.xeplor_do_tsvzt", "No")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "altherearemoreI_have_n_dotabcQalreadyexists.ttxzflxgtsthan3digits1234567890inthisname.exereadyexists.txz", "No")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "p.lQQfI_havI_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dose_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1lts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.", "No")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "\u{e9}xampl1.exaem123abI_have_\u{e9}xample.exaen1.exam1NOVPsZuOM.txzQct.exeple23.exee.exae", "No")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztgudadVYHtexis1ts.txzf1.exam123.exeplQe23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe", "No")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "alreadI_have_n_hdotsyexists.example.txvz", "No")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "e.examplleabctxtee.eextherearemorethan3digits1.tx.to.23456i7890inthisname.exeamplet", "No")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "therearemor1.exe.examplctxttaem123x.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabe.examplexxttexe", "No")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "NPsZu\u{e9}xa1mpl1.exaem123.exoI__ha1.exexamQflgpleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exeve.exaeM", "No")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "a23.e2xeples.txz", "No")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, ".exam12.3.exeple", "No")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "FWYVZodEW", "No")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "therearemexample.Torethan3digits1.tx.to.e23456i789inthisname.exe", "No")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "alreadI_have_atatn_therearemoreI_have_n_dotsthan3digits12345r67890intdhisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_examplee.de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsattedotsyexists.exmple.txvz", "No")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "..txt", "No")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "exam_ple.com", "No")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "example.xlsx", "No")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "invalid_name", "No")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "example.1234.txt", "No")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "example.TXt", "No")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "example.txt.", "No")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, ".exetxt", "No")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "abcalreadyexisttxzd.txtt", "No")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "o.tx.to.", "No")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, ".t.x.to.", "No")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "\u{e9}xample.e", "No")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "\u{e9}xamabcd.txttple.e", "No")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, ".t.123.exeo.", "No")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "\u{e9}xaemple.exe", "No")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "aebcalreadyexisttxzd.txtt", "No")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "labcalreadyexisttxzd.txtt", "No")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "exameple", "No")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "aebcalrea\u{e9}xamabcd.txttple.edyexisttxzd.txtt", "No")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, ".exampo.tx.to.le", "No")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, ".t.t.123.exeo..to.", "No")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, ".exxaample", "No")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "eemxample.", "No")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "o.tx..to.", "No")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "o.tx...t.t.123.exeo..to.to.", "No")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, ".exxaamplabcalreadyexisttxzd.txttle", "No")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "aebca\u{e9}xaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "o.tx.to.example", "No")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, ".ttherearemorethan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "\u{e9}axamabcd.txttple.e", "No")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, ".ttherearemorethan3digits123456789.example0inthisname.exe.x.to.", "No")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.exampple.", "No")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "o.tx...t.t.123example..exeo..to.to.", "No")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "aebca\u{e9}sxaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ".exampmle", "No")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "aebcalrea\u{e9}xamabcd.txttple.tt", "No")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, ".\u{e9}xo.tx...t.t.123example..exeo..to.to.ample.e", "No")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "abo.tx...t.t.123.exeo..to.to.cd.txtt", "No")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.e", "No")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.", "No")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "\u{e9}xamabxcd.txttple.e", "No")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "o.tx.tto.", "No")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "aebaebcalrea\u{e9}xamabcd.txttple.ttca\u{e9}sxaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, ".ttherearemeorethan3digits1234567890inthisname.exe.hx.to.", "No")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "o.t.to.example", "No")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3\u{e9}xamabcd.txttple.edi", "No")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "12.exxaamplabcalreadyexisttxzd.txttle3.exe", "No")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "\u{e9}xa\u{e9}xample.emabxcd.txttple.e", "No")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "\u{e9}xa.\u{e9}xample.emabxcd.txttple.e", "No")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, ".eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "Hle", "No")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, ".\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.e", "No")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "alre\u{e9}xample.exe", "Yes")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.t.123.exeo..to.to.cd.txtt", "No")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "therearemorethan3digits12345i67890inthisnhame.exe", "No")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "\u{e9}xa\u{e9}xample.emabxcd.txttplme.e", "No")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "o.t.to.exam\u{e9}xample.eple", "No")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "CDLe.t.t.123.exeo..to.Q", "No")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.t.12\u{e9}xamabcd.txttple.e.e.xeo..to.to.cd.txtt", "No")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "\u{e9}xal\u{e9}xample.emabxcd.txttplme.e", "No")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "\u{e9}xal\u{e9}xample.aemabxcd.txttplme.e", "No")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "alre\u{e9}xample.exee", "No")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "\u{e9}xam\u{e9}xample.exeple.e", "No")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "aebca\u{e9}dsxaemple.exelreadytexisttxzd.txtt", "No")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "therearemoHlerethan3digits12o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe", "No")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, ".eo.tx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample", "No")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "CDLe.t.t.123.exeo..toQ", "No")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, ".", "No")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, ".eaabcalreadyexisttxzd.t\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.exttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "QVam", "No")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "al.tx.to.re\u{e9}xample.exee", "No")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, ".eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample", "No")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, ".eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample", "No")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "\u{e9}xa\u{e9}xample.emabxcd.txlttplme.e", "No")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "eemxaeemple.", "No")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "\u{e9}xamab\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ecd.txtttple.e", "No")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.tt.12\u{e9}xamabcd.txttple.e.e.xeo..to.to.cd.txtt", "No")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "Hleo.tx.tto.", "No")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "\u{e9}axamabc.d.txttple.e", "No")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, ".eaabcalreadyexisttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.xe.x.to.xample", "No")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "\u{e9}xa\u{e9}xample.emabxcd.txttple\u{e9}xamabcd.txttple.e.e.xeo..to.to.cd.txtt", "No")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "aebcalrea\u{e9}xamaabcalreadyexisttxzd.txttexisttxzd.txtt", "No")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "aebcaclreadyexisttxzd.txtt", "No")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, ".t.t.123.e.xeo..to.", "No")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "aeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttbcalreadyexisttxzd.txtt", "No")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "aebaebcalrea\u{e9}xamabcad.txttple.ttca\u{e9}sxaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "ample", "No")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample", "No")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "ampal.tx.to..re\u{e9}xample.exeele", "No")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "QV.exxaamplabcalreadyexisttxzd.txttleam", "No")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "QQVam", "No")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "aebcalrea\u{e9}xamabcd.txxttple.tt", "No")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "abcal\u{e9}xaemple.exereadyexisttxzd.txtt", "No")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "alr.t.t.123.e.xeo..to.e\u{e9}xample.exee", "No")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.", "No")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "\u{e9}xa.\u{e9}xample.emabe", "No")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.txttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.to.xample", "No")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "\u{e9}xa.\u{e9}xample.bemabxcd.txttple.e", "No")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "abcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt", "No")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "o.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.example", "No")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "o.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.", "No")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "aaebcalreadyexisttxzd.txtto.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.abcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.", "No")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "ulUJxJw", "No")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, ".lexxaample.exampmle", "No")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.", "No")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.e", "No")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "\u{e9}xxample.exe", "No")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.t..123.exeo..to.to.cd.txtt", "No")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "aebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtt", "No")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "\u{e9}a\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.t.12\u{e9}xamabcd.txttple.e.e.xeo..to.to.cd.txttxamabcd.txttple.e", "No")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "aebca\u{e9}xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exe.x.to.ampletxtt", "No")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "lHHl", "No")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "ampal.tx.to..re\u{e9}xam.ple.exeele", "No")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethan3\u{e9}xamabcd.txttple.edi", "No")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "HlHe", "No")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "o.tx...t.t.123example..exeo..to.teo.", "No")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "\u{e9}xal\u{e9}xample.aemabxcd.txt.e", "No")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, ".eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.xample", "No")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ".\u{e9}xo.tx...tp.t.123example..exeo..to.to.ampl.t.123.exeo3.e.e", "No")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "\u{e9}xa\u{e9}xample.emabxcd.txlttplme..exampmlee", "No")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "ulUJxJwo.tx..to.", "No")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "o.tx...t.t.12aebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtt3example..exeo..to.to.", "No")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "aabcalreadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "o.tx...t.t.123examptle..exeo..to.to.", "No")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, ".ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567890inthisname.exe.x.to.", "No")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "x\u{e9}axamabc.d.txttple.e", "No")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "ampleabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt", "No")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ee.e", "No")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "aebca\u{e9}dsxaemple.exelreadytexisttxzd.tabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt", "No")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, ".tt.to.", "No")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "ex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple", "No")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, ".eaabcalreadyexisttxzd.t\u{e9}x.tx.to.aaebcalreadyexisttxzdhan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "o.tx...t.t.12ax\u{e9}axamabc.d.txttple.eebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtt3example..exeo..to..to.", "No")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxztxttmabcd.txttple.ee.e", "No")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "..ttx.to.", "No")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "abcal\u{e9}xa123.exeemple.exereadyexisttxbzd.txtt", "No")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "Hleo.txt.tto.", "No")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "o.tx.to.\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.e", "No")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, ".t.t.123.e.xeo.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.o..to.", "No")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "alreaebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txttadyexists.txz", "No")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.txttple.e", "No")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "o.tx...t.t.123examplex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameplee..exeo..to.teo.", "No")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, ".t.t.123.e.xeo.tx.aebca\u{e9}dsxaemple.eHlHexelreadyexisttxzd.txtt.to.o..to.", "No")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, ".exampml", "No")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "MmaD", "No")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "OkzLhkzAu", "No")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "ex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.t\u{e9}xample.exetherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple", "No")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "HlCDLe.t.t.123.exeo..to.eQ", "No")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.txtt", "No")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.e", "No")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "\u{e9}xamab\u{e9}x.tx.to.aaebcalreadyexistQQVamtxzd.txttmabcd.txttple.ecd.txtttple.e", "No")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "therearemoHlerethan3digits12o.tx...t.t.123example...exxaampleexeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe", "No")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "\u{e9}xa.\u{e9}xample.bemabxcd.xttple.e", "No")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorae.x.to.xample", "No")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, ".tthereaeremorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567890inthisname.exe.x.to.", "No")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "aebcalrea\u{e9}xamabcd.txttple.\u{e9}edyexisttxzd.txtt", "No")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, ".tt.t.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ampleo.", "No")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, ".eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\u{e9}xal\u{e9}xample.aemabxcd.txt.e", "No")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "\u{e9}.xa.\u{e9}xample.emabe", "No")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, ".\u{e9}xo.tx...t.t.123exam.t.x.to.ple..exeo..to.to.ample.e", "No")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "\u{e9}xam\u{e9}xam.t.t.123.exeo..to.ple.exeple.e", "No")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.ce", "No")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "o.tx.aebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to.", "No")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, ".exxaamplabcalreadyexisttxzd.txttlo.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.e", "No")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "therearemorethan3digits12345690inthisname.exe", "No")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "aabcalready\u{e9}xample.exeexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, ".eo.tx..to.xxa.ttherearemorethan3digits12364567890inthisname.exe.x.to.ample", "No")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "\u{e9}xa\u{e9}xample.emabxcd.tx.ttherearemorethan3digits1234567890inthisname.exe.x.to.lttplme.e", "No")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "alreaebcalrea\u{e9}xamabcd.txttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "CDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "aabcalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "alr.t.t.o.tx.tto..t.x.to.ee", "No")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "o..tx...t.t.123example..exe\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.", "No")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, ".eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xample", "No")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "abcd.txtt.ttherearemorettthan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "alreaebcalrea\u{e9}xamabcd..eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.", "No")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "\u{e9}xal\u{e9}xample.aemabxcd.txttplmeo.tx.tto.", "No")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.txttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample", "No")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "\u{e9}xamabcd.txttpo.tx.tto.le.e", "No")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "aebca\u{e9}dalre\u{e9}xample.exesxaemple.exelreadytexisttxzd.tabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt", "No")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "axe\u{e9}xample.exee", "No")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, ".ttherearemeorethan3digits1234567890inthisname.e.xe.hx.to.", "No")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "aabcalready\u{e9}xample.exeexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisdname.exe.x.to.", "No")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "\u{e9}.xa.\u{e9}xample.o.t.to.exam\u{e9}xample.epleemabe", "No")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "\u{e9}x.tx.to.aaebcalreaebca\u{e9}dsxaemple.exelreadytexisttxzd.tabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtttmabcd.txttple.e", "No")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "\u{e9}xamabxcd.txtHletple.e", "No")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "o.t.to.eple", "No")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethan3\u{e9}xamabcd.txttpl.e.edi", "No")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "Hleo.txt.o.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemxorethan3digits1234567890inthisname.e.to.xample.t.to.exampletto.", "No")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemHlHeorethan3digits1234567890inthisn.", "No")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "ex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcdgits1234567890inthisnamoe.e.to.xampleameple", "No")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "\u{e9}xao.tx.to.\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.ele.ee", "No")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "alreaebcalrea\u{e9}xamabcd..tbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "\u{e9}xamab\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcdc.txttple.ecd.txtttple.e", "No")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, ".eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\u{e9}xal\u{e9}xample.aemabxcd5.txt.e", "No")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "o.tx..o.tx.aebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to.to.", "No")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "alre\u{e9}xample.ex\u{e9}e", "No")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.tttple.e", "No")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "ampleabcal\u{e9}xa123.exeemple.exeready.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xampleexisttxzd.txtt", "No")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, ".eo.tx..to.xxa.ttherearemoretho.tx...t.t.123examplex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameplee..exeo..to.teo.an3dio.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.examplegits12364567890inthisname.exe.x.to.ample", "No")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.taabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.ttple.e", "No")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, ".eaabcalreadyexisttxztd.toxttbcd.txtt.ttherearemorethan3digitcs1234567890inthisname.e.xe.x.to.xample", "No")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, ".exampleeaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "..ttx.to.o.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.example", "No")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "o.tx.aebca\u{e9}dsxaempale.exeelreadyexisttxzd.txtt\u{e9}.to.", "No")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "aebca\u{e9}xaemple.eexelreadyexisttxzd.txtt", "No")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "Yo.t.to.exampleUG", "No")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "\u{e9}xamab\u{e9}x.tx.to.a.exampleaebcalreadyexisttxzd.txttmabcd.txttple.ecd.txtttple.e", "No")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.txt\u{e9}xamabcd.txttple.et", "No")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "\u{e9}xao.tx.to.\u{e9}xa\u{e9}xamalre\u{e9}xample.exeepl.e.emabxcd.txlttplme.ele.ee", "No")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e.to.xample.d.txttple.e", "No")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "o.tx...t.t.123.exe.t.x.to...to.to.", "No")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, ".ttherearemeorethan3digits1234567890inthisame.e.xe.hx.to.", "No")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "aabcalreadyexisttHleo.tx.tto.xzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.", "No")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, ".\u{e9}xo.tx...t.t.123examp12.exxaamplabcalreadyexisttxzd.txttle3.exele..exeo..to.to.ample.e", "No")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "\u{e9}xa.\u{e9}xample.bemaabxcd.txttple.e", "No")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "\u{e9}axamabo.tx..o.tx.aebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to.to.ecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.e", "No")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "\u{e9}mxa\u{e9}xample.emabxcd.txlttplme..exampmlee", "No")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "o.tx.to.examp", "No")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "\u{e9}xaemplee.exe", "No")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xample", "No")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, ".eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits123abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.67890inthisname.exe.x.to.xample", "No")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "\u{e9}xa\u{e9}xample.emabxcd.txlttplmme..exampm.exampmllee", "No")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "exaample", "No")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "oYo.t.to.exampleU", "No")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "o.tx...txisttxzd.txtt.to.to...to.to.", "No")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "abcd.txtt.ttherearemorettthan3digits1234567890inthisname.exe..exampmleo.", "No")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "alex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcdgits1234567890inthisnamoe.e.to.xampleameplere\u{e9}xample.exee", "No")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "\u{e9}.exxaamplabcalreadyexisttxzd.txttlo.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.ex.tx.to.aaebcalreaebca\u{e9}dsxaemple.exelreadytexitsttxzd.teabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtttmabcd.txttple.e", "No")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "o.tx...t.t.12ax\u{e9}axamabc.d.txttple.eebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtt3\u{e9}example..exeo..to..to.", "No")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "aebca\u{e9}dsxaemplei.exelreadytexisttxzd.tabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt", "No")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "\u{e9}xamab\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.dtxttple.ecd.txtttple.e", "No")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "djCJo.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.amplesWi", "No")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "CDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, ".ttherearemorethan3digits1234567890inthisnam.eo.tx..to.xxa.ttherearemorethan3digits12364567890inthisname.exe.x.to.amplee.exe.x.to.", "No")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "aebcalrea\u{e9}xamao.tx.to.\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.ebcd.txttple.edyexisttxzd.txtt", "No")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "abcd.txtt.t.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampletherearemorethan3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "o..tx...t.t.123example..exe\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.", "No")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "aelre\u{e9}xample.exee", "No")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "therearemoHlerethan3digits12to.tx...t.t.123example...exxaampleexeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe", "No")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "o.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to.", "No")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "o.tx.aebca\u{e9}dsxaemple.exeelreadiyexisttxzd.txtt.to.", "No")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "examplabo.tx...t.t.123.exeo..to.to.cd.t", "No")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "aebcalrea\u{e9}xamabcd.txttpo..tx...t.t.123example..exe\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.le.tt", "No")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "\u{e9}xa\u{e9}xampl.e.ebaebcalrea\u{e9}xamabcd.txttple.ttmacdplme.e", "No")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "therearaebcalrea\u{e9}xamabcd.txttpo..tx...t.t.123example..exe\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.le.ttemorethan3digits12345690inthisname.exe", "No")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, ".ttt.to.", "No")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.t\u{e9}xamabxcd.txttple.eidyexists.txz", "No")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, ".exampleeaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits12345678o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.90inthisname.exe.x.to.xample", "No")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, ".exampo.tx.aaebcalreadyexisttxzd.txtto.tx.aebca\u{e9}dsxaemple.exelreadyexisttxzd.txtt.to.abcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.to.le", "No")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, ".eo.tx..to.xxa.ttherearem3orethan3digits1234567890inthisname.exe.x.to.ample", "No")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "aeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtt", "No")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, ".ttt.talr.t.t.o.tx.tto.o.eeo.", "No")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "\u{e9}xam\u{e9}xample.exeple.le", "No")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, ".ttt.talr.t.t.o.tx.tto.o.e", "No")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "aebaebcalre.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xamplea\u{e9}xamabcd.txtple.ttca\u{e9}sxaemple.exelreadyexisttxzd.txtt", "No")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "exaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttaample", "No")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, ".eo.aebca\u{e9}dsxaemple.exelreadytexisttxzd.txtttx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample", "No")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\u{e9}xa\u{e9}xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "therearemoHlerethan3digits12to.tx...t.t.123example...exxaampleexeo..taebcal.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xamplereadyexisttxzd.txtto.345i67890inthisnhame.exe", "No")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "ulUJxJwo.tx..toYo.t.to.exampleUG.", "No")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "aelere\u{e9}example.exee", "No")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "RKYe", "No")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\u{e9}xa.\u{e9}xample.emabetxttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample", "No")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "C\u{e9}xam\u{e9}xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\u{e9}xal\u{e9}xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\u{e9}xa.\u{e9}xample.emabetxttbcd.txtt.CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\u{e9}xa\u{e9}xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample", "No")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "aebca\u{e9}xaempredadyexisttxzd.txtt", "No")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethaxn3\u{e9}xamabcd.txttpl.e.edi", "No")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemore.than3digits1234567890inthisname.e.to.xample", "No")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xampleo.tx.tto.", "No")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, ".exampleeaabcalreadyexistthan3drigits12345678o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.90inthisname.exe.x.to.xample", "No")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "\u{e9}xa\u{e9}xample.emabxcd.txlttplme..examptmlee", "No")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, ".exaebcalrea\u{e9}xamabcd.txttple.\u{e9}edyexisttxzd.txttampml", "No")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcpd.txttple.e", "No")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "C\u{e9}xam\u{e9}xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\u{e9}xal\u{e9}xample.aemabxcd.txt.etthereaeremorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "e.t.t.123.exeo..to.Q", "No")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "eemxaeemmple.", "No")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123exaxmple..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemore.than3digits1234567890inthisname.e.to.xample", "No")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "alreaebcalrea\u{e9}xamabcd..tbcd.txtt.ttherearemorethan3digits1234e567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "\u{e9}xaempC\u{e9}xam\u{e9}xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\u{e9}xal\u{e9}xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qlee.exe", "No")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "\u{e9}xao.tx.to.\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.eele.eee", "No")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "aebcalrea\u{e9}xamab.t.t.123.exeo..to.cd.txttple.\u{e9}edyexisttxzd.txtt", "No")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "aelre\u{e9}xam\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttpeemxaeemmple.le.ee.eple.exee", "No")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "\u{e9}xamabCDLe.t.t.123.exeo..to.abcd.txtt.t.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampletherearemorethan3digits1234567890inthisname.exe.x.to.Qxcd.txttple.e", "No")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "alreaebcttherearemorethan3digits12345678xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "QfZGFbPFj", "No")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "o.tx...txisttxzd.txtt.to.eto...to.to..txttple.e.e.xeo..to.to.cd.txtt", "No")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "\u{e9}xa.\u{e9}xaaebcalrea\u{e9}xamabcd.txttple.ttmple.emabxcd.txttple.e", "No")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, ".ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567890inthisnabcal\u{e9}xa123.exeemple.exereadyexisttxzd.txtt.to.", "No")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalrea\u{e9}xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e", "No")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "labcalreadyexisttxz\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.txttple.ed.txtt", "No")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "ex.eaabcalreadyexi.\u{e9}xo.tx...tp.3t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple", "No")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aeaebcalreadyexisttxzd.txttmabcd.txttple.ee.e", "No")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "bKdJbDq", "No")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "lHaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.l", "No")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, ".eo.tx..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ample", "No")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "\u{e9}xao.taebaebcalrea\u{e9}xamabcad.txttple.ttca\u{e9}sxaemple\u{e9}xa\u{e9}xample.emabxcd.txttple.eabo.tx...t.txtt.exelreadyexisttxzd.txttx.to.\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplme.eele.eee", "No")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "aebca\u{e9}xaemple.eexelreadyexist\u{e9}xa\u{e9}xample.emabxcd.tx.ttherearemorethan3digits1234567890inthisname.exe.x.to.lttplme.etxzd.txtt", "No")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "aebca\u{e9}xaebmple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exe.x.to.ampletxtt", "No")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "fAefFQan.ttherearemorethan3digits1234567890inthisname.exe.x.to.ZV", "No")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, ".eo.tx..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ampl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ee", "No")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, ".eo.tx..to.xxa.ttherearem3orethan3digits1234567890inthisname.exe.x.taabcalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.o.ample", "No")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.txttpleaebcalrea\u{e9}xamaabcalreadyexisttxzd.txttexisttxzd.txtt.e", "No")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "o.ttx.tto.", "No")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "\u{e9}x.tx.to.aaebcalreaebca\u{e9}dsxaemple.exelreadytexisttxzd.tabcal\u{e9}xa123.exeemp.le.exereadyexisttxzd.txtttmabcd.txttple.e", "No")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, ".eo.tx..to.xxa.ttherearemoretha3digits12364567890inthisname.exe.x.tao.ample", "No")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "ulUJxJwo.taebaebcalrea\u{e9}xamabcad.txttple.ttca\u{e9}sxaemple.exelreadyexisttxzd.txttx..toYo.t.to.exampleUG.", "No")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "\u{e9}xa\u{e9}xample.emabxcd.txttRKYe", "No")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "ulUJxJwo.tx..toYo.t.to.empl.", "No")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3dr4567890inthisn9ame.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\u{e9}xa\u{e9}xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q", "No")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, ".ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1230inthisname.exe.x.to.", "No")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "alre\u{e9}xamo.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.ple.ex\u{e9}e", "No")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "\u{e9}axamabc.txttple.e", "No")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "o.tx.to.ex.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\u{e9}xal\u{e9}xample.aemabxcd.txt.eample", "No")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "CDLe.t.t.123.exeo..\u{e9}xa.\u{e9}xample.emabxcd.txttple.etoQ", "No")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "o.tx..eaabcalreadyexo.tx...txisttxzd.txtt.to.eto...to.to..txttple.e.e.xeo..to.to.cd.txttisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to.", "No")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "\u{e9}xal\u{e9}xample.emabxcd.etxttplme.e", "No")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "o.tx...t.t.123examptle..exeo..to.oto.", "No")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplmaeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtte", "No")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalprea\u{e9}xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e.to.xample.d.txttple.e", "No")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "\u{e9}xa\u{e9}xample.emabxcd.txttRKYo.tx...t.t.123.exe.t.x.to...to.to.e", "No")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmtabcd.txttple.e", "No")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "aabcalreadyexistttxzd.txttbcd.txtt.tt\u{e9}xa.\u{e9}xample.bemabxcd.txttple.eherearemorethan3\u{e9}xamabcd.txttpl.e.edi", "No")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "\u{e9}xamab\u{e9}xa\u{e9}xampl.e.emabxcd.txlttplmaeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtte\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcdc.txttple.ecd.txtttple.e", "No")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "o.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890int\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcpd.txttple.ehisname.e.to.xample.t.to.example", "No")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "aebca\u{e9}xaebmple.exelreadyexisttxzd..e.t.t.123.exeo..to.Qrearemts1234567890inthisname.exe.x.to.ampletxtt", "No")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "o.aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple..tx...t..t.123example..exe\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.", "No")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "\u{e9}x.eo.aebca\u{e9}dsxaemple.exelreadytexisttxzd.txtttx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ampleal\u{e9}xample.emabxcd.etxttplme.e", "No")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "alre\u{e9}xamo.tx...t.t.123example..exeo..taebcalraebcalrea\u{e9}xamabcd.txttple.\u{e9}edyexisttxzd.txtteadyexisttxzd.txtto.ple.ex\u{e9}e", "No")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, ".\u{e9}xo.tx...t.t.123examp1a2.exxaamplabcalreadyexisttxzd.txttle3.exele..exeo..to.to.ample.e", "No")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "\u{e9}xtherearemorethan3digits1234567890inthisname.exeample.e", "No")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\u{e9}xa.\u{e9}xample.emabetxttbcd.txtt.CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\u{e9}dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\u{e9}xa\u{e9}xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qttherearalreadyexina1me.exe7.x.to.hisname.e.toxample", "No")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "\u{e9}xamab\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.dtxttple.ecd.txt\u{e9}ttple.e", "No")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "ex.eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemor12.exxaamplabcalreadyexisttxzd.txttle3.exeethan3digits1234567890inthisnamoe.e.to.xampleameple", "No")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "ulUJxJwo.tux..to.", "No")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "\u{e9}mxa\u{e9}xample.emabxcd..txlttplmxe..exampmlee", "No")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, ".ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567aebca\u{e9}xaemple.exelreadyexisttxzd.txtt890inthisname.exe.x.to.", "No")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, ".ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.", "No")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, ".eaabc.alreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890inthisname.exe.x.to.xample", "No")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "o..tx...t.t.123example..exe\u{e9}x.tx.to.aaxebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.", "No")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "\u{e9}mxa\u{e9}xample.emabxcd..txlttplmxe..exampxmlee", "No")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "o..tx.o..t.t.123example..exe\u{e9}x.tx.to.aaebcalroeadyexisttxzd.txttdmabcd.txttple.eo..to.to.", "No")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, ".eaabcalreadyexi.\u{e9}xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd...ttx.to.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample", "No")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "aebca\u{e9}xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisnam.ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits1234567890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.e.exe.x.to.ampletxtt", "No")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "o..tx.o..t.t.123example..exe\u{e9}x.tx.to.aaebcalroeadye\u{e9}xal\u{e9}xample.aemabxcd.txttplme.exidsttxzd.txttdmabcd.txttple.eo..to.to.", "No")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "alreaebcalrea\u{e9}xamabcd..tbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxtherearemorethan3digits1234567890inthisname.exettplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "\u{e9}axama..ttx.to.becd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.ce", "No")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "aeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exeadyexisttxzd.txtt", "No")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "therearemorethan3digit.exe", "Yes")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "ulUJxJwo.taebaebcalrea\u{e9}xamabcad.txttple.ttca\u{e9}sxaemple.abcal\u{e9}xaemple.exereadyexisttxzd.txttexelreadyexisttxzd.txttx..toYo.t.to.exampleUG.", "No")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "CDLe.Lt.t.123.exeo..to.Q", "No")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "aeaebca\u{e9}dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890intt", "No")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "therearemorethan3dampal.tx.to..re\u{e9}xample.exeeleigits1234567890inthisname.exe", "No")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexisttxztxttmabcd.txttple.exe.e", "No")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xample.txttadyexists.txz", "No")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "\u{e9}xa.\u{e9}xample.emabxcd.txttpl.e.e", "No")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "aabcalreadyexisttxzd.txttbcd.txtt.ttherearemHlHeoaebca\u{e9}xaempredadyexisttxzd.txttrethan3digits1234567890inthisn.", "No")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "fAefFQan.ttoherearemorethan3digi.ZV", "No")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, ".eaabcalreadyexisttxzd.txttbcd.txtt.tth12.exxaamplabcalreadyexisttxzd.txttle3.exeerearemorethan3digits123abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.67890inthisname.exe.x.to.xample", "No")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "\u{e9}xa\u{e9}xample.emabxcd.txlttplemme..exampm.exampmllee", "No")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, ".ttt.to", "No")
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, "o.ttxt.tto.", "No")
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, "aebca\u{e9}xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisnam.ttherearemorethan3di\u{e9}xa\u{e9}xample.emabxcd.txttple.egits12345HlHe67890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.e.exe.x.to.ampletxtt", "No")
    puts "ok 1008 HEP_OK_TOKEN"
    check(1009, ".\u{e9}xo.tx...tp.t.1223example..exeo..to.to.ample.e", "No")
    puts "ok 1009 HEP_OK_TOKEN"
    check(1010, "aabulUJxJwo.taebaebcalrea\u{e9}xamabcad.txttple.ttca\u{e9}sxaemple.abcal\u{e9}xaemple.exereadyexisttxzd.txttexelreadyexisttxzd.txttx..toYo.t.to.exampleUG.calreadyexisttHleoerearemorethan3digits1234567890inthisn.", "No")
    puts "ok 1010 HEP_OK_TOKEN"
    check(1011, ".eaabcalreadyexistttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.xe.x.to.xample", "No")
    puts "ok 1011 HEP_OK_TOKEN"
    check(1012, "\u{e9}xamabxcd.txtHleetple.e", "No")
    puts "ok 1012 HEP_OK_TOKEN"
    check(1013, "\u{e9}axamabecd.txttpl\u{e9}x.tx.to.aaebcalreadyexis.eo.tx\u{e9}xamabCDLe.t.t.123.exeo..to.Qxcd.taabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.ttple.e..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ampl\u{e9}x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eettxzd.txtetmabcd.txttple.ee.e", "No")
    puts "ok 1013 HEP_OK_TOKEN"
    check(1014, "C", "No")
    puts "ok 1014 HEP_OK_TOKEN"
    check(1015, "aebca\u{e9}xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exex.x.to.ampletxtt", "No")
    puts "ok 1015 HEP_OK_TOKEN"
    check(1016, "C\u{e9}xam\u{e9}xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\u{e9}xal\u{e9}xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.e\u{e9}axamabc.txttple.exampple.o..to.Q", "No")
    puts "ok 1016 HEP_OK_TOKEN"
    check(1017, "LyPW", "No")
    puts "ok 1017 HEP_OK_TOKEN"
    check(1018, "alreaebcalrea\u{e9}xamabcd..tbcd.txtt.ttherearemorethan3digits1234e567890inthisname.edxe.x.xampletxttplet.edyexisdttxmzd.txttadyexists.txz", "No")
    puts "ok 1018 HEP_OK_TOKEN"
    check(1019, "\u{e9}x.tx.to.aaebcalreaebca\u{e9}dsxaemple.exelreadytexisttxzd.tabcal\u{e9}xa123.exee.mple.exereadyexisttxzd.txtttmabcd.txttple.e", "No")
    puts "ok 1019 HEP_OK_TOKEN"
    check(1020, "alre\u{e9}xamo.tx...t.t.123example..e.xeo..taebcalereadyexisttxzd.txtto.ple.ex\u{e9}e", "No")
    puts "ok 1020 HEP_OK_TOKEN"
    check(1021, "\u{e9}xaempC\u{e9}xam\u{e9}xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\u{e9}xal\u{e9}xal\u{e9}xample.emabxcd.txttplme.e\u{e9}xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qlee.exe", "No")
    puts "ok 1021 HEP_OK_TOKEN"
    check(1022, "aabcabcd.txttalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.", "No")
    puts "ok 1022 HEP_OK_TOKEN"
    check(1023, ".eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890xample", "No")
    puts "ok 1023 HEP_OK_TOKEN"
    check(1024, "\u{e9}xa\u{e9}xlample.emabxcd.txlttplemme..exampm.exampmllee", "No")
    puts "ok 1024 HEP_OK_TOKEN"
    check(1025, "alreaebcalrxamabcd..eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz", "No")
    puts "ok 1025 HEP_OK_TOKEN"
    check(1026, "\u{c9}xample.txt", "No")
    puts "ok 1026 HEP_OK_TOKEN"
    check(1027, "\u{3a9}mega.exe", "No")
    puts "ok 1027 HEP_OK_TOKEN"
    check(1028, "\u{ff21}pple.dll", "No")
    puts "ok 1028 HEP_OK_TOKEN"
    check(1029, "a\u{661}\u{662}\u{663}\u{664}.txt", "Yes")
    puts "ok 1029 HEP_OK_TOKEN"
    check(1030, "file\u{967}\u{968}\u{969}\u{96a}.dll", "Yes")
    puts "ok 1030 HEP_OK_TOKEN"
    check(1031, "b\u{ff11}\u{ff12}\u{ff13}\u{ff14}.exe", "Yes")
    puts "ok 1031 HEP_OK_TOKEN"
    check(1032, "x123\u{664}.txt", "Yes")
    puts "ok 1032 HEP_OK_TOKEN"
  end
end
