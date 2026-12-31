require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, string, expected)
    got = flip_case(string)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "", "")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "Hello!", "hELLO!")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "These violent delights have violent ends", "tHESE VIOLENT DELIGHTS HAVE VIOLENT ENDS")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "123abc", "123ABC")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "Toggle Me", "tOGGLE mE")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "Flipping cases is so easy!", "fLIPPING CASES IS SO EASY!")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "Flipping Cases Is So Easy!", "fLIPPING cASES iS sO eASY!")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "Python Is Fun", "pYTHON iS fUN")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "toGGlE Me", "TOggLe mE")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "fLiP YOuR cAsE", "FlIp yoUr CaSe")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "1234", "1234")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "TOGGLE ME", "toggle me")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "toggle me", "TOGGLE ME")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "123toggle me4", "123TOGGLE ME4")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "Togg", "tOGG")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "totggle me", "TOTGGLE ME")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "tgoggle me", "TGOGGLE ME")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "PtoGGlE Meython Is Fun", "pTOggLe mEYTHON iS fUN")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "PtuoGGlE Meython Is Fun", "pTUOggLe mEYTHON iS fUN")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "togglTOGGLE MEe me", "TOGGLtoggle meE ME")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "Flipping Cases Is So Eassy!", "fLIPPING cASES iS sO eASSY!")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "1PtoGGlE Meython Is Fun234", "1pTOggLe mEYTHON iS fUN234")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "Fun", "fUN")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "12134", "12134")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "FunFlippi ng Cases Is So Easy!", "fUNfLIPPI NG cASES iS sO eASY!")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "12134TOGGLE ME", "12134toggle me")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "Toggle toggle meMe", "tOGGLE TOGGLE MEmE")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "1toggFlipping cases is so easy!le me2134TOGG", "1TOGGfLIPPING CASES IS SO EASY!LE ME2134togg")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "tltoGGlE Megoggle me", "TLTOggLe mEGOGGLE ME")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "toGGlE e", "TOggLe E")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "tltoGGlE Megoe me", "TLTOggLe mEGOE ME")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "nbfLDUjAi", "NBFlduJaI")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "toTOGGLE MEtggle me", "TOtoggle meTGGLE ME")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "PtoFlipping cases is so easy!GGlE Meython Is Fun", "pTOfLIPPING CASES IS SO EASY!ggLe mEYTHON iS fUN")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "1toggFlipping cases is sotoTOGGLE MEtggle me easy!le me2134TOGG", "1TOGGfLIPPING CASES IS SOTOtoggle meTGGLE ME EASY!LE ME2134togg")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "tgoggleFunFlippi ng Cases Is So Easy!me", "TGOGGLEfUNfLIPPI NG cASES iS sO eASY!ME")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "112134", "112134")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "FunFlippFlipping cases is so easy!i ng Cases Is So Easy!", "fUNfLIPPfLIPPING CASES IS SO EASY!I NG cASES iS sO eASY!")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "112111213434", "112111213434")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "1213112134abc", "1213112134ABC")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "1toggFlipping  cases is sotoTOGGLE MEtggle me easy!le me2134TOGG", "1TOGGfLIPPING  CASES IS SOTOtoggle meTGGLE ME EASY!LE ME2134togg")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "PtoGGlE Meython Isu Fun", "pTOggLe mEYTHON iSU fUN")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "PtuoGGlE Meytheon Is Fun", "pTUOggLe mEYTHEON iS fUN")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "etltoGGlE Megoe me", "ETLTOggLe mEGOE ME")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "togPtoGGlE Meython Isu Fungle me", "TOGpTOggLe mEYTHON iSU fUNGLE ME")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "tgotggle me", "TGOTGGLE ME")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "toTOGGLE ME112111213434tggle me", "TOtoggle me112111213434TGGLE ME")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "ToggMle Me", "tOGGmLE mE")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "togPtoGGlE Meython Isu Fungle me12134", "TOGpTOggLe mEYTHON iSU fUNGLE ME12134")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "gTogg", "GtOGG")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "toTe me", "TOtE ME")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "TOGtltoGGlE Megoggle meGLE ME", "togTLTOggLe mEGOGGLE MEgle me")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "1PtoGGlE Meython Is FunTOGGLE ME234", "1pTOggLe mEYTHON iS fUNtoggle me234")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "1toggFlipping  cases is soto TOGGLE MEtggle me easy!le me2134TOGG", "1TOGGfLIPPING  CASES IS SOTO toggle meTGGLE ME EASY!LE ME2134togg")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "PtoFlipping cases is so easy!hon Is Fun", "pTOfLIPPING CASES IS SO EASY!HON iS fUN")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "togPtoGGlE Meytho Fungle me", "TOGpTOggLe mEYTHO fUNGLE ME")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "1PtoGGlE Meython Is FutogPtoGGlE Meytho Fungle menTOGGLE ME234", "1pTOggLe mEYTHON iS fUTOGpTOggLe mEYTHO fUNGLE MENtoggle me234")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "JmWn", "jMwN")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "PtoFin", "pTOfIN")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "1toggFlipping  cases is sotoTOGGLE MEtgglePtoFlipping cases is so easy!hon Is Fun me easy!le me2134TOGgG", "1TOGGfLIPPING  CASES IS SOTOtoggle meTGGLEpTOfLIPPING CASES IS SO EASY!HON iS fUN ME EASY!LE ME2134togGg")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "1ptoggFlipping  cases is sotoTOGGLE MEtggle me easy!leme2134TOGG", "1PTOGGfLIPPING  CASES IS SOTOtoggle meTGGLE ME EASY!LEME2134togg")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "1PtoGGlE Meython IFun234", "1pTOggLe mEYTHON ifUN234")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "FunFlippFlipping cases is so easyTogg!i ng Cases Is So Easy!", "fUNfLIPPfLIPPING CASES IS SO EASYtOGG!I NG cASES iS sO eASY!")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "1ptoggFlipping  cases is soto1toggFlPtoGGlE Meython Is Funme2134TOGgGTOGGLE MEtggle me easy!leme2134TOGG", "1PTOGGfLIPPING  CASES IS SOTO1TOGGfLpTOggLe mEYTHON iS fUNME2134togGgtoggle meTGGLE ME EASY!LEME2134togg")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "1PtoGFunFlippFlipping cases is so easy!i ng Cases Is So Easy!GlE Meython Is Fun234", "1pTOgfUNfLIPPfLIPPING CASES IS SO EASY!I NG cASES iS sO eASY!gLe mEYTHON iS fUN234")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "tgotgge me", "TGOTGGE ME")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "Fu123abcn", "fU123ABCN")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "1PtoGGlE Meython IFlipping Cases Is So Eassy!Fun234", "1pTOggLe mEYTHON ifLIPPING cASES iS sO eASSY!fUN234")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "PtoGGlE Meython I su Fun", "pTOggLe mEYTHON i SU fUN")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "1PtoGGlE Meython IFun23toggle me4", "1pTOggLe mEYTHON ifUN23TOGGLE ME4")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "gToggg", "GtOGGG")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "tgotggFlipping Cases Is So Easy!e me", "TGOTGGfLIPPING cASES iS sO eASY!E ME")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "TOGGGLE ME", "togggle me")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "FunFlippFlipping casetgotggFlipping Cases Is So Easy!e mes is so easy!i ng Cases Is So Easy!", "fUNfLIPPfLIPPING CASETGOTGGfLIPPING cASES iS sO eASY!E MES IS SO EASY!I NG cASES iS sO eASY!")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "1PtoGGlE Meytlhon Is FunTOGGLE ME234", "1pTOggLe mEYTLHON iS fUNtoggle me234")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "totggleme", "TOTGGLEME")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "toTToggle toggle meMeOGGLE MEtgggle me", "TOttOGGLE TOGGLE MEmEoggle meTGGGLE ME")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "12toTToggle toggle meMeOGGLE MEtgggle me134", "12TOttOGGLE TOGGLE MEmEoggle meTGGGLE ME134")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "PtoFlipping cases is so easy!hon Isun", "pTOfLIPPING CASES IS SO EASY!HON iSUN")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "oTog1PtoGGlE Meython IFun23toggle me4g", "OtOG1pTOggLe mEYTHON ifUN23TOGGLE ME4G")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "togge me", "TOGGE ME")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "sFunFlippinbfLDUjAi ng Cases Is So Easy!", "SfUNfLIPPINBFlduJaI NG cASES iS sO eASY!")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "Python Iss Fun", "pYTHON iSS fUN")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "ttotggl", "TTOTGGL")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "tolGGlE Me", "TOLggLe mE")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "etoltoGGlgE lMegoe me", "ETOLTOggLGe LmEGOE ME")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "1PtoGGlE Meython Is Futog123abcPtoGGlE Meytho Fungle menTOGGLE ME234", "1pTOggLe mEYTHON iS fUTOG123ABCpTOggLe mEYTHO fUNGLE MENtoggle me234")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "1toggFlipping  cases is sotoTOGGLE MEtgglePtoFlicpping cases is so easy!hon Is Fun me easy!le me2134TOGgG", "1TOGGfLIPPING  CASES IS SOTOtoggle meTGGLEpTOfLICPPING CASES IS SO EASY!HON iS fUN ME EASY!LE ME2134togGg")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "1PtoGGlE Me34", "1pTOggLe mE34")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "1ptoggFlipping  cases is sotoTOGGLE MEtggle me easy!leme211toggFlipping cases is so easy!le me2134TOGG34TOGG", "1PTOGGfLIPPING  CASES IS SOTOtoggle meTGGLE ME EASY!LEME211TOGGfLIPPING CASES IS SO EASY!LE ME2134togg34togg")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "FunFlippi ng Cases Is So Ea1toggFlipping cases is sotoTOGGLE MEtggle me easy!le me2134TOGGsy!", "fUNfLIPPI NG cASES iS sO eA1TOGGfLIPPING CASES IS SOTOtoggle meTGGLE ME EASY!LE ME2134toggSY!")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "qJzU", "QjZu")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "ggleme", "GGLEME")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "etoltoGGgE lMegoe me", "ETOLTOggGe LmEGOE ME")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "tltoGGlE Megoggle mEe", "TLTOggLe mEGOGGLE MeE")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "1PtoGGlE Meython IFlipping Cases Is So Eassy!Fun2qJzU34", "1pTOggLe mEYTHON ifLIPPING cASES iS sO eASSY!fUN2QjZu34")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "Python hIs Fun", "pYTHON HiS fUN")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "1121PtoGGlE4", "1121pTOggLe4")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "TogMle Me", "tOGmLE mE")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "Fu121ptoggFlipping  cases is sotoTOGGLE MEtggle me easy!leme2134TOGG3abcn", "fU121PTOGGfLIPPING  CASES IS SOTOtoggle meTGGLE ME EASY!LEME2134togg3ABCN")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "FunFlippFlipping cases is so easy!i  Cases Is So Easy!", "fUNfLIPPfLIPPING CASES IS SO EASY!I  cASES iS sO eASY!")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "ttotgtoGGlE Megl", "TTOTGTOggLe mEGL")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "PythoPtoGGlE Meython I su Funn Iss Fun", "pYTHOpTOggLe mEYTHON i SU fUNN iSS fUN")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "1234567890", "1234567890")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "The Quick Brown FOX JUMPS Over the lazy dog", "tHE qUICK bROWN fox jumps oVER THE LAZY DOG")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "tHe quIck bROwn fOX jUMPed over the LAZY DOG", "ThE QUiCK BroWN Fox JumpED OVER THE lazy dog")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "tHe quIck bROwn fOX  DOG", "ThE QUiCK BroWN Fox  dog")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "Quick", "qUICK")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "\u{443}\u{43a}\u{440}\u{430}\u{43b}", "\u{423}\u{41a}\u{420}\u{410}\u{41b}")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}", "\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quick", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUICK")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "tHe quIck bROwn fOX  DO\u{41a}\u{43b}\u{430}\u{440}\u{430}", "ThE QUiCK BroWN Fox  do\u{43a}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "tHe quIck bROwn fOX jUMPed over the ULAZY DOG", "ThE QUiCK BroWN Fox JumpED OVER THE ulazy dog")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "tHe quIck bROwn fOOX  DOG", "ThE QUiCK BroWN Foox  dog")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "1234656890", "1234656890")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "1portugu\u{e9}s?234567890", "1PORTUGU\u{c9}S?234567890")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "\u{3ba}\u{3b1}\u{3b3}\u{1f7c}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{39a}\u{391}\u{393}\u{1ffa}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "The Quick Brown FOX JUMPS Over ttHe quIck bROwn fOX jUMPed over the LAZY DOGe lazy dog", "tHE qUICK bROWN fox jumps oVER TThE QUiCK BroWN Fox JumpED OVER THE lazy dogE LAZY DOG")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{43b}\u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b} \u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{41b}\u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b} \u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "DOGe", "dogE")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "jUMPed", "JumpED")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "\u{443}Quick", "\u{423}qUICK")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "jUMePPed", "JumEppED")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "\u{41a}", "\u{43a}")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "jUeMePP", "JuEmEpp")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "tHe qILAZY\u{442}DOG", "ThE Qilazy\u{422}dog")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Qu\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}ck", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qU\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}CK")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "\u{41a}\u{430}\u{440}\u{43b}\u{430}", "\u{43a}\u{410}\u{420}\u{41b}\u{410}")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "\u{98f}\u{995}\u{99f}\u{9bf}", "\u{98f}\u{995}\u{99f}\u{9bf}")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "\u{41a}\u{430}\u{440}\u{43b}\u{430}fOOX", "\u{43a}\u{410}\u{420}\u{41b}\u{410}Foox")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "ABCDEFGHIJKLMNOPQRSTUVWtheXYZabcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwTHExyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "\u{3bc}\u{3c7}\u{1fc3}", "\u{39c}\u{3a7}\u{397}\u{399}")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "tHe q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}uIck bROwn fOX jUMPed over the LAZY DOG", "ThE Q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}UiCK BroWN Fox JumpED OVER THE lazy dog")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "espa\u{f1}ol?", "ESPA\u{d1}OL?")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "AaBbccDEfFgHiIjJKkLMmnnoOPtpqQrRSstTuUVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} LAZY\u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} lazy\u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "\u{41a}\u{430}\u{440} \u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420} \u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "e?spa\u{f1}ol?", "E?SPA\u{d1}OL?")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{dc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{fc}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{440}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{420}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "The Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "\u{443}\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}", "\u{423}\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "\u{ef}\u{ee}\u{c1}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{e1}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{430}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{410}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "AaBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "\u{41a}\u{430}\u{440}\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "S\u{ed},", "s\u{cd},")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic", "PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "ABCDzEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrsz", "abcdZefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSZ")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "The Quick BrTheown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "sKawvm", "SkAWVM")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "\u{41a}\u{430}\u{440}\u{43b}", "\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "\u{99c}\u{98f}\u{99f}\u{9bf}", "\u{99c}\u{98f}\u{99f}\u{9bf}")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "\u{ef}\u{ee}\u{c1}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}\u{c0}\u{e1}\u{c1}\u{e9}\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{e1}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}\u{e0}\u{c1}\u{e1}\u{c9}\u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "tHe qu bROwn fOX  DOG", "ThE QU BroWN Fox  dog")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4}", "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4}")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "\u{bf}Habla", "\u{bf}hABLA")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "1po\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890", "1PO\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "12\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{430}34567890", "12\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{410}34567890")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "ABCDzEFGHIJKLMNOPQRklmnopqrsz", "abcdZefghijklmnopqrKLMNOPQRSZ")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "S\u{ed}S,", "s\u{cd}s,")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "12\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{430}434567890", "12\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{410}434567890")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.The Quick Brown FOX JUMPS Over the lazy dog\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.tHE qUICK bROWN fox jumps oVER THE LAZY DOG\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "\u{43a}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{41a}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "\u{41a}\u{430}", "\u{43a}\u{410}")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "\u{41a}\u{430}\u{440}\u{43b}qILAZYno.\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b}QilazyNO.\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{43b}\u{430} \u{43a}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{41b}\u{410} \u{41a}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "\u{41a}\u{41a}\u{430}\u{440}\u{43b}", "\u{43a}\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "espa\u{f1}oll?", "ESPA\u{d1}OLL?")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "espa\u{f1}ol\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic?", "ESPA\u{d1}OL\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC?")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443}lazy\u{43b}\u{430}\u{440}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423}LAZY\u{41b}\u{410}\u{420}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "Brown", "bROWN")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}JUMPS\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}jumps\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "\u{443}lazy\u{43b}\u{430}\u{440}\u{430}", "\u{423}LAZY\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "dotHe", "DOThE")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "\u{41a}e\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.The Quick Brown FOX JUMPS Over the lazy dog\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}E\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.tHE qUICK bROWN fox jumps oVER THE LAZY DOG\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "jUeMeP\u{98f}\u{99f}\u{9bf}PP", "JuEmEp\u{98f}\u{99f}\u{9bf}pp")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "\u{442}\u{43a}\u{440}\u{43d}\u{435}\u{442}", "\u{422}\u{41a}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "tHe jUeMePPquIcIk bROwn fOX  DO\u{41a}\u{43b}\u{430}\u{440}\u{430}", "ThE JuEmEppQUiCiK BroWN Fox  do\u{43a}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm", "SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "KX", "kx")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "\u{41a}\u{43b}\u{430}\u{440}\u{430}\u{430}", "\u{43a}\u{41b}\u{410}\u{420}\u{410}\u{410}")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}", "\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "12340656890", "12340656890")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "esquIckpa\u{f1}ol?", "ESQUiCKPA\u{d1}OL?")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "ABCDzEFGHIJKOPQRSTUVWXYZabcdefghijklmnopqrsz", "abcdZefghijkopqrstuvwxyzABCDEFGHIJKLMNOPQRSZ")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "\u{443}\u{43a}lazy\u{440}\u{430}\u{43b}", "\u{423}\u{41a}LAZY\u{420}\u{410}\u{41b}")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3ba}\u{3b1}\u{3b3}\u{1f7c}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{39a}\u{391}\u{393}\u{1ffa}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}1234567890\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{41a}\u{430}\u{430}\u{440}\u{43b}\u{430}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}1234567890\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{43a}\u{410}\u{410}\u{420}\u{41b}\u{410}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "\u{ef}\u{ee}\u{c1}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}\u{c0}\u{e1}\u{c1}\u{e9}\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{ee}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{e1}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}\u{e0}\u{c1}\u{e1}\u{c9}\u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{ce}\u{f9}\u{dc}\u{fc}")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "tHe qu bROwn fOX f DOG", "ThE QU BroWN Fox F dog")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poc\u{98f}\u{99f}\u{9bf}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POC\u{98f}\u{99f}\u{9bf}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "\u{443}Qu\u{443}ick", "\u{423}qU\u{423}ICK")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "The Quick BrTheown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9ae}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9ae}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{442}\u{43b}\u{43b}\u{44b}, \u{430}\u{440} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{422}\u{41b}\u{41b}\u{42b}, \u{410}\u{420} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "usted", "USTED")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "N\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3c1}\u{3b1}\u{3c4}ABCDEFGHIJKLMNOPCQRSTUVWXYZabcdefghijklmnopqrstuvwxyz\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "n\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{3a1}\u{391}\u{3a4}abcdefghijklmnopcqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "\u{3c1}\u{3b1}\u{3c4}ABCDEFGHIJKLMNOPCQRSTUVWXYZabcdefghijklmnopqrstuvwxyz\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{3a1}\u{391}\u{3a4}abcdefghijklmnopcqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "ULAZY", "ulazy")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "e?spa\u{f1}ol?\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "E?SPA\u{d1}OL?\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890", "1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "\u{443}\u{43a}\u{440}\u{440}\u{430}\u{43b}", "\u{423}\u{41a}\u{420}\u{420}\u{410}\u{41b}")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}", "E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "\u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b},", "\u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b},")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "\u{443}\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}", "\u{423}\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ",\u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b},", ",\u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b},")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "nl", "NL")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "\u{443}\u{43a}\u{440}\u{443}\u{440}\u{430}\u{43b}", "\u{423}\u{41a}\u{420}\u{423}\u{420}\u{410}\u{41b}")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "\u{41a}\u{41a}\u{43b}", "\u{43a}\u{43a}\u{41b}")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "\u{41a}\u{430}\u{440}", "\u{43a}\u{410}\u{420}")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{995}\u{41a}\u{41a}\u{43b}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{995}\u{43a}\u{43a}\u{41b}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "\u{443}\u{43a}lazy\u{440}\u{430}\u{43b}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{423}\u{41a}LAZY\u{420}\u{410}\u{41b}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "ULAbROwnZY", "ulaBroWNzy")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "\u{41a}\u{41a}\u{41a}\u{43b}", "\u{43a}\u{43a}\u{43a}\u{41b}")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "12\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}\u{443}\u{430}345\u{443}Quick67890", "12\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}\u{423}\u{410}345\u{423}qUICK67890")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "sKa\u{98f}\u{99f}tHe jUeMePPquIcIk bROwn fOX  DO\u{41a}\u{43b}\u{430}\u{440}\u{430}\u{9bf}", "SkA\u{98f}\u{99f}ThE JuEmEppQUiCiK BroWN Fox  do\u{43a}\u{41b}\u{410}\u{420}\u{410}\u{9bf}")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "ABCDzEFGHIJKOPQRSTUVWXYZabcdqefghijklmnopqrsz", "abcdZefghijkopqrstuvwxyzABCDQEFGHIJKLMNOPQRSZ")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "12\u{443}\u{43a}\u{440}\u{430}2\u{430}\u{43b}\u{443}\u{430}434567890", "12\u{423}\u{41a}\u{420}\u{410}2\u{410}\u{41b}\u{423}\u{410}434567890")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "ABCDzE\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}FGHIJKLMNOPQRklmnopqrsz", "abcdZe\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}fghijklmnopqrKLMNOPQRSZ")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "\u{41a}\u{430}\u{440}\u{41a}\u{430}\u{43b} \u{443}tHe quIck bROwn fOX jUMPed over the LAZY DOG\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{43a}\u{410}\u{41b} \u{423}ThE QUiCK BroWN Fox JumpED OVER THE lazy dog\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "portugu\u{e9}s?", "PORTUGU\u{c9}S?")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "\u{41a}\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "\u{43a}\u{43e}\u{440}\u{430}\u{442}\u{43b}\u{43b}\u{44b},", "\u{41a}\u{41e}\u{420}\u{410}\u{422}\u{41b}\u{41b}\u{42b},")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "The", "tHE")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oc.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OC.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "DON\u{e3}o,Ge", "don\u{c3}O,gE")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "AapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz", "aAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "ABCDEFGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "abcdefghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "\u{3ba}\u{3b1}\u{3b3}\u{1f7c}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{39a}\u{391}\u{393}\u{1ffa}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "\u{41a}\u{43b}\u{430}\u{440}\u{44b}", "\u{43a}\u{41b}\u{410}\u{420}\u{42b}")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "JUMPS", "jumps")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "Brown\u{41a}e\u{430}\u{440}\u{43b}", "bROWN\u{43a}E\u{410}\u{420}\u{41b}")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "\u{443}\u{43a}\u{440}\u{430}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{435}\u{442}\u{430}", "\u{423}\u{41a}\u{420}\u{410}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{415}\u{422}\u{410}")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "realmente", "REALMENTE")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "JUMP\u{3bc}\u{3c7}\u{1fc3}S", "jump\u{39c}\u{3a7}\u{397}\u{399}s")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "Qui\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}ck", "qUI\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}CK")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "\u{41a}OX", "\u{43a}ox")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "\u{98f}\u{995}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf}", "\u{98f}\u{995}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf}")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "lazy", "LAZY")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}\u{430} \u{43a}\u{43b}poco.\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}\u{410} \u{41a}\u{41b}POCO.\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{443}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}HeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{423}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}TtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}hEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "esckpa\u{f1}ol?", "ESCKPA\u{d1}OL?")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "tHe jUeMePP\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{43b}\u{430}\u{440}\u{430}", "ThE JuEmEpp\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?2345678\u{430}90", "1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?2345678\u{410}90")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "\u{41a}\u{430}\u{440}\u{43b} \u{43b}\u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{440}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b} \u{41b}\u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{420}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "qILAZY\u{442}DOOG", "Qilazy\u{422}doog")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "\u{43a}\u{43e}\u{995}\u{41a}\u{41a}\u{43b}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{41a}\u{41e}\u{995}\u{43a}\u{43a}\u{41b}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "jUeMe\u{98f}\u{99f}\u{9bf}PP", "JuEmE\u{98f}\u{99f}\u{9bf}pp")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{f1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{d1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "\u{43a}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.The Quick Brown FOX JUMPS Over the lazy dog\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{41a}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.tHE qUICK bROWN fox jumps oVER THE LAZY DOG\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm", "\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "\u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "AaBbccDEfFgHiIjJKkLMmnnoOPtpqQrRSstTuUVvwWsKa\u{98f}\u{99f}\u{9bf}XxyYZz", "aAbBCCdeFfGhIiJjkKlmMNNOopTPQqRrsSTtUuvVWwSkA\u{98f}\u{99f}\u{9bf}xXYyzZ")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "\u{41a}\u{430}\u{440} \u{43b}qI1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890LA\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420} \u{41b}Qi1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890la\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "esquILAZY\u{41a}\u{430}\u{440}\u{43b}\u{430}ckpa\u{f1}ol?", "ESQUilazy\u{43a}\u{410}\u{420}\u{41b}\u{410}CKPA\u{d1}OL?")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b}  \u{43a}\u{43e}\u{440}\u{430}\u{442}\u{43b}\u{43b}\u{44b}, \u{430}\u{440} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b}  \u{41a}\u{41e}\u{420}\u{410}\u{422}\u{41b}\u{41b}\u{42b}, \u{410}\u{420} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{9cd}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{9cd}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Qu", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qU")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "tHe quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz bROwn fOX f DOG", "ThE QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ BroWN Fox F dog")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "\u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b7}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{397}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz", "QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.", "\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "AaBbThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}ccDkEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "aAbBtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}CCdKeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "\u{41a}\u{41a}\u{430}\u{440}\u{43b}DOGe", "\u{43a}\u{43a}\u{410}\u{420}\u{41b}dogE")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "\u{98f}tHe quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz bROwn fOX f DOG\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}ThE QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ BroWN Fox F dog\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "gXGi\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}UdHu", "GxgI\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}uDhU")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "\u{443}\u{43a}lazy\u{440}\u{430}\u{43b}\u{41a}\u{430}\u{440}\u{43b}", "\u{423}\u{41a}LAZY\u{420}\u{410}\u{41b}\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "10234567890", "10234567890")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "Bnrown", "bNROWN")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "ly", "LY")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{430}\u{440}", "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{410}\u{420}")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "UJPUMPS", "ujpumps")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "612340656890", "612340656890")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.The Quick Brown FOX JUMPS Over the lazy dog\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.tHE qUICK bROWN fox jumps oVER THE LAZY DOG\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "fOOX", "Foox")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{435}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} LAZY\u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{415}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} lazy\u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rsz", "abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZ")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "AaBbccDEfFgHiIjJfrRSstTuUVvwWXxyYZz", "aAbBCCdeFfGhIiJjFRrsSTtUuvVWwxXYyzZ")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "ABCDEFGHIJnKLMNOPQRSTUVWXYZabcdefguhijklmnopqrstuvwxyz", "abcdefghijNklmnopqrstuvwxyzABCDEFGUHIJKLMNOPQRSTUVWXYZ")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "\u{443}\u{43a}\u{440}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{43b}", "\u{423}\u{41a}\u{420}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{41b}")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "Qui\u{443}cck", "qUI\u{423}CCK")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{f1}\u{e0}\u{ef}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{d1}\u{c0}\u{cf}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{430}\u{440}\u{43b}\u{430} \u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{410}\u{420}\u{41b}\u{410} \u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "\u{43a}\u{43e}\u{440}\u{440}\u{430}\u{43b}\u{43b}\u{44b},", "\u{41a}\u{41e}\u{420}\u{420}\u{410}\u{41b}\u{41b}\u{42b},")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "\u{41a}\u{430}\u{440}\u{41a}\u{430}\u{43b}", "\u{43a}\u{410}\u{420}\u{43a}\u{410}\u{41b}")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}un\u{3bc}\u{3b1}1234656890\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}UN\u{39c}\u{391}1234656890\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "\u{440}\u{41a}\u{430}\u{41a}\u{440}", "\u{420}\u{43a}\u{410}\u{43a}\u{420}")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}UdHu", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}uDhU")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "\u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "1234\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.6562890", "1234\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.6562890")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}un\u{3bc}\u{3b1}12346568290\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}UN\u{39c}\u{391}12346568290\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "esquIL\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}AZY\u{41a}\u{430}\u{440}\u{43b}\u{430}ckpa\u{f1}ol?", "ESQUil\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}azy\u{43a}\u{410}\u{420}\u{41b}\u{410}CKPA\u{d1}OL?")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "\u{41a}\u{440}\u{44b}\u{443}\u{43a}\u{440}\u{440}\u{430}\u{43b}", "\u{43a}\u{420}\u{42b}\u{423}\u{41a}\u{420}\u{420}\u{410}\u{41b}")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "e?spa\u{f1}ol?\u{41a}ULAbROwnZY\u{430}\u{435}\u{442}", "E?SPA\u{d1}OL?\u{43a}ulaBroWNzy\u{410}\u{415}\u{422}")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "e?spa\u{f1}ol?\u{41a}ULAbROwnZY\u{430}\u{435}", "E?SPA\u{d1}OL?\u{43a}ulaBroWNzy\u{410}\u{415}")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rsz", "abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZ")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{43a}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{41a}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "\u{9cd}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{9cd}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "tHe quIck bROwn fN\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3c1}\u{3b1}\u{3c4}ABCDEFGHIJKLMNOPCQRSTUVWXYZabcdefghijklmnopqrstuvwxyz\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}OX  DOG", "ThE QUiCK BroWN Fn\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{3a1}\u{391}\u{3a4}abcdefghijklmnopcqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\u{388}\u{39f}\u{39c}\u{391}\u{399}ox  dog")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf}", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf}")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "FOX", "fox")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "reamlmente", "REAMLMENTE")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "jUeM\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}ePP", "JuEm\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}Epp")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "dog\u{98f}\u{98f}\u{99f}\u{9bf}", "DOG\u{98f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "\u{3ba}\u{3b1}\u{3b3}\u{1f7c}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?2345678\u{430}90\u{43d}2\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{39a}\u{391}\u{393}\u{1ffa}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?2345678\u{410}90\u{41d}2\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{443}\u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{423}\u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd} \u{9b0}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "tHe quIck \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}QuickbROwn fOX  DOG", "ThE QUiCK \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUICKBroWN Fox  dog")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "BroS\u{ed}S,n", "bROs\u{cd}s,N")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "The Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}  \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}  \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "KXX", "kxx")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}AapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}aAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "reamlmen\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "REAMLMEN\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "BnroABCDzEFGHIJKLMNOPQRklmstTuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rszwn", "bNROabcdZefghijklmnopqrKLMSTtUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZWN")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "12\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{443}\u{430}345\u{443}Quick67890", "12\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{423}\u{410}345\u{423}qUICK67890")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Qu\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{443}\u{435}\u{442}ck", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qU\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{423}\u{415}\u{422}CK")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "jUeM\u{41a}\u{430}\u{440}\u{43b}dog\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}ePP", "JuEm\u{43a}\u{410}\u{420}\u{41b}DOG\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}Epp")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "\u{443}\u{43a}\u{440}\u{430}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{98f}\u{99f}\u{9bf}", "\u{423}\u{41a}\u{420}\u{410}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{98f}\u{99f}\u{9bf}")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "\u{41a}\u{430}\u{440} \u{43b}qI1\u{43a}p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890\u{440}LA\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420} \u{41b}Qi1\u{41a}P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890\u{420}la\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}un\u{3bc}\u{3b1}12346568904\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}UN\u{39c}\u{391}12346568904\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "\u{443}\u{43a}lazy\u{440}\u{430}\u{430}\u{43b}", "\u{423}\u{41a}LAZY\u{420}\u{410}\u{410}\u{41b}")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{440}e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{420}E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "ThTe", "tHtE")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "\u{1f15}\u{3bb}\u{3b5} \u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}un\u{3bc}\u{3b1}12346568904\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395} \u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}UN\u{39c}\u{391}12346568904\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{440}\u{430}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{420}\u{410}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{f1}\u{e0}\u{ef}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{430}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{d1}\u{c0}\u{cf}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{410}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "BrTheown", "bRtHEOWN")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{f1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c0}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{f2}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{d1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e0}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{d2}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "DOG\u{43b}\u{430}\u{440}\u{430}e", "dog\u{41b}\u{410}\u{420}\u{410}E")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "\u{41a}\u{430}\u{440}\u{43b}\u{430}\u{44b}", "\u{43a}\u{410}\u{420}\u{41b}\u{410}\u{42b}")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3ba}\u{3b1}\u{3b3}\u{1f7c}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{39a}\u{391}\u{393}\u{1ffa}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "DOGe\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{1fc3}", "dogE\u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{397}\u{399}")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "Qui\u{430}\u{430}\u{43b}\u{430}ck", "qUI\u{410}\u{410}\u{41b}\u{410}CK")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "Thewn FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHEWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "tHe quIck bROwn fOX  DO\u{41a}\u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b7}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{43b}\u{430}\u{440}\u{430}", "ThE QUiCK BroWN Fox  do\u{43a}\u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{397}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "esquILAZY\u{41a}\u{430}\u{440}\u{43b}\u{430}ck?", "ESQUilazy\u{43a}\u{410}\u{420}\u{41b}\u{410}CK?")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijkClmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKcLMNOPQRSTUVWXYZ")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "llsKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm", "LLSkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "\u{98f}the\u{995}\u{99f}\u{9bf}\u{9bf}", "\u{98f}THE\u{995}\u{99f}\u{9bf}\u{9bf}")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "\u{41a}\u{440}\u{44b}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic", "\u{43a}\u{420}\u{42b}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{1fc3}", "\u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{397}\u{399}")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "re\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} ", "RE\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} ")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "tHe quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUVvwWXxyYZz bROwn fOX f RDOG", "ThE QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuvVWwxXYyzZ BroWN Fox F rdog")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "espa\u{f1}\u{f1}ol?", "ESPA\u{d1}\u{d1}OL?")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "\u{443}\u{443}\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}", "\u{423}\u{423}\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "esckpa\u{f1}ol?e?spa\u{f1}ol?\u{41a}ULAbROwnZY\u{430}\u{435}", "ESCKPA\u{d1}OL?E?SPA\u{d1}OL?\u{43a}ulaBroWNzy\u{410}\u{415}")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "The Quick Brown FOX \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}JUMPS Over the lazy dog", "tHE qUICK bROWN fox \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}jumps oVER THE LAZY DOG")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9b9}\u{9a4}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9b9}\u{9a4}\u{9b0}")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "\u{995}p\u{9ae}o", "\u{995}P\u{9ae}O")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "\u{995}po\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{bf}Hablaco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{995}PO\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{bf}hABLACO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "jUeM\u{41a}\u{430}\u{440}\u{43b}", "JuEm\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "ABCDEFAaBbThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}ccDkEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZzGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "abcdefaAbBtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}CCdKeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "N\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "n\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "ABCDEFGHIJnKLMNOPQRSTUVWXYZabcdefg\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}hijklmnopqrstuvwxyz", "abcdefghijNklmnopqrstuvwxyzABCDEFG\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}HIJKLMNOPQRSTUVWXYZ")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "RDOG", "rdog")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}The Quick Brown FOX \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}JUMPS Over the lazy dog\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}tHE qUICK bROWN fox \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}jumps oVER THE LAZY DOG\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "The Qu\u{43b}\u{430}ick Brown FOX JUMPS Over ttHe quIck bROwn fOX jUMPed over the LAZY DOGe lazy dog", "tHE qU\u{41b}\u{410}ICK bROWN fox jumps oVER TThE QUiCK BroWN Fox JumpED OVER THE lazy dogE LAZY DOG")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "N\u{e3}o,", "n\u{c3}O,")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "sKa\u{98f}\u{99f}tHe", "SkA\u{98f}\u{99f}ThE")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "\u{98f}\u{995}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf}", "\u{98f}\u{995}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf}")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "1port\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}ugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0", "1PORT\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}UGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "\u{443}\u{443}\u{43a}\u{440}\u{43b}\u{43b}", "\u{423}\u{423}\u{41a}\u{420}\u{41b}\u{41b}")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "tHe jUeMePP\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{98f}\u{99f}\u{443}Qu\u{443}ick\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}ABCDEFGHIJnKLMNOPQRSTUVWXYZabcdefg\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}hijklmnopqrstuvwxyz \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{43b}\u{430}\u{440}\u{430}", "ThE JuEmEpp\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{98f}\u{99f}\u{423}qU\u{423}ICK\u{9bf} \u{98f}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}abcdefghijNklmnopqrstuvwxyzABCDEFG\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}HIJKLMNOPQRSTUVWXYZ \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "portugu\u{e9}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{43b}\u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b} \u{430}\u{440}\u{43d}\u{435}\u{442}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic", "PORTUGU\u{c9}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{41b}\u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b} \u{410}\u{420}\u{41d}\u{415}\u{422}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "\u{430}\u{440}\u{43d}\u{435}\u{442}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{430}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}Quic", "\u{410}\u{420}\u{41d}\u{415}\u{422}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{410}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}qUIC")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "ABCDzE\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}FGHIJKLMNOPQRklmnopqrsztugu\u{e9}s?234567890", "abcdZe\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}fghijklmnopqrKLMNOPQRSZTUGU\u{c9}S?234567890")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "DO\u{41a}\u{43b}\u{430}\u{440}\u{430}\u{9bf}", "do\u{43a}\u{41b}\u{410}\u{420}\u{410}\u{9bf}")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "\u{430}\u{440}", "\u{410}\u{420}")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "The Quick BrTheown FOX JUMP\u{3bc}1porvtugu\u{9bf}\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORVTUGU\u{9bf}\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "\u{43a}\u{43e}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b},", "\u{41a}\u{41e}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b},")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "ABCDEFGHIJnKLMNOPQRS\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{dc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}TUVWXYZabcdefguhijklmnopqrstuvwxyz", "abcdefghijNklmnopqrs\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{fc}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}tuvwxyzABCDEFGUHIJKLMNOPQRSTUVWXYZ")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "Qui\u{430}\u{430}\u{43b}\u{430}\u{430}ck", "qUI\u{410}\u{410}\u{41b}\u{410}\u{410}CK")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "ABCDEFGHIJKLMNOPQRSTUVWXYZallsKa\u{98f}\u{99f}\u{9bf}bcdefghijklmnopq\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}rstuvwxyz", "abcdefghijklmnopqrstuvwxyzALLSkA\u{98f}\u{99f}\u{9bf}BCDEFGHIJKLMNOPQ\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}RSTUVWXYZ")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "DOGe\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{1fc3}", "dogE\u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{391}\u{3a4}\u{388}\u{39f}\u{39f}\u{39c}\u{391}\u{399}\u{397}\u{399}")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "\u{41a}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}AZY\u{41a}\u{430}\u{440}\u{43b}\u{430}ckpa\u{f1}ol?", "\u{43a}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}azy\u{43a}\u{410}\u{420}\u{41b}\u{410}CKPA\u{d1}OL?")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "qY\u{442}DOOG", "Qy\u{422}doog")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Qu\u{430}ic", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qU\u{410}IC")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "UL1port\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}AbROwnZY", "ul1PORT\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}aBroWNzy")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "portugu\u{e9}", "PORTUGU\u{c9}")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9b0}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9b0}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "jUeMePPquIcIk", "JuEmEppQUiCiK")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b5}\u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{395}\u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "\u{41a}\u{43b}\u{430}\u{440}\u{43b}qILAZY\u{442}portugu\u{e9}\u{41a}\u{430}\u{440}\u{43b}DO\u{430}", "\u{43a}\u{41b}\u{410}\u{420}\u{41b}Qilazy\u{422}PORTUGU\u{c9}\u{43a}\u{410}\u{420}\u{41b}do\u{410}")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "\u{43b}\u{430}\u{440}\u{430}jUeMe\u{98f}\u{99f}\u{9bf}PP", "\u{41b}\u{410}\u{420}\u{410}JuEmE\u{98f}\u{99f}\u{9bf}pp")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "\u{3c1}\u{3b1}\u{3c4}ABCDEFGHIJKLMNOPCQRSTUVWXYZabcdefghijklmnopq\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}rstuvwxyz\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}OX", "\u{3a1}\u{391}\u{3a4}abcdefghijklmnopcqrstuvwxyzABCDEFGHIJKLMNOPQ\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}RSTUVWXYZ\u{388}\u{39f}\u{39c}\u{391}\u{399}ox")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "OX", "ox")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "\u{995}poco.\u{41a}\u{430}\u{440}\u{43b}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}FGHIJKLMNOPQRklmnopqrsz", "\u{995}POCO.\u{43a}\u{410}\u{420}\u{41b}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}fghijklmnopqrKLMNOPQRSZ")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "ABCDEFAaBbThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}ccDkEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZzGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwnxyz", "abcdefaAbBtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}CCdKeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWNXYZ")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "\u{440}tHe quIck bROwn fOX  DOG\u{41a}\u{430}\u{41a}\u{440}\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{3c7}\u{1fc3}", "\u{420}ThE QUiCK BroWN Fox  dog\u{43a}\u{410}\u{43a}\u{420}\u{3a1}\u{39c}\u{386}\u{3a7}\u{3a7}\u{397}\u{399}")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "no.65.62890", "NO.65.62890")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "U\u{98f}\u{ef}\u{ee}\u{c1}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}\u{c0}\u{e1}\u{c1}\u{e9}\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}tHeY", "u\u{98f}\u{cf}\u{ce}\u{e1}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}\u{e0}\u{c1}\u{e1}\u{c9}\u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}ThEy")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "\u{1fc3}", "\u{397}\u{399}")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "\u{3bc}\u{3ac}\u{3c7}\u{1fc3}", "\u{39c}\u{386}\u{3a7}\u{397}\u{399}")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "jUeMePPquI,\u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b},cIk", "JuEmEppQUi,\u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b},CiK")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{430}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{440}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS\u{ed},\u{43b}\u{430}\u{440}\u{430}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{410}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{420}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs\u{cd},\u{41b}\u{410}\u{420}\u{410}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "ABCDEFAaBbThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S VvwWXxyYZzGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwnxyz", "abcdefaAbBtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s vVWwxXYyzZghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWNXYZ")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}o\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{393}\u{39d}\u{38f}O\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "\u{443}\u{43a}\u{440}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{43b}", "\u{423}\u{41a}\u{420}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{41b}")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}ugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}UGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "\u{98f}\u{9b0}\u{995}\u{99f}\u{9bf}", "\u{98f}\u{9b0}\u{995}\u{99f}\u{9bf}")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "\u{41a}\u{430}\u{440} \u{43b}qI1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?2345tHe quIck bROwn fOX  DO\u{41a}\u{43b}\u{430}\u{440}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420} \u{41b}Qi1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?2345ThE QUiCK BroWN Fox  do\u{43a}\u{41b}\u{410}\u{420}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "xwnjQ", "XWNJq")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tHeS,\u{43b}\u{430}\u{440}\u{430}", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}ThEs,\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "\u{3bc}\u{1fc3}", "\u{39c}\u{397}\u{399}")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSst\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}TuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rsz", "abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsST\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}tUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZ")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "XfOOX", "xFoox")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "\u{41a}\u{430}\u{440} \u{43b}qI1p8o\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890LA\u{440}\u{430} \u{443} \u{41a}g\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420} \u{41b}Qi1P8O\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890la\u{420}\u{410} \u{423} \u{43a}G\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}rstuvwxyz", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}RSTUVWXYZ")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "fN\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "Fn\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "The Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "esquIckp\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{443}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tThe Quick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}HeS\u{ed},\u{43b}\u{430}\u{440}\u{430}a\u{f1}ol?", "ESQUiCKP\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{423}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}TtHE qUICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}hEs\u{cd},\u{41b}\u{410}\u{420}\u{410}A\u{d1}OL?")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "AapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSsDO\u{41a}\u{43b}\u{430}\u{440}\u{430}tTuUVvwWXxyYZz", "aAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSdo\u{43a}\u{41b}\u{410}\u{420}\u{410}TtUuvVWwxXYyzZ")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "jMUeeMe\u{98f}\u{99f}\u{9bf}PP", "JmuEEmE\u{98f}\u{99f}\u{9bf}pp")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}u\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}U\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "ABCDzE\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}opqrsztugu\u{e9}s?234567890", "abcdZe\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}OPQRSZTUGU\u{c9}S?234567890")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{435}\u{442}\u{430} \u{43a}\u{43b}poco.\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{415}\u{422}\u{410} \u{41a}\u{41b}POCO.\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "tHe q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}uIck bROwn fOX jUMPed over th\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{f1}\u{e0}\u{ef}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}e LAZY DOG", "ThE Q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}UiCK BroWN Fox JumpED OVER TH\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{d1}\u{c0}\u{cf}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}E lazy dog")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "ABCDEFAaBbThe QutHe quIck \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}QuickbROwn fOX  DOGick Brown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S VvwWXxyYZzGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwnxyz", "abcdefaAbBtHE qUThE QUiCK \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUICKBroWN Fox  dogICK bROWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s vVWwxXYyzZghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWNXYZ")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{430}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{410}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{430}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{410}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "jMUeeMe\u{98f}\u{99f}PP", "JmuEEmE\u{98f}\u{99f}pp")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "Qu\u{995}p\u{9ae}oc.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}k", "qU\u{995}P\u{9ae}OC.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}K")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "\u{443}tH\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{423}Th\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "\u{43a}\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{41a}\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "porrrtugu\u{e9}", "PORRRTUGU\u{c9}")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "\u{995}poco.\u{41a}\u{430}\u{440}\u{43b}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}FGHIJKLMNOPQRklmnopqrsLz", "\u{995}POCO.\u{43a}\u{410}\u{420}\u{41b}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}fghijklmnopqrKLMNOPQRSlZ")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "AaBbccDEfFgHiIjJKkLMm\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}nnoOPtpqQrRSstTuUVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmM\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}NNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "BrTheowAaBbccDEfFgHiIjJKkLMmnnoOPtpqQrRSstTuUVvwWXxyYZzn", "bRtHEOWaAbBCCdeFfGhIiJjkKlmMNNOopTPQqRrsSTtUuvVWwxXYyzZN")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "por\u{995}p\u{443}\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic", "POR\u{995}P\u{423}\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "\u{41a}\u{443}\u{430}\u{440}\u{43b}\u{430}", "\u{43a}\u{423}\u{410}\u{420}\u{41b}\u{410}")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "\u{43a}\u{43e}\u{995}\u{41a}\u{41a}\u{43b}poc\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}o.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{430}\u{41a}\u{430}\u{43d}\u{435}\u{442}", "\u{41a}\u{41e}\u{995}\u{43a}\u{43a}\u{41b}POC\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}O.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{410}\u{43a}\u{410}\u{41d}\u{415}\u{422}")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{43a}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSst\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}TuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rsz\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{41a}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsST\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}tUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZ\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "\u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}", "\u{9a3}\u{989}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "UJP\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}UMPS", "ujp\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}umps")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "dtotHe", "DTOThE")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "\u{bf}Habl\u{41a}\u{443}\u{430}\u{440}\u{43b}\u{430}a", "\u{bf}hABL\u{43a}\u{423}\u{410}\u{420}\u{41b}\u{410}A")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "espa\u{f1}\u{f1}ol?\u{9ae}\u{995}\u{41a}\u{430}\u{440}\u{43b}\u{9a4}\u{430}\u{430}\u{440}", "ESPA\u{d1}\u{d1}OL?\u{9ae}\u{995}\u{43a}\u{410}\u{420}\u{41b}\u{9a4}\u{410}\u{410}\u{420}")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "\u{98f}tHe quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTuUROwn fOX f DOG\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}ThE QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtUuroWN Fox F dog\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "Thh", "tHH")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "portugABCDzE\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}FGHIJKLMNOPQRklmnopqrsztugu\u{e9}s?234567890u\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic", "PORTUGabcdZe\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}fghijklmnopqrKLMNOPQRSZTUGU\u{c9}S?234567890U\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{43a}\u{43b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}AaBbccDEfFgHiThe Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}IjJKkLMmnnoOPpqQrRSst\u{43b}qILAZY\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}TuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rsz\u{9cd}\u{9a4} \u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{41a}\u{41b}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}aAbBCCdeFfGhItHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}iJjkKlmMNNOopPQqRrsST\u{41b}Qilazy\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}tUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZ\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "\u{443}\u{43a}\u{440}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{43b}", "\u{423}\u{41a}\u{420}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{41b}")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9ae}\u{9c1}")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "AB CDEFGHIJKLMNOPQRSTUVWXYZallsKa\u{98f}\u{99f}\u{9bf}bcdefghijklmnopq\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}rstuvwxyz", "ab cdefghijklmnopqrstuvwxyzALLSkA\u{98f}\u{99f}\u{9bf}BCDEFGHIJKLMNOPQ\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}RSTUVWXYZ")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3bc}\u{3c7}\u{1fc3}\u{3bc}\u{440}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{39c}\u{3a7}\u{397}\u{399}\u{39c}\u{420}\u{391}\u{399}")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{43b}\u{430}", "\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{41b}\u{410}")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}esquIckp\u{41a}\u{430}\u{440}\u{43b}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{430}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}ESQUiCKP\u{43a}\u{410}\u{420}\u{41b}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{410}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "esquIckp\u{41a}\u{430}\u{440}\u{43b}", "ESQUiCKP\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "\u{440}tHefN\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{420}ThEFn\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "\u{9a3}\u{995}p\u{9ae}oco.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4}", "\u{9a3}\u{995}P\u{9ae}OCO.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4}")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "e?spa\u{f1}ol?\u{41a}ULAbR?OwnZY\u{430}\u{435}\u{442}", "E?SPA\u{d1}OL?\u{43a}ulaBr?oWNzy\u{410}\u{415}\u{422}")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}u\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oc\u{995}o.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}U\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OC\u{995}O.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "\u{43b}\u{443}\u{43a}\u{440}\u{430}\u{43b}", "\u{41b}\u{423}\u{41a}\u{420}\u{410}\u{41b}")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "The Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{430}\u{41a}\u{44b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{410}\u{43a}\u{42b}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "n\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{43b}\u{43d}\u{435}\u{442}l", "N\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{41b}\u{41d}\u{415}\u{422}L")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "\u{3bc}\u{3c7}BnroABCDzEFGHIJKLMNOPQRklmstTuUVvwWXxyYZz\u{9a4}\u{9cd}\u{9b0}\u{430}\u{43d}\u{435}\u{442}\u{41a}\u{430}\u{440}\u{43b}rszwn\u{1fc3}", "\u{39c}\u{3a7}bNROabcdZefghijklmnopqrKLMSTtUuvVWwxXYyzZ\u{9a4}\u{9cd}\u{9b0}\u{410}\u{41d}\u{415}\u{422}\u{43a}\u{410}\u{420}\u{41b}RSZWN\u{397}\u{399}")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9cd}\u{9b0}", "\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9cd}\u{9b0}")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "\u{430}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{410}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "\u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "The Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S O ver the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s o VER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "\u{443}\u{43a}\u{440}\u{443}\u{443}\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{43b}", "\u{423}\u{41a}\u{420}\u{423}\u{423}\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{41b}")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "The Quick Brown FOX \u{1f15}\u{3bb}\u{3b5}ABCDEFGHIJnKLMNOPQRSTUVWXYZabcdefguhijklmnopqrstuvwxyz\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}JUMPS Over the lazy dog", "tHE qUICK bROWN fox \u{1f1d}\u{39b}\u{395}abcdefghijNklmnopqrstuvwxyzABCDEFGUHIJKLMNOPQRSTUVWXYZ\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}jumps oVER THE LAZY DOG")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "\u{9a3}\u{989}\u{3b3}\u{3bd}\u{3ce}o\u{3bc}\u{3b7}\u{3bd}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}", "\u{9a3}\u{989}\u{393}\u{39d}\u{38f}O\u{39c}\u{397}\u{39d}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}nnoOPtpqQrRSstTuUVvwWXxyYZz", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}NNOopTPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "\u{98f}tHe quAapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSstTu UROwn fOX f DOG\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}ThE QUaAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSTtU uroWN Fox F dog\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "esp\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}Thea\u{f1}\u{f1}ol?", "ESP\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}tHEA\u{d1}\u{d1}OL?")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "\u{41a}\u{430}\u{440}\u{43b}q\u{98f}\u{995}\u{99f}u\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}ILAZY\u{43b}Y\u{430} \u{43a}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}Q\u{98f}\u{995}\u{99f}U\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}ilazy\u{41b}y\u{410} \u{41a}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}  \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}DOGe\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}  \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}dogE\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "\u{3bc}\u{3c7}fOOX", "\u{39c}\u{3a7}Foox")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "\u{989}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}", "\u{989}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "\u{41a}\u{41a}\u{430}\u{430}\u{440}\u{43b}DOGe", "\u{43a}\u{43a}\u{410}\u{410}\u{420}\u{41b}dogE")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "\u{41a}\u{43b}\u{41a}\u{41a}\u{43b}", "\u{43a}\u{41b}\u{43a}\u{43a}\u{41b}")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "\u{9bf}\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "\u{9bf}\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "1\u{43a}\u{43e}\u{995}\u{41a}\u{41a}\u{43b}poc\u{98f}\u{99f}\u{9bf}234656890", "1\u{41a}\u{41e}\u{995}\u{43a}\u{43a}\u{41b}POC\u{98f}\u{99f}\u{9bf}234656890")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "\u{443}tH\u{41a}\u{430}\u{440}\u{43b}", "\u{423}Th\u{43a}\u{410}\u{420}\u{41b}")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "\u{9b0}\u{430}\u{440}\u{43b}\u{430}", "\u{9b0}\u{410}\u{420}\u{41b}\u{410}")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "\u{3c1}\u{3b1}\u{3c4}ABCDEFGHIJKLMNOPCQRSTUVWXYZabcdefghijTklmnopqrstuvwxyz\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{3a1}\u{391}\u{3a4}abcdefghijklmnopcqrstuvwxyzABCDEFGHIJtKLMNOPQRSTUVWXYZ\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}ePPQui\u{430}\u{430}\u{43b}\u{430}ck", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}EppqUI\u{410}\u{410}\u{41b}\u{410}CK")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "tHe qqu bROwn fOX  DOG", "ThE QQU BroWN Fox  dog")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}", "\u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399}")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "The Quick BOrown FOX \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}JUMPS Over the lazy d", "tHE qUICK boROWN fox \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}jumps oVER THE LAZY D")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{43b}e?spa\u{f1}ol?\u{41a}\u{430}\u{435}\u{442}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{41b}E?SPA\u{d1}OL?\u{43a}\u{410}\u{415}\u{422}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "\u{41a}\u{430}\u{440}\u{43b}\u{430}fOjUeM\u{41a}\u{430}\u{440}\u{43b}OX", "\u{43a}\u{410}\u{420}\u{41b}\u{410}FoJuEm\u{43a}\u{410}\u{420}\u{41b}ox")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "\u{98f}\u{995}\u{99f}\u{9bf}\u{98f}\u{9bf}", "\u{98f}\u{995}\u{99f}\u{9bf}\u{98f}\u{9bf}")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "n\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{430}\u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{43b}\u{43d}\u{435}\u{442}l", "N\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{410}\u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{41b}\u{41d}\u{415}\u{422}L")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "The Quick Brown FOX \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}JUMPS Over the lazy dog", "tHE qUICK bROWN fox \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{98f}\u{995}\u{99f}\u{9bf}\u{9bf}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}jumps oVER THE LAZY DOG")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "reamlmenr\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "REAMLMENR\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}ABCDzEFGHIJKLMNOPQRklmnopqdogJUMPS\u{9b7}\u{9c7}AaBbccDEfFgHiThe", "\u{9a3}\u{989}\u{9a6}\u{9be}\u{99f}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}abcdZefghijklmnopqrKLMNOPQDOGjumps\u{9b7}\u{9c7}aAbBCCdeFfGhItHE")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "\u{443}\u{43a}\u{440}\u{440}\u{430}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{423}\u{41a}\u{420}\u{420}\u{410}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "portuguo\u{e9}", "PORTUGUO\u{c9}")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "\u{443}\u{995}\u{9cd}\u{9b7}\u{43b}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf}\u{440}\u{430}\u{43b}", "\u{423}\u{995}\u{9cd}\u{9b7}\u{41b}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf}\u{420}\u{410}\u{41b}")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "N\u{e3}\u{e3}o,", "n\u{c3}\u{c3}O,")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "BroVvwWXxyYZzGHIJnKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwnxyzwn", "bROvVWwxXYyzZghijNklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWNXYZWN")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "d\u{98f}og\u{98f}\u{98f}\u{99f}\u{9bf}", "D\u{98f}OG\u{98f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "esckpaABCDzEFGHIJKOPQRSTUVWXYZabcdqefghijklmnopqrsz\u{f1}ol?e?spa\u{f1}ol?\u{41a}ULAbROwnZY\u{430}\u{435}", "ESCKPAabcdZefghijkopqrstuvwxyzABCDQEFGHIJKLMNOPQRSZ\u{d1}OL?E?SPA\u{d1}OL?\u{43a}ulaBroWNzy\u{410}\u{415}")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "\u{989}\u{9a3}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}", "\u{989}\u{9a3}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "Qui\u{43a}\u{41a}\u{430}\u{440}\u{43b}qILAZY\u{443}\u{995}\u{9cd}\u{9b7}\u{43b}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{9bf}\u{440}\u{430}\u{43b}\u{442}DOG\u{41a}\u{43b}\u{430}\u{440}\u{430}\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}ck", "qUI\u{41a}\u{43a}\u{410}\u{420}\u{41b}Qilazy\u{423}\u{995}\u{9cd}\u{9b7}\u{41b}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{9bf}\u{420}\u{410}\u{41b}\u{422}dog\u{43a}\u{41b}\u{410}\u{420}\u{410}\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}CK")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "esquIuckpa\u{f1}ol?", "ESQUiUCKPA\u{d1}OL?")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}tThe", "\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}TtHE")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "AB", "ab")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "tHe quIck bROw  DOG", "ThE QUiCK BroW  dog")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "\u{443}\u{43a}\u{440}\u{443}\u{443}\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm\u{440}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}\u{43b}\u{440}\u{430}\u{430}\u{43b}\u{443}\u{43b}", "\u{423}\u{41a}\u{420}\u{423}\u{423}\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM\u{420}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}\u{41b}\u{420}\u{410}\u{410}\u{41b}\u{423}\u{41b}")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijktHe q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}uIck bROwn fOX jUMPed over the LAZY DOGClmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKThE Q\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}UiCK BroWN Fox JumpED OVER THE lazy dogcLMNOPQRSTUVWXYZ")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3bc}\u{3ac}\u{3bc}\u{3c7}\u{1fc3}\u{3bc}\u{440}\u{3b1}\u{3b9} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b5}\u{3b3}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{39c}\u{386}\u{39c}\u{3a7}\u{397}\u{399}\u{39c}\u{420}\u{391}\u{399} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{395}\u{393}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "dog\u{995}\u{995}\u{9cd}\u{9a4}", "DOG\u{995}\u{995}\u{9cd}\u{9a4}")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "cQui\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}ck", "CqUI\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}CK")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "Brown\u{41a}e\u{430}\u{440}\u{43b}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "bROWN\u{43a}E\u{410}\u{420}\u{41b}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "AapBbccDEfFgHiIjJKkjUMPedLMmnnoOPtpqQrRSsDO\u{41a}\u{41a}\u{41a}\u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430}tTuUVvwWXxyYZz", "aAPbBCCdeFfGhIiJjkKJumpEDlmMNNOopTPQqRrsSdo\u{43a}\u{43a}\u{43a}\u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410}TtUuvVWwxXYyzZ")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a} \u{43b}\u{430}\u{440}\u{430} \u{443} LAZY\u{41a}\u{430}\u{440}\u{43b}\u{430} \u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a} \u{41b}\u{410}\u{420}\u{410} \u{423} lazy\u{43a}\u{410}\u{420}\u{41b}\u{410} \u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "\u{43a}\u{43e}\u{995}\u{41a}\u{41a}\u{43b}p\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9b0}\u{430}\u{43d}\u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}rstuvwxyz\u{435}\u{442}", "\u{41a}\u{41e}\u{995}\u{43a}\u{43a}\u{41b}P\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9b0}\u{410}\u{41d}\u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}RSTUVWXYZ\u{415}\u{422}")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "DO\u{41a}\u{43b}\u{41a}\u{430}\u{440}\u{430}\u{9bf}", "do\u{43a}\u{41b}\u{43a}\u{410}\u{420}\u{410}\u{9bf}")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{9cd}\u{9b0}")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "1portugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}c\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}\u{995}p\u{9ae}oco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}", "1PORTUGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}C\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}\u{995}P\u{9ae}OCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0\u{98f}\u{995}\u{99f}\u{98f}\u{9bf}")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "1\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?2345678\u{430}90", "1\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?2345678\u{410}90")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "ILAZY\u{442}DOOG", "ilazy\u{422}doog")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "Brown\u{41a}e\u{430}\u{430}\u{440}\u{43b}\u{43a}\u{43b}\u{430}\u{440}\u{43d}", "bROWN\u{43a}E\u{410}\u{410}\u{420}\u{41b}\u{41a}\u{41b}\u{410}\u{420}\u{41d}")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "xwjQ", "XWJq")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "\u{443}\u{43a}lazy\u{440}\u{430}\u{43b}\u{41a}\u{41a}\u{43b}\u{435}\u{430}\u{440}\u{44b}", "\u{423}\u{41a}LAZY\u{420}\u{410}\u{41b}\u{43a}\u{43a}\u{41b}\u{415}\u{410}\u{420}\u{42b}")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{440}e?spa\u{f1}ol?\u{41a}\u{430}XfOOX\u{435}\u{442}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{420}E?SPA\u{d1}OL?\u{43a}\u{410}xFoox\u{415}\u{422}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "\u{98f}\u{99f}\u{9bf} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}Quic\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}1234567890\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{41a}\u{430}\u{430}\u{440}\u{43b}\u{430}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{98f}\u{99f}\u{9bf} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}qUIC\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}1234567890\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{43a}\u{410}\u{410}\u{420}\u{41b}\u{410}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}1po\u{443}\u{43a}\u{440}\u{430}\u{430}\u{43b}\u{430}rtugu\u{e9}s?234567890\u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{440}e?spa\u{f1}ol\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}1PO\u{423}\u{41a}\u{420}\u{410}\u{410}\u{41b}\u{410}RTUGU\u{c9}S?234567890\u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{420}E?SPA\u{d1}OL\u{41d}\u{415}\u{422}")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "The Quick BrTheown FOX JUMP\u{3bc}1portugu\u{e9}s?23UJPUMPS456789sKa\u{98f}\u{99f}\u{9bf}\u{3c7}\u{1fc3}S O ver the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bRtHEOWN fox jump\u{39c}1PORTUGU\u{c9}S?23ujpumps456789SkA\u{98f}\u{99f}\u{9bf}\u{3a7}\u{397}\u{399}s o VER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}1234656890\u{9cd}\u{9a4}", "PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}1234656890\u{9cd}\u{9a4}")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "\u{989}\u{9a6}\u{9be}\u{9b9}", "\u{989}\u{9a6}\u{9be}\u{9b9}")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "\u{989}\u{9a3}\u{9be}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}", "\u{989}\u{9a3}\u{9be}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "\u{1f15}\u{3bb}\u{3b5} \u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{1f7c}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}un\u{3bc}\u{3b1}12346568904\u{3b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395} \u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{1ffa}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}UN\u{39c}\u{391}12346568904\u{399}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "Browon", "bROWON")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{443}\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{43b}\u{41a}\u{43b}portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Qui\u{995}p\u{9ae}oco.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0c\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{435}\u{442}\u{430} \u{43a}\u{43b}poco.\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{423}\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{41b}\u{43a}\u{41b}PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUI\u{995}P\u{9ae}OCO.\u{9cd}\u{9c7}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0C\u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4}\u{415}\u{422}\u{410} \u{41a}\u{41b}POCO.\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "un", "UN")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "Br", "bR")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "\u{43a}\u{43e}\u{440}\u{430}\u{442}\u{43b}\u{43b}\u{44b},\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{43b}\u{430}\u{440}\u{430}", "\u{41a}\u{41e}\u{420}\u{410}\u{422}\u{41b}\u{41b}\u{42b},\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "\u{98f}\u{99f}\u{9bf}", "\u{98f}\u{99f}\u{9bf}")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "\u{443}\u{43a}\u{440}\u{443}\u{443}\u{43a}\u{440}\u{430}\u{443}\u{43a}\u{43b}\u{43b}\u{430}\u{43b}", "\u{423}\u{41a}\u{420}\u{423}\u{423}\u{41a}\u{420}\u{410}\u{423}\u{41a}\u{41b}\u{41b}\u{410}\u{41b}")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "ABCDEFGHIJnKLMNOPQRSTUVWXYZabcThe Quick BrTheown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}defguhijklmnopqrstuvwxyz", "abcdefghijNklmnopqrstuvwxyzABCtHE qUICK bRtHEOWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}DEFGUHIJKLMNOPQRSTUVWXYZ")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "jUeMePPquI,\u{43a}\u{43e}", "JuEmEppQUi,\u{41a}\u{41e}")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "1port\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}ugu\u{e9}s?23456789sKa\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}p\u{9ae}oco .\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}wvm0", "1PORT\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}UGU\u{c9}S?23456789SkA\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}P\u{9ae}OCO .\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}WVM0")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "The Quick Br\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}poco.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}Theown FOX JUMP\u{3bc}\u{3c7}\u{1fc3}S Over the lazy dog\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}t\u{9cd}\u{9a4} \u{995}p\u{9ae}o co.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "tHE qUICK bR\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9bf}\u{9be}\u{9b9}\u{9b0}\u{9a3} \u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9cd}\u{9a4} \u{995}POCO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9c1}\u{9ae}\u{995}\u{995}\u{9cd}\u{9a4} \u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9b0}\u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}tHEOWN fox jump\u{39c}\u{3a7}\u{397}\u{399}s oVER THE LAZY DOG\u{98f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{9a3}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9a3}\u{995}\u{9cd}T\u{9cd}\u{9a4} \u{995}P\u{9ae}O CO.\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "\u{41a}\u{430}\u{440}\u{43b}\u{430}fThTeOOX", "\u{43a}\u{410}\u{420}\u{41b}\u{410}FtHtEoox")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9b0}\u{9a3}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{9b0}\u{9a3}")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "BroVvwWXxyYZzGHIJnKLMNOnPQRSTUVWXYZabcdefghijklmnopqrstuvwnxyzwn", "bROvVWwxXYyzZghijNklmnoNpqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWNXYZWN")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "esquIc\u{3c1}\u{3bc}\u{3ac}\u{3c7}\u{1fc3}kpa\u{f1}ol?", "ESQUiC\u{3a1}\u{39c}\u{386}\u{3a7}\u{397}\u{399}KPA\u{d1}OL?")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "\u{3c0}", "\u{3a0}")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "portu?gu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic", "PORTU?GU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "N\u{e3}oo\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{440}\u{43d}\u{435}\u{442},", "n\u{c3}OO\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{420}\u{41d}\u{415}\u{422},")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "\u{3bc}\u{3ac}\u{3c7}\u{1fc3}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{39c}\u{386}\u{3a7}\u{397}\u{399}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "BrTrrheown", "bRtRRHEOWN")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "\u{41a}\u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b},\u{43b}\u{430}e\u{430}\u{43b}\u{440}\u{43b}", "\u{43a}\u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b},\u{41b}\u{410}E\u{410}\u{41b}\u{420}\u{41b}")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "\u{443}\u{43a}lazy\u{440}", "\u{423}\u{41a}LAZY\u{420}")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "DSRMJumt", "dsrmjUMT")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "portugu\u{e9}s?\u{443}\u{43a}\u{440}\u{443}\u{430}\u{43b}\u{430}Quic\u{9a3}\u{989}\u{9a6}4656890\u{9cd}\u{9a4}", "PORTUGU\u{c9}S?\u{423}\u{41a}\u{420}\u{423}\u{410}\u{41b}\u{410}qUIC\u{9a3}\u{989}\u{9a6}4656890\u{9cd}\u{9a4}")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}FGHIJKLMNOPQRklmnopqrsztugu\u{e9}s?234567890", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9bf}\u{9b0}fghijklmnopqrKLMNOPQRSZTUGU\u{c9}S?234567890")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "\u{443}\u{43a}\u{440}\u{430}\u{43b}i\u{430}Quic", "\u{423}\u{41a}\u{420}\u{410}\u{41b}I\u{410}qUIC")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "a", "A")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "\u{41a}\u{430}\u{440}\u{43b}  \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}  \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "\u{41a}\u{430}\u{440}\u{43b}\u{430}AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "\u{43a}\u{410}\u{420}\u{41b}\u{410}aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}", "\u{99c}\u{9c1}\u{9ae}\u{995}\u{9cd}\u{9a4}")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "S\u{ed},,", "s\u{cd},,")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "trealmente", "TREALMENTE")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "reallazymente", "REALLAZYMENTE")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.S\u{ed},,", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.s\u{cd},,")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "The Quick Bunrown FOX JUMPS Over the lazy dog", "tHE qUICK bUNROWN fox jumps oVER THE LAZY DOG")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "S\u{ed}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.,,", "s\u{cd}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.,,")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "no.", "NO.")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.NO.")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "\u{443}", "\u{423}")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "dog\u{443}", "DOG\u{423}")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "do\u{443}", "DO\u{423}")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "treatlmente", "TREATLMENTE")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "do\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}", "DO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZ")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "Bunrown", "bUNROWN")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no..", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO..")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, la por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.S\u{ed},,", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, LA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.s\u{cd},,")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "treatlmeno.S\u{ed},,nmte", "TREATLMENO.s\u{cd},,NMTE")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "port\u{ed}no.no.tugu\u{e9}s?", "PORT\u{cd}NO.NO.TUGU\u{c9}S?")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "the", "THE")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG", "ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "S\u{ed}\u{bf}Habla", "s\u{cd}\u{bf}hABLA")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "AaBbccDEfFgHiIjJKkLMxmnnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmXMNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZ")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "quIck", "QUiCK")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "\u{41a}\u{430}\u{440}\u{43b} \u{443}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstoveruvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}q\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTOVERUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}Q\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}sN,,", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}Sn,,")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "WNvhUnzb", "wnVHuNZB")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "opoco.", "OPOCO.")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "por\u{ed}tugu\u{e9}s?", "POR\u{cd}TUGU\u{c9}S?")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck  bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK  BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "port\u{ed}tugu\u{e9}s?", "PORT\u{cd}TUGU\u{c9}S?")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}S\u{ed},,\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}s\u{cd},,\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0} bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0} BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "opo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0} bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.", "OPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0} BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "\u{bf}Habla usted espa\u{f1}ol? e no.S\u{ed},,", "\u{bf}hABLA USTED ESPA\u{d1}OL? E NO.s\u{cd},,")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "tHeeZY", "ThEEzy")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "DOG\u{9bf}", "dog\u{9bf}")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "kxF", "KXf")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "ovePr", "OVEpR")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "AaBbccDEfFgjJKkLMmnnoOPpqopo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}QrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGJjkKlmMNNOopPQOPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}qRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "no..", "NO..")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "iZv\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.no.", "IzV\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.NO.")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "realmene", "REALMENE")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstoveruvwxyz \u{430}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}q\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTOVERUVWXYZ \u{410}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}Q\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no..\u{43b}\u{430}", "\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO..\u{41b}\u{410}")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}Brown\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}bROWN\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "\u{9bf}DOOG\u{9bf}", "\u{9bf}doog\u{9bf}")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "AaBbccDEfFgjJKkLMmnnoOPpqopo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}Y\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}QrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGJjkKlmMNNOopPQOPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}y\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}qRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "\u{9bf}DOGOG\u{9bf}", "\u{9bf}dogog\u{9bf}")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "\u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}", "\u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "iZvR", "IzVr")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "\u{bf}H\u{41a}\u{430}\u{440}\u{43b}abla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{e3}o, realmente no..", "\u{bf}h\u{43a}\u{410}\u{420}\u{41b}ABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{c3}O, REALMENTE NO..")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}icno.k\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICNO.K\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "S\u{ed}\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz,", "s\u{cd}\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOLAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Folazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.uick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.UICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "no...", "NO...")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{443}\u{43a}\u{440}\u{430}\u{43b}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{423}\u{41a}\u{420}\u{410}\u{41b}")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "ovPePr", "OVpEpR")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "tHe", "ThE")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmentDOGe no.no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTdogE NO.NO.")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "AaBbEccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBeCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "iZv\u{bf}HaZbla", "IzV\u{bf}hAzBLA")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "\u{98f}\u{99f}\u{9bf} \u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "DOG", "dog")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "opgoco.", "OPGOCO.")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "Bun", "bUN")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.uick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.UICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "tropoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0} bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "TROPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0} BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{e9}sN,,", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{c9}Sn,,")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}The\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}tHE\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstport\u{ed}tugu\u{e9}s?TuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTPORT\u{cd}TUGU\u{c9}S?tUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "FkF", "fKf")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "S\u{ed}S\u{ed}\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz,\u{bf}Habla", "s\u{cd}s\u{cd}\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,\u{bf}hABLA")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "Qf", "qF")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn f OLAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN F olazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}u\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3bc}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}U\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{39c}\u{9b0}")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "fOLAZY", "Folazy")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf}f \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf}F \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "\u{bf}Habla usoverted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{e9}sN,,", "\u{bf}hABLA USOVERTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{c9}Sn,,")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "realme\u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}nte", "REALME\u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}NTE")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "BuBn", "bUbN")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "AaBbcciDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCIdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "\u{989}\u{9a6}\u{9be}q\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}Q\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.uick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.UICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "ovP", "OVp")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "\u{98f}ABCDEFGHIJKLMNOPQRSTYZabcdefghijklmnopqrstoveruvwxyz \u{430}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}q\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijklmnopqrstyzABCDEFGHIJKLMNOPQRSTOVERUVWXYZ \u{410}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}Q\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}\u{430}", "\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}\u{410}")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{e9}sN,,", "POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{c9}Sn,,")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "e", "E")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "The Quick Bunrown FOX JUMPS Over te lazy dog", "tHE qUICK bUNROWN fox jumps oVER TE LAZY DOG")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "jUMPUed", "JumpuED")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "no.no.", "NO.NO.")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}", "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "no.nJUMPSo.", "NO.NjumpsO.")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "\u{430}\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{98f}\u{995}\u{99f}\u{9bf}", "\u{410}\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{98f}\u{995}\u{99f}\u{9bf}")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Habla", "\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLA")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "reamlmene", "REAMLMENE")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "DO", "do")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "QuckLAZY", "qUCKlazy")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "Fk", "fK")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "FF", "ff")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "S\u{ed}\u{bf}Habla usted esp?a\u{f1}ol? S\u{ed}, un pocrealmentDOGeo. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.,,", "s\u{cd}\u{bf}hABLA USTED ESP?A\u{d1}OL? s\u{cd}, UN POCREALMENTdogEO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.,,")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.niZv\u{bf}Hablao.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.NIzV\u{bf}hABLAO.")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "\u{98f}\u{995}\u{99f}tHe", "\u{98f}\u{995}\u{99f}ThE")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "DOQf", "doqF")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{3ba}\u{3b1}\u{3b3}\u{1f7c} \u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{3bc}\u{3ac}\u{3c7}\u{1fc3} AaBbccDEfFgHiIjJKS\u{ed}\u{bf}Habla usted esp?a\u{f1}ol? S\u{ed}, un pocrealmentDOGeo. \u{bf}Habla portugu\u{e9}s? N\u{e3}o, realmente no.,,kLMmnnoOPpqQrRSstport\u{ed}tugu\u{e9}s?TuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{39a}\u{391}\u{393}\u{1ffa} \u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{39c}\u{386}\u{3a7}\u{397}\u{399} aAbBCCdeFfGhIiJjks\u{cd}\u{bf}hABLA USTED ESP?A\u{d1}OL? s\u{cd}, UN POCREALMENTdogEO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.,,KlmMNNOopPQqRrsSTPORT\u{cd}TUGU\u{c9}S?tUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}S\u{9bf} \u{989}Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}s\u{9bf} \u{989}aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "Ove\u{41a}\u{43b}\u{430}\u{440}\u{44b}r", "oVE\u{43a}\u{41b}\u{410}\u{420}\u{42b}R")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "real\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}mene", "REAL\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}MENE")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "\u{99f}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "\u{9bf}DOGO\u{9bf}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{98f}\u{995}f\u{99f}Bun\u{9bf}G\u{9bf}", "\u{9bf}dogo\u{9bf}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{98f}\u{995}F\u{99f}bUN\u{9bf}g\u{9bf}")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "nbROwn", "NBroWN")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "tHeeZtY", "ThEEzTy")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "AaLBbEccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxymYZz\u{bf}Habla", "aAlbBeCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYMyzZ\u{bf}hABLA")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "S\u{ed}\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyoverYZabcdefghijklmnopqrstuvwxyz,", "s\u{cd}\u{98f}abcdefghijklmnopqrstuvwxLAZYOVERyzABCDEFGHIJKLMNOPQRSTUVWXYZ,")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf}f \u{989}\u{9a6}i\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf}F \u{989}\u{9a6}I\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "F\u{9bf}DOGO\u{9bf}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{98f}\u{995}f\u{99f}Bun\u{9bf}G\u{9bf}kF", "f\u{9bf}dogo\u{9bf}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{98f}\u{995}F\u{99f}bUN\u{9bf}g\u{9bf}Kf")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}Over\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}oVER\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "portugu\u{e9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}s?", "PORTUGU\u{c9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}S?")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}Brow\u{98f}n\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}bROW\u{98f}N\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "b\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Habla", "B\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLA")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ck\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}CK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "no.,,kLMmnnoOPpqQrRSstport\u{ed}tugu\u{e9}s?TuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "NO.,,KlmMNNOopPQqRrsSTPORT\u{cd}TUGU\u{c9}S?tUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "\u{41a}\u{430}\u{440}\u{43b}  \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{430}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}  \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{410}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "T\u{98f}\u{99f}\u{9bf} \u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "t\u{98f}\u{99f}\u{9bf} \u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "\u{98f}A\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{443}\u{43a}\u{440}\u{430}\u{43b}BCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf}f \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}a\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{423}\u{41a}\u{420}\u{410}\u{41b}bcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf}F \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "FAaBbccDEfFgHiIjJKkLMm\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZznnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZzkF", "faAbBCCdeFfGhIiJjkKlmM\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZKf")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "PovPePr", "pOVpEpR")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "port\u{ed}no.no.tugu\u{e9}s?\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}", "PORT\u{cd}NO.NO.TUGU\u{c9}S?\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}stTuUVvwWXxyYZz", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}STtUuvVWwxXYyzZ")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "\u{989}\u{9a6}\u{9be}qreamlmene\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}QREAMLMENE\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}do\u{443}\u{3bc}\u{3b7}\u{3bd}", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}DO\u{423}\u{39c}\u{397}\u{39d}")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "por\u{ed}tugu\u{e9}sN,,", "POR\u{cd}TUGU\u{c9}Sn,,")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "\u{41a}\u{430}\u{440}\u{43b}\u{430}AaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSsJtTuUVvwWXJxyYZz", "\u{43a}\u{410}\u{420}\u{41b}\u{410}aAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSjTtUuvVWwxjXYyzZ")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{9cd}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOLAZY DOG\u{9bf}\u{9be} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{9cd}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Folazy dog\u{9bf}\u{9be} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "AaBbccDEfFgjJKkLMmnnoOPpqopo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}Y\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}QrRSno.S\u{ed},,stTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGJjkKlmMNNOopPQOPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}y\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}qRrsNO.s\u{cd},,STtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "AaBbEccDEfFgHiIjJKkLMmnnoOPpqQrRSs\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf}H \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}tTuUVvwWXxyYZz\u{bf}Habla", "aAbBeCCdeFfGhIiJjkKlmMNNOopPQqRrsS\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf}h \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}TtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "thee", "THEE")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "\u{99f}\u{98f}\u{99f}\u{9bf}", "\u{99f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "kLAZY", "Klazy")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "jUMPeUed", "JumpEuED")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3bc}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{39c}\u{9b0}")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf}reallazymente \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf}REALLAZYMENTE \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed},, un", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd},, UN")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYBZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYybzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUKVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUukvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "The Quick BABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzunrown FOX JUMPS Over the lazy dog", "tHE qUICK babcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZUNROWN fox jumps oVER THE LAZY DOG")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "treatlmen\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}te", "TREATLMEN\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}TE")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bf}\u{3bc}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39f}\u{39c}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "GDOG", "gdog")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "\u{41a}\u{430}\u{440}\u{43b}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{43a}\u{410}\u{420}\u{41b}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9be}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ck\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9be}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}CK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{995}\u{9a4}\u{9cd}\u{9b0}", "\u{995}\u{9cd}\u{9b7}\u{9c7}\u{995}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "tHe quIck bROwn fOXd vover the LAZY DOG", "ThE QUiCK BroWN FoxD VOVER THE lazy dog")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{98f}\u{99f}\u{9bf}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{98f}\u{99f}\u{9bf}")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "D\u{bf}H\u{41a}\u{430}\u{440}\u{43b}ablaO", "d\u{bf}h\u{43a}\u{410}\u{420}\u{41b}ABLAo")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "tHe quIck bROwn\u{bf}Habla usted espa\u{f1}ol? e no.S\u{ed},, fOX jUMPed ovePr the LAZY DOG", "ThE QUiCK BroWN\u{bf}hABLA USTED ESPA\u{d1}OL? E NO.s\u{cd},, Fox JumpED OVEpR THE lazy dog")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "ABCDEAFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "abcdeafghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "\u{98f}\u{99f}tHe", "\u{98f}\u{99f}ThE")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "doo\u{443}", "DOO\u{423}")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "SzyYZabcdefghijklmnopqrstuvwxyz,", "sZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{440}\u{44b}\u{9cd}\u{9b0}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{420}\u{42b}\u{9cd}\u{9b0}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "\u{9bf}DOGOG\u{99f}espa\u{f1}ol?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}", "\u{9bf}dogog\u{99f}ESPA\u{d1}OL?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "T\u{98f}\u{99f}\u{9bf}", "t\u{98f}\u{99f}\u{9bf}")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "dKKIqRkw", "DkkiQrKW")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "non.nJUMPSo.", "NON.NjumpsO.")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOGno.ui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dogNO.UI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "\u{bf}H\u{41a}\u{430}\u{440}a\u{43b}abla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{e3}o, realmente no..", "\u{bf}h\u{43a}\u{410}\u{420}A\u{41b}ABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{c3}O, REALMENTE NO..")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}", "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}u\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}U\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "tpor\u{e3}o,hee", "TPOR\u{c3}O,HEE")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{99f}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{9cd}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOLAZY DOG\u{9bf}\u{9be} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{99f}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{9cd}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Folazy dog\u{9bf}\u{9be} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "O", "o")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "The Quick Bunrown FOX JUMPS Over the lazey dog", "tHE qUICK bUNROWN fox jumps oVER THE LAZEY DOG")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "iZv\u{bf}HaABCDEAFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzZbla", "IzV\u{bf}hAabcdeafghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZzBLA")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "AaBbccDEfFgHiIjJKkLMxm\u{9bf}DOGOG\u{99f}espa\u{f1}ol?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}\u{430}\u{43b}UVvwWXxyYZz", "aAbBCCdeFfGhIiJjkKlmXM\u{9bf}dogog\u{99f}ESPA\u{d1}OL?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}\u{410}\u{41b}uvVWwxXYyzZ")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "bROwn\u{bf}Habla", "BroWN\u{bf}hABLA")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "noSo.", "NOsO.")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "\u{41a}\u{430}\u{440}\u{43b} \u{443}\u{43b}\u{43b}\u{44b},\u{430} \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423}\u{41b}\u{41b}\u{42b},\u{410} \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaug\u{e9}sN,,", "POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUG\u{c9}Sn,,")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "S\u{ed}\u{bf}Habla usted esp?a\u{f1}ol? S\u{ed}, un pocrealmentDOGeo. \u{bf}Habla portugu\u{e9}s? N\u{e3}\u{41a}\u{430}\u{43b}\u{430}\u{440}\u{430}o, realmente no.,,", "s\u{cd}\u{bf}hABLA USTED ESP?A\u{d1}OL? s\u{cd}, UN POCREALMENTdogEO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}\u{43a}\u{410}\u{41b}\u{410}\u{420}\u{410}O, REALMENTE NO.,,")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "f", "F")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "\u{989}\u{9a4}realme\u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}nte\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}", "\u{989}\u{9a4}REALME\u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}NTE\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}\u{9bf}")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "bROwn", "BroWN")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "\u{99f}\u{98f}\u{99f}\u{99f}\u{9bf}", "\u{99f}\u{98f}\u{99f}\u{99f}\u{9bf}")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}stTuUVvVwWXxy\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}YZz", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}STtUuvVvWwxXY\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}yzZ")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "\u{bf}Hablted espa\u{f1}ol?u S\u{ed}, un poco. \u{bf}Habla por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{e9}sN,,", "\u{bf}hABLTED ESPA\u{d1}OL?U s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{c9}Sn,,")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "\u{bf}\u{bf}Habla", "\u{bf}\u{bf}hABLA")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "portugu\u{e9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}zyYZabcdefghijklmnopqrstuvwxyz,\u{9b0}s?", "PORTUGU\u{c9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}ZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,\u{9b0}S?")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "\u{98f}\u{41a}\u{430}\u{440}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}", "\u{98f}\u{43a}\u{410}\u{420}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "AaBbEccDEfFgHiaIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBeCCdeFfGhIAiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "\u{995}\u{9cd}\u{9b0}", "\u{995}\u{9cd}\u{9b0}")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "AaBbccDEfFgjJKkLMmnnoOPpqopo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}S\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}QrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGJjkKlmMNNOopPQOPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}s\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}qRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROw\u{9cd}n fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroW\u{9cd}N Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "bROwHn\u{bf}Habla", "BroWhN\u{bf}hABLA")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "\u{9bf}DOGO\u{9bf}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{440}\u{442}\u{98f}\u{995}f\u{99f}Bu\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}n\u{9bf}G\u{9bf}", "\u{9bf}dogo\u{9bf}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{420}\u{422}\u{98f}\u{995}F\u{99f}bU\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}N\u{9bf}g\u{9bf}")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "fThe", "FtHE")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "AaBbEccDEfFgHiIjJKkLMmnnoOPpqQrRSs\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf}H \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}tTuUVvwWXxyYZz\u{bf}Habl\u{995}a", "aAbBeCCdeFfGhIiJjkKlmMNNOopPQqRrsS\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf}h \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}TtUuvVWwxXYyzZ\u{bf}hABL\u{995}A")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "n\u{41a}\u{43b}\u{430}\u{440}\u{440}\u{430}.", "N\u{43a}\u{41b}\u{410}\u{420}\u{420}\u{410}.")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "\u{443}\u{43b}\u{43b}\u{44b},", "\u{423}\u{41b}\u{41b}\u{42b},")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}QbROw\u{9cd}nuick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qBroW\u{9cd}NUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "S\u{ed}\u{98f}ABCDhEF\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}u\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3bc}\u{9b0}GHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstIuvwxyz,", "s\u{cd}\u{98f}abcdHef\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}U\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{39c}\u{9b0}ghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTiUVWXYZ,")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "\u{bf}H\u{41a}\u{430}\u{440}a\u{43b}abla usted espa\u{f1}ol? S\u{ed}n, fOXun poco. \u{bf}Habla por\u{e3}o, realmente no..", "\u{bf}h\u{43a}\u{410}\u{420}A\u{41b}ABLA USTED ESPA\u{d1}OL? s\u{cd}N, FoxUN POCO. \u{bf}hABLA POR\u{c3}O, REALMENTE NO..")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "portugu\u{e9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}\u{9bf}\u{9b0}s?", "PORTUGU\u{c9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{399}\u{399}\u{98f}\u{99f}\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}\u{9bf}\u{9b0}S?")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}ABCDEFGHIJWXYZabcdefghijklmnopqrstuvwxyz\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}abcdefghijwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "\u{41a}\u{43b}", "\u{43a}\u{41b}")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "\u{bf}H\u{41a}\u{430}\u{440}a\u{43b}abla usted espa\u{f1}ol? S\u{ed}n, fOXun rpoco. \u{bf}Habla por\u{e3}o, realmente no..", "\u{bf}h\u{43a}\u{410}\u{420}A\u{41b}ABLA USTED ESPA\u{d1}OL? s\u{cd}N, FoxUN RPOCO. \u{bf}hABLA POR\u{c3}O, REALMENTE NO..")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "S\u{ed}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habpla portugu\u{e9}s? N\u{e3}o, realmente no.,,", "s\u{cd}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABPLA PORTUGU\u{c9}S? n\u{c3}O, REALMENTE NO.,,")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "no.S\u{ed},,", "NO.s\u{cd},,")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "FAaBbccDEfFgHiIjJKkLMm\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZznnoOPpq\u{98f}\u{995}\u{99f}\u{9be}\u{9bf}QrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZzkF", "faAbBCCdeFfGhIiJjkKlmM\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZNNOopPQ\u{98f}\u{995}\u{99f}\u{9be}\u{9bf}qRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZKf")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "fOXd", "FoxD")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "The Quick Bunro\u{9bf}DOOG\u{9bf} JUMPS Over the lazy dog", "tHE qUICK bUNRO\u{9bf}doog\u{9bf} jumps oVER THE LAZY DOG")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}N\u{e3}o,\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}n\u{c3}O,\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, u \u{bf}Hapbla por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, U \u{bf}hAPBLA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "S\u{ed}\u{bf}Habla usted esp?a\u{f1}ol? S\u{ed}, un pocrealmentDOGeo. \u{bf}Habla portugu\u{e9}s? N\u{e3}\u{41a}\u{430}\u{43b}\u{430}\u{440}\u{430}o, realmeustednte no.,,", "s\u{cd}\u{bf}hABLA USTED ESP?A\u{d1}OL? s\u{cd}, UN POCREALMENTdogEO. \u{bf}hABLA PORTUGU\u{c9}S? n\u{c3}\u{43a}\u{410}\u{41b}\u{410}\u{420}\u{410}O, REALMEUSTEDNTE NO.,,")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "S\u{ed}S\u{ed}\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz,a\u{bf}Habla", "s\u{cd}s\u{cd}\u{98f}abcdefghijklmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,A\u{bf}hABLA")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "\u{bf}Habla usted\u{bf}Hablted espa\u{f1}ol? S\u{ed}, la por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.S\u{ed},,", "\u{bf}hABLA USTED\u{bf}hABLTED ESPA\u{d1}OL? s\u{cd}, LA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.s\u{cd},,")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "b\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmentDOGe no.no.", "B\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTdogE NO.NO.")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "Qu", "qU")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "\u{41a}\u{430}\u{440}\u{43b}  \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{440}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43b}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}  \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{420}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41b}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "\u{41a}\u{430}\u{440}\u{43b} \u{443}\u{41a}\u{43b}\u{43b}\u{44b},\u{430}tHe \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423}\u{43a}\u{41b}\u{41b}\u{42b},\u{410}ThE \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "D\u{3ce}\u{3bc}\u{3b7}\u{3bd}G\u{9bf}", "d\u{38f}\u{39c}\u{397}\u{39d}g\u{9bf}")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "DtheO", "dTHEo")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "Dthe\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}O", "dTHE\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}o")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}tTuUVvwWXxyYZz\u{bf}Habla", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}TtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "AaBbEccrealme\u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}nteDEfFgHiIjJKkLMmnnoOPpqQrRSs\u{99f}\u{98f}\u{99f}\u{9bf}", "aAbBeCCREALME\u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}NTEdeFfGhIiJjkKlmMNNOopPQqRrsS\u{99f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "no.,,kLMmnnoOPpqQrRSstport\u{ed}tupor\u{e3}o,gu\u{e9}s?TuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "NO.,,KlmMNNOopPQqRrsSTPORT\u{cd}TUPOR\u{c3}O,GU\u{c9}S?tUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "\u{41a}\u{430}\u{440}\u{43b} \u{443}\u{41a}\u{43b}\u{43b}\u{44b}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd},\u{430}tHe \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423}\u{43a}\u{41b}\u{41b}\u{42b}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d},\u{410}ThE \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.trealmeante", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.TREALMEANTE")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "\u{9bf}DOGG\u{9bf}", "\u{9bf}dogg\u{9bf}")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "fOX\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn f OLAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}un", "Fox\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN F olazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}\u{9a4}\u{9cd}\u{9b0}UN")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTJuUVvwWXxyYBZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtjUuvVWwxXYybzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "\u{41a}\u{43b}\u{430}\u{440}no.nJUMPSo.\u{44b}", "\u{43a}\u{41b}\u{410}\u{420}NO.NjumpsO.\u{42b}")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "LAZY", "lazy")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "AaBbxccDEfFgHiIjJKkLMmnnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZz", "aAbBXCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZ")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} IjJKkLMmnnoOPpqQrRSstport\u{ed}tugu\u{e9}s?TuUVvwWXxyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} iJjkKlmMNNOopPQqRrsSTPORT\u{cd}TUGU\u{c9}S?tUuvVWwxXYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}", "\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "AaBbcciDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTuU\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}VvwWXxyYZz\u{bf}Habla", "aAbBCCIdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtUu\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}vVWwxXYyzZ\u{bf}hABLA")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}mene", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}MENE")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.uick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bb}\u{3b5}\u{3bd}\u{3b1}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.UICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39b}\u{395}\u{39d}\u{391}")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmentDOGe no.no.\u{9be}\u{9b9}\u{9b0}Qu\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTdogE NO.NO.\u{9be}\u{9b9}\u{9b0}qU\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "no.,,kLM\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}s? N\u{e3}o, realmente no.S\u{ed},,xyYZz\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}", "NO.,,Klm\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTE NO.s\u{cd},,XYyzZ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "feThe", "FEtHE")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Habla usted espa\u{f1}ol? S\u{ed}ente no..\u{43b}\u{430}", "\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}ENTE NO..\u{41b}\u{410}")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "\u{9bf}DOGOG\u{99f}espa\u{f1}ol?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}", "\u{9bf}dogog\u{99f}ESPA\u{d1}OL?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1}\u{99f}\u{9bf}reallazymente \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391}\u{99f}\u{9bf}REALLAZYMENTE \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "portugu\u{e9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf}", "PORTUGU\u{c9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{399}\u{399}\u{98f}\u{99f}\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVWXxyYZz", "aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvwxXYyzZ")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "\u{989}\u{9a6}\u{bf}Habla", "\u{989}\u{9a6}\u{bf}hABLA")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIjJKkLMmnnoOPBunrownpqQrRSstTJuUVvwWXxyYBbla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiJjkKlmMNNOopbUNROWNPQqRrsSTtjUuvVWwxXYybBLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}u\u{99f}\u{98f}\u{99f}\u{99f}\u{9bf}Ick bROw\u{9cd}n fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}U\u{99f}\u{98f}\u{99f}\u{99f}\u{9bf}iCK BroW\u{9cd}N Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "u", "U")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "\u{41a}\u{430}\u{440}\u{43b}  \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}b\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla port\u{ed}tugu\u{e9}s? N\u{e3}o, realmentDOGe no.no.\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}\u{43b}\u{430}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f15}\u{3bb}\u{3b5}\u{3bd}\u{3b1} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b}  \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}B\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA PORT\u{cd}TUGU\u{c9}S? n\u{c3}O, REALMENTdogE NO.NO.\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}\u{41b}\u{410}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{1f1d}\u{39b}\u{395}\u{39d}\u{391} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "iZv\u{bf}HaABCDEAFGHIJKLMNOPQRSTUVWXYZabcdefgijklmnopqrstuvwxyzZbla", "IzV\u{bf}hAabcdeafghijklmnopqrstuvwxyzABCDEFGIJKLMNOPQRSTUVWXYZzBLA")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "AaBbccDEfFgHiIjTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZz", "aAbBCCdeFfGhIiJtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZ")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "DteO", "dTEo")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "n", "N")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "\u{989}\u{9a4}\u{99f}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}", "\u{989}\u{9a4}\u{99f}\u{9cd}\u{9b0}\u{98f}\u{995}\u{99f}")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Q\u{98f}bROw\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}\u{9bf}reallazymente \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{989}i\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}uick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}q\u{98f}BroW\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}\u{9bf}REALLAZYMENTE \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{989}I\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}UICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "port\u{ed}no.no.tugu\u{e9}sla", "PORT\u{cd}NO.NO.TUGU\u{c9}SLA")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "Over", "oVER")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "The\u{443}\u{43b}\u{43b}\u{44b}, Quick Bunrown FOX JUMPS Over te lazy dog", "tHE\u{423}\u{41b}\u{41b}\u{42b}, qUICK bUNROWN fox jumps oVER TE LAZY DOG")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "tHe quIck bROwn\u{bf}Habla usted espa\u{f1}ol? e no.S\u{ed},, fOX j UMPed ovePr the LAZY DOG", "ThE QUiCK BroWN\u{bf}hABLA USTED ESPA\u{d1}OL? E NO.s\u{cd},, Fox J umpED OVEpR THE lazy dog")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "12345678950", "12345678950")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "\u{99f}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}k", "\u{99f}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}K")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{430}\u{e9}sN,,", "POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{410}\u{c9}Sn,,")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "RnbROwn", "rNBroWN")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}mene", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9cd}\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}MENE")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "AaBbccDEfFgHiIjJKkLMmnnoO\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}QbROw\u{9cd}nuick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}PBunrownpqQrRSstTuUKVvwWXxyYZz\u{bf}Habala", "aAbBCCdeFfGhIiJjkKlmMNNOo\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qBroW\u{9cd}NUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}pbUNROWNPQqRrsSTtUukvVWwxXYyzZ\u{bf}hABALA")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "noo.", "NOO.")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}HablaHug\u{e9}sN,,e", "POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAhUG\u{c9}Sn,,E")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Habl\u{9bf}DOGOG\u{99f}espa\u{f1}ol?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}augu\u{e9}sN,,", "POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABL\u{9bf}dogog\u{99f}ESPA\u{d1}OL?\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a4}\u{9cd}\u{9b0}\u{9bf}AUGU\u{c9}Sn,,")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "dKKAaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZzIqRkw", "DkkaAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZiQrKW")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "tHe quIck bROwn fOXd vover the LAZYY DOG", "ThE QUiCK BroWN FoxD VOVER THE lazyy dog")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "opoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3c1}The\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "OPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{3a1}tHE\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "iZv\u{bf}Habla", "IzV\u{bf}hABLA")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "AaBbccDEfFgjJKkLMmnnoOPpqopo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}S\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}QrRSstTuUVvwWXxyYZz\u{bf}Habla", "aAbBCCdeFfGJjkKlmMNNOopPQOPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}s\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}qRrsSTtUuvVWwxXYyzZ\u{bf}hABLA")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "\u{bf}H\u{41a}\u{430}\u{440}a\u{43b}abla usted espa\u{f1}ol? S\u{ed}n, fOXun poco. \u{bf}Habla por\u{e3}o, rea lmente no..", "\u{bf}h\u{43a}\u{410}\u{420}A\u{41b}ABLA USTED ESPA\u{d1}OL? s\u{cd}N, FoxUN POCO. \u{bf}hABLA POR\u{c3}O, REA LMENTE NO..")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "BABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzunrown", "babcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZUNROWN")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "\u{41a}\u{430}\u{440}\u{43b}\u{430}AaBxbccDEfFgHiIjJK\u{41a}\u{430}\u{440}\u{43b}\u{430}kLMmnnoOPpqQrRSstTuUVvwWXxyYZz", "\u{43a}\u{410}\u{420}\u{41b}\u{410}aAbXBCCdeFfGhIiJjk\u{43a}\u{410}\u{420}\u{41b}\u{410}KlmMNNOopPQqRrsSTtUuvVWwxXYyzZ")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "fOX", "Fox")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "tpor\u{e3}oo,heeS\u{ed}\u{98f}ABCDEFGHIJKLMNOPQRSTUVWXlazyoverYZabcdefghijklmnopqrstuvwxyz,", "TPOR\u{c3}OO,HEEs\u{cd}\u{98f}abcdefghijklmnopqrstuvwxLAZYOVERyzABCDEFGHIJKLMNOPQRSTUVWXYZ,")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qu\u{bf}Habla usted espa\u{f1}ol? S\u{ed},, uani\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qU\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd},, UANI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "iaZv\u{bf}Habla", "IAzV\u{bf}hABLA")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}PovPePr\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}pOVpEpR\u{9b0}")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "bRHabla", "BrhABLA")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "fOX\u{99f}\u{98f}\u{99f}\u{9bf}", "Fox\u{99f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "FAaBbccDEfFgHiIjJKkLMm\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} o\u{989}Ano..\u{43b}\u{430}aBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTuUVvwWXxyYZznnoOPpq\u{98f}\u{995}\u{99f}\u{9be}\u{9bf}QrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZzkF", "faAbBCCdeFfGhIiJjkKlmM\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} O\u{989}aNO..\u{41b}\u{410}AbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtUuvVWwxXYyzZNNOopPQ\u{98f}\u{995}\u{99f}\u{9be}\u{9bf}qRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZKf")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "n\u{41a}\u{43b}\u{430}bROwHn\u{bf}Habla\u{440}\u{440}\u{430}.", "N\u{43a}\u{41b}\u{410}BroWhN\u{bf}hABLA\u{420}\u{420}\u{410}.")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}u\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Q\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}sN,,u\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}U\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}q\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}Sn,,U\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "\u{443}\u{43b}\u{43b}\u{44b}DteO,", "\u{423}\u{41b}\u{41b}\u{42b}dTEo,")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{440}\u{44b}\u{9cd}\u{9b0}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}Brown", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{420}\u{42b}\u{9cd}\u{9b0}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}bROWN")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "tropoc\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck \u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe q\u{3c4}uIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0} bROwn fOX jUMPed ovePr the L\u{3bc}AZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "TROPOC\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK \u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE Q\u{3a4}UiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0} BroWN Fox JumpED OVEpR THE l\u{39c}azy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}lazy\u{989}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}LAZY\u{989}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "The Quick Bunrown FOX JUMPS Over the lauzey dog", "tHE qUICK bUNROWN fox jumps oVER THE LAUZEY DOG")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "\u{98f}stTuUVvVwWXxy\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}YZz", "\u{98f}STtUuvVvWwxXY\u{989}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{995}\u{995}\u{99f}\u{9bf}yzZ")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "\u{bf}Habla usoverted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}t\u{443}\u{43a}\u{440}\u{43b}\u{430}\u{bf}Hablaugu\u{430}\u{41a}\u{430}\u{440}\u{43b}\u{e9}sN,,", "\u{bf}hABLA USOVERTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}T\u{423}\u{41a}\u{420}\u{41b}\u{410}\u{bf}hABLAUGU\u{410}\u{43a}\u{410}\u{420}\u{41b}\u{c9}Sn,,")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "real\u{98f}ABCDEFGHIJKLLMNOPQRSTUVWXlazyYZabcdefghijklmnopqrstuvwxyz \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}meneO", "REAL\u{98f}abcdefghijkllmnopqrstuvwxLAZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}MENEo")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{98f}\u{99f}\u{9bf}")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "dKKAaBbccDEfFgHiIjJKkLMmnnoOPpqQrRSstTu\u{443}\u{43a}\u{440}\u{430}\u{43b}UVvwWXxyYZzIqRkw\u{41a}\u{430}\u{440}\u{43b}abla", "DkkaAbBCCdeFfGhIiJjkKlmMNNOopPQqRrsSTtU\u{423}\u{41a}\u{420}\u{410}\u{41b}uvVWwxXYyzZiQrKW\u{43a}\u{410}\u{420}\u{41b}ABLA")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghij\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{440}\u{44b}\u{9cd}\u{9b0}klmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyzABCDEFGHIJ\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{420}\u{42b}\u{9cd}\u{9b0}KLMNOPQRSTUVWXYZ")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}QiZv\u{bf}HaABCDEAFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzZblauick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{9b0}", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qIzV\u{bf}hAabcdeafghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZzBLAUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{9b0}")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}The\u{443}\u{43b}\u{43b}\u{44b},Quick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}", "\u{99f}\u{98f}\u{99f}\u{9bf} \u{98f}\u{995}\u{99f}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}tHE\u{423}\u{41b}\u{41b}\u{42b},qUICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "\u{41a}\u{430}\u{440}\u{43b} \u{443} \u{41a}\u{43b}\u{430}\u{440}\u{44b} \u{443}\u{43a}\u{440}\u{430}\u{43b} \u{43a}\u{43e}\u{440}\u{430}\u{43b}\u{43b}\u{44b}, \u{430} \u{41a}\u{43b}\u{430}\u{440}\u{440}\u{430} \u{443} \u{41a}\u{430}\u{440}portugu\u{e9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}zyYZabcdefghijklmnopqrstuvwxyz,\u{9b0}s?\u{43b}\u{430} \u{443}\u{43a}\u{440}\u{430}\u{43b}\u{430} \u{43a}\u{43b}\u{430}\u{440}\u{43d}\u{435}\u{442}", "\u{43a}\u{410}\u{420}\u{41b} \u{423} \u{43a}\u{41b}\u{410}\u{420}\u{42b} \u{423}\u{41a}\u{420}\u{410}\u{41b} \u{41a}\u{41e}\u{420}\u{410}\u{41b}\u{41b}\u{42b}, \u{410} \u{43a}\u{41b}\u{410}\u{420}\u{420}\u{410} \u{423} \u{43a}\u{410}\u{420}PORTUGU\u{c9}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}ZYyzABCDEFGHIJKLMNOPQRSTUVWXYZ,\u{9b0}S?\u{41b}\u{410} \u{423}\u{41a}\u{420}\u{410}\u{41b}\u{410} \u{41a}\u{41b}\u{410}\u{420}\u{41d}\u{415}\u{422}")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla poN\u{e3}o, realmente no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POn\u{c3}O, REALMENTE NO.")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "wBunrown", "WbUNROWN")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Quick\u{9b7}\u{9c7}\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{989}Qui\u{41a}\u{43b}\u{430}\u{440}\u{44b}\u{9cd}\u{9b0}o.ealmente", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUICK\u{9b7}\u{9c7}\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{989}qUI\u{43a}\u{41b}\u{410}\u{420}\u{42b}\u{9cd}\u{9b0}O.EALMENTE")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}AaBbccDEfFgHiIport\u{ed}no.no.tugu\u{e9}s?jJKkLMmnnoOPBunrownpqQrRSstTuUVvwWXxyYBZz\u{bf}Habla\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}aAbBCCdeFfGhIiPORT\u{cd}NO.NO.TUGU\u{c9}S?JjkKlmMNNOopbUNROWNPQqRrsSTtUuvVWwxXYybzZ\u{bf}hABLA\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugu\u{e9}s? N\u{e3}o, realme\u{bf}Habla usted espa\u{f1}ol? e no.S\u{ed},,nte no.", "\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGU\u{c9}S? n\u{c3}O, REALME\u{bf}hABLA USTED ESPA\u{d1}OL? E NO.s\u{cd},,NTE NO.")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{430}Qui\u{41a}\u{43b}\u{430}\u{440}ente", "\u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}\u{989}\u{410}qUI\u{43a}\u{41b}\u{410}\u{420}ENTE")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "AaBbEccrealmUMPede\u{98f}\u{41a}\u{430}\u{440}\u{43b}\u{995}\u{99f}\u{9bf}nteDEfFgHiIjJKkLMmnnoOPpqQrRSs\u{99f}\u{98f}\u{99f}\u{9bf}", "aAbBeCCREALMumpEDE\u{98f}\u{43a}\u{410}\u{420}\u{41b}\u{995}\u{99f}\u{9bf}NTEdeFfGhIiJjkKlmMNNOopPQqRrsS\u{99f}\u{98f}\u{99f}\u{9bf}")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "opo\u{ef}\u{ee}\u{cf}\u{ce}\u{f1}\u{d1}\u{e0}\u{c0}\u{e1}\u{c1}\u{e9}\u{c9}\u{e8}\u{c8}\u{ec}\u{cc}\u{ed}\u{cd}\u{f2}\u{d2}\u{fa}\u{d9}\u{fc}\u{dc}c\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd}", "OPO\u{cf}\u{ce}\u{ef}\u{ee}\u{d1}\u{f1}\u{c0}\u{e0}\u{c1}\u{e1}\u{c9}\u{e9}\u{c8}\u{e8}\u{cc}\u{ec}\u{cd}\u{ed}\u{d2}\u{f2}\u{da}\u{f9}\u{dc}\u{fc}C\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d}")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "no.,,", "NO.,,")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "\u{3c0}\u{3b5}\u{3b9}\u{3c1}\u{3b1}\u{3c4}\u{3ad}\u{3bf}\u{3bc}\u{3b1}\u{3b9}\u{98f}\u{99f}\u{9bf}\u{3b3}\u{3bd}\u{3ce}\u{3bc}\u{3b7}\u{3bd} \u{98f}\u{995}\u{99f}tHe quIck bROwn fOX jUMPed ovePr the LAZY DOG\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Qui\u{41a}\u{43b}\u{430}O\u{44b}\u{9cd}\u{9b0}", "\u{3a0}\u{395}\u{399}\u{3a1}\u{391}\u{3a4}\u{388}\u{39f}\u{39c}\u{391}\u{399}\u{98f}\u{99f}\u{9bf}\u{393}\u{39d}\u{38f}\u{39c}\u{397}\u{39d} \u{98f}\u{995}\u{99f}ThE QUiCK BroWN Fox JumpED OVEpR THE lazy dog\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}qUI\u{43a}\u{41b}\u{410}o\u{42b}\u{9cd}\u{9b0}")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "\u{1f15}\u{3bb}\u{3b5}\u{99f}\u{98f}\u{99f}u\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}Q\u{bf}Habla usted espa\u{f1}ol? S\u{ed}, un poco. \u{bf}Habla por\u{ed}tugHu\u{e9}sN,,u\u{989}ick\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{3bd}\u{3b1}", "\u{1f1d}\u{39b}\u{395}\u{99f}\u{98f}\u{99f}U\u{9bf} \u{98f}\u{995}\u{99f}\u{9b7}\u{9bf} \u{989}\u{9a6}\u{9be}\u{9b9}\u{9b0}q\u{bf}hABLA USTED ESPA\u{d1}OL? s\u{cd}, UN POCO. \u{bf}hABLA POR\u{cd}TUGhU\u{c9}Sn,,U\u{989}ICK\u{9b7}\u{9c7}\u{9a4}\u{9cd}\u{9b0}\u{39d}\u{391}")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "\u{41a}\u{430}\u{43b}\u{430}\u{440}\u{430}", "\u{43a}\u{410}\u{41b}\u{410}\u{420}\u{410}")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "\u{bf}H\u{41a}\u{430}\u{440}\u{43b}abla", "\u{bf}h\u{43a}\u{410}\u{420}\u{41b}ABLA")
    puts "ok 974 HEP_OK_TOKEN"
  end
end
