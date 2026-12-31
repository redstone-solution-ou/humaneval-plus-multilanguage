require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = words_string(s)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "Hi, my name is John", ["Hi", "my", "name", "is", "John"])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "One, two, three, four, five, six", ["One", "two", "three", "four", "five", "six"])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "Hi, my name", ["Hi", "my", "name"])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "One,, two, three, four, five, six,", ["One", "two", "three", "four", "five", "six"])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "", [])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "ahmed     , gamal", ["ahmed", "gamal"])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ",,,,", [])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, " ", [])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "Elephant,giraffe,,lion,zebra", ["Elephant", "giraffe", "lion", "zebra"])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "Hi,there is,a lot,of,space   ,     ,", ["Hi", "there", "is", "a", "lot", "of", "space"])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "        ", [])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "apple,", ["apple"])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "cat dog, fish", ["cat", "dog", "fish"])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "hello,  world", ["hello", "world"])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "One,two ,  three , four", ["One", "two", "three", "four"])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "The quick brown fox jumps over the lazy dog", ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "hello,  oworld", ["hello", "oworld"])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "         ", [])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "The quick brown f the lazy dog", ["The", "quick", "brown", "f", "the", "lazy", "dog"])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "          ", [])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "The quickbrown f the lazy dog", ["The", "quickbrown", "f", "the", "lazy", "dog"])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "   ", [])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "The quickbrowny f the lazy dog", ["The", "quickbrowny", "f", "the", "lazy", "dog"])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "The quTick brown f the lazy dog", ["The", "quTick", "brown", "f", "the", "lazy", "dog"])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "The quick brown fox jumps over tohe lazy dog", ["The", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dog"])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "The quickbrown y dog", ["The", "quickbrown", "y", "dog"])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "One,two ,  three , fouOne,two ,  three , fourr", ["One", "two", "three", "fouOne", "two", "three", "fourr"])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "cagt dog, fish", ["cagt", "dog", "fish"])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "Elephant,gieraffe,,lion,zebra", ["Elephant", "gieraffe", "lion", "zebra"])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, ",,", [])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "The quickbrown  dog", ["The", "quickbrown", "dog"])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ",The quTick brown f the lazy dog,", ["The", "quTick", "brown", "f", "the", "lazy", "dog"])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "cat dofish", ["cat", "dofish"])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "hehello,  oworldllo,  oworld", ["hehello", "oworldllo", "oworld"])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, " cat dofish       ", ["cat", "dofish"])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ",         ,The quickbrown  dog", ["The", "quickbrown", "dog"])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "The quTick brown f One,two ,  three , fourthe lazy dog", ["The", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dog"])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ",The quTick bThe quick brown fox jumps over tohe lazy dogrown f the lazy dog,", ["The", "quTick", "bThe", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "The quTickf the lazy dog", ["The", "quTickf", "the", "lazy", "dog"])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "app cat dofish       e,", ["app", "cat", "dofish", "e"])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "The quTicat dog, fishckf the lazy dog", ["The", "quTicat", "dog", "fishckf", "the", "lazy", "dog"])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "The quTicat dog, fishckf the lazy doyg", ["The", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ",,,,,", [])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "         appl e,", ["appl", "e"])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "The qucfTickf the lazy dog", ["The", "qucfTickf", "the", "lazy", "dog"])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "XUI", ["XUI"])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "hllo,  wold", ["hllo", "wold"])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "One,two ,  three , fouOne,thello,  oworldwo ,  three , fourr", ["One", "two", "three", "fouOne", "thello", "oworldwo", "three", "fourr"])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "app,The quTick brown f the lazy dog, cat dofish       e,", ["app", "The", "quTick", "brown", "f", "the", "lazy", "dog", "cat", "dofish", "e"])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, " The quTickf the lazy dog  ", ["The", "quTickf", "the", "lazy", "dog"])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "cat dofis", ["cat", "dofis"])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "Theh quTicat dog, fishckf the lazy doyg", ["Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "The quTickTheh quTicat dog, fishckf the lazy doyg brown f the lazy dog", ["The", "quTickTheh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg", "brown", "f", "the", "lazy", "dog"])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "Tx jumps over tohe lazy dog", ["Tx", "jumps", "over", "tohe", "lazy", "dog"])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "The quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dog", ["The", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dog"])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "cat dhofishOne,two ,  three , four", ["cat", "dhofishOne", "two", "three", "four"])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "The quick brown fox jumps over tohe lazy dog      ", ["The", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dog"])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis", ["cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis"])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ",,,", [])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "The quTick brownThe quickbrown y dog f One,two ,  three , fourthe lazy dog", ["The", "quTick", "brownThe", "quickbrown", "y", "dog", "f", "One", "two", "three", "fourthe", "lazy", "dog"])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "The quTicat dog, fishckf the l         appl e,azy dog", ["The", "quTicat", "dog", "fishckf", "the", "l", "appl", "e", "azy", "dog"])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "The quTick brown f the lazy The quicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog", ["The", "quTick", "brown", "f", "the", "lazy", "The", "quicThe", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdog"])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "The hquickbg", ["The", "hquickbg"])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "Tx xjumps over tohe lazy dog", ["Tx", "xjumps", "over", "tohe", "lazy", "dog"])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "The quTick brownThe quickbrown y dog f One,two ,  three , fourthe flazy dog", ["The", "quTick", "brownThe", "quickbrown", "y", "dog", "f", "One", "two", "three", "fourthe", "flazy", "dog"])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "Elephant,         appl e,giraffe,,lion,zebra", ["Elephant", "appl", "e", "giraffe", "lion", "zebra"])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "The quTicat dog, fishckf the l         appl e,azy dogI", ["The", "quTicat", "dog", "fishckf", "the", "l", "appl", "e", "azy", "dogI"])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "   Theh quTicat dog, fishckf the lazy doyg      ", ["Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, " he quTickf the lazy dog  ", ["he", "quTickf", "the", "lazy", "dog"])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "Theh quTicat dog, fishckf the lazy The qucfTickf the lazy dogdoyg", ["Theh", "quTicat", "dog", "fishckf", "the", "lazy", "The", "qucfTickf", "the", "lazy", "dogdoyg"])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "cat dfofish", ["cat", "dfofish"])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "XI", ["XI"])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,", ["Hi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis"])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "eesrvDWbLL", ["eesrvDWbLL"])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "The quick bThe quick brown f the lazy dogrown fox jumps over tohe lazy dog", ["The", "quick", "bThe", "quick", "brown", "f", "the", "lazy", "dogrown", "fox", "jumps", "over", "tohe", "lazy", "dog"])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "cagt dogfish", ["cagt", "dogfish"])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, " hOne,two ,  three , foure quTickf the lazy dog  ", ["hOne", "two", "three", "foure", "quTickf", "the", "lazy", "dog"])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "The qkuickbrown y dog", ["The", "qkuickbrown", "y", "dog"])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ",The quTick bT,,,,he quick brown fox jumps over tohe lazy dogrown f the lazy dog,", ["The", "quTick", "bT", "he", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "  ", [])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "app cat dofish       e,Elephant,gieraffe,,lion,zebra", ["app", "cat", "dofish", "e", "Elephant", "gieraffe", "lion", "zebra"])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "The quTick brown f the lazy The quThe quickbrown f the lazy dogicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog", ["The", "quTick", "brown", "f", "the", "lazy", "The", "quThe", "quickbrown", "f", "the", "lazy", "dogicThe", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdog"])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "   Theh quTicat dog, fishckf the lazy doyg     ", ["Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ",         ,The quickbrown  dobg", ["The", "quickbrown", "dobg"])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "The quTiThe queri tohe lazy dogk brown f,The quTick brgdogckf the lazy dog", ["The", "quTiThe", "queri", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdogckf", "the", "lazy", "dog"])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, " The quTickf the lazy dog The quick brown f the lazy dog ", ["The", "quTickf", "the", "lazy", "dog", "The", "quick", "brown", "f", "the", "lazy", "dog"])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "The qu  dog", ["The", "qu", "dog"])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "hello, l oworld", ["hello", "l", "oworld"])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ",The quTick bT,,,,he quick bro,wn fox jumps over tohe lazy dogrown f the lazy dog,", ["The", "quTick", "bT", "he", "quick", "bro", "wn", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "Elephant,         appl e,girTx xjumps over tohe lazy dogaffe,,lion,zebra", ["Elephant", "appl", "e", "girTx", "xjumps", "over", "tohe", "lazy", "dogaffe", "lion", "zebra"])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "       ", [])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "The quick ybrown f the lazy dog", ["The", "quick", "ybrown", "f", "the", "lazy", "dog"])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "One,two ,  three , fouOne,two ,  thre fourr", ["One", "two", "three", "fouOne", "two", "thre", "fourr"])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "cat dhofishne,two ,  three , four", ["cat", "dhofishne", "two", "three", "four"])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "cat dofiElephant,         a,ppl e,girTx xjumps over tohe lazy dogaffe,,lion,zebras", ["cat", "dofiElephant", "a", "ppl", "e", "girTx", "xjumps", "over", "tohe", "lazy", "dogaffe", "lion", "zebras"])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "TThe quTick brown f One,two ,  three , fourthe lazy doghe qck brown f the he quTickf the lazy dog   lazy dog", ["TThe", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "doghe", "qck", "brown", "f", "the", "he", "quTickf", "the", "lazy", "dog", "lazy", "dog"])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "hello,  woXUIrld", ["hello", "woXUIrld"])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, " hOne,two ,  three , foure quTickf thef lazy dog  ", ["hOne", "two", "three", "foure", "quTickf", "thef", "lazy", "dog"])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogyt dofis ,     ,", ["Hi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogyt", "dofis"])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "Theh quTicat diog, fishckf the lhazy The qucfTickf the lazy dogdoyg", ["Theh", "quTicat", "diog", "fishckf", "the", "lhazy", "The", "qucfTickf", "the", "lazy", "dogdoyg"])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "cat dog,  fish", ["cat", "dog", "fish"])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "         apple,", ["apple"])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "hHi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,llo,  wold", ["hHi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis", "llo", "wold"])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "hwoXUhIrld", ["hwoXUhIrld"])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "Hi, my    name   is John. How     are    you?   ", ["Hi", "my", "name", "is", "John.", "How", "are", "you?"])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "The,quick,brown,fox,jumps,over,the,lazy,dog.", ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "Two spaces after,  one space before  , and no spaces in between", ["Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "between"])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ",,,,,,No words, here,,,,,,", ["No", "words", "here"])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "   A  random    string    with     no    commas     or   spaces", ["A", "random", "string", "with", "no", "commas", "or", "spaces"])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "Amazing, how a sentence can change, meaning just by, adding or removing, commas!", ["Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "Multi\nline\nstring\nHello,\nworld!\n", ["Multi", "line", "string", "Hello", "world!"])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "President, John, F, Kennedy", ["President", "John", "F", "Kennedy"])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "The quick brown fox jumps over the lazy dog.", ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "ThisStringHasNoSpaces", ["ThisStringHasNoSpaces"])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "Muluti", ["Muluti"])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "   A  random    string    wiorth     no    commas     or   spaces", ["A", "random", "string", "wiorth", "no", "commas", "or", "spaces"])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "eB", ["eB"])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "   A  random    string    with      no    commas     or   spaces", ["A", "random", "string", "with", "no", "commas", "or", "spaces"])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "Multi\nline\n\nstring\nHello,\nworld!\n", ["Multi", "line", "string", "Hello", "world!"])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "Amazing, how a sentence can changee, meaning just by, adding or removing, commas!", ["Amazing", "how", "a", "sentence", "can", "changee", "meaning", "just", "by", "adding", "or", "removing", "commas!"])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "The quick brown fox jumps over the lazydog.", ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazydog."])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "The quick brown fox jumps over th e lazy dog.", ["The", "quick", "brown", "fox", "jumps", "over", "th", "e", "lazy", "dog."])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "The quick browner th e lazy dochangee,g.", ["The", "quick", "browner", "th", "e", "lazy", "dochangee", "g."])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "B", ["B"])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "change,", ["change"])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "is", ["is"])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "Multi\nline!\nstring\nHello,i\nworld!\n", ["Multi", "line!", "string", "Hello", "i", "world!"])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "th", ["th"])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "line", ["line"])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "you?", ["you?"])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "The quick brown fox jumps over change,the lazydog.", ["The", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog."])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "Mullti", ["Mullti"])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "   A  random    string    with      no    commas     or    spaces", ["A", "random", "string", "with", "no", "commas", "or", "spaces"])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "yMulti\nline!\nstring\nHello,i\nworld!\n?", ["yMulti", "line!", "string", "Hello", "i", "world!", "?"])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "line!", ["line!"])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "Hi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   ", ["Hi", "my", "name", "is", "A", "random", "string", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?"])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "space", ["space"])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "The quick brown fox jumps over tarelazy dog.", ["The", "quick", "brown", "fox", "jumps", "over", "tarelazy", "dog."])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "The quick browner th e lazy do changee,g.", ["The", "quick", "browner", "th", "e", "lazy", "do", "changee", "g."])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "BeB", ["BeB"])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "jumps", ["jumps"])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "   A  random    string    with      no    commas    r or   spaces", ["A", "random", "string", "with", "no", "commas", "r", "or", "spaces"])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "Hello,i", ["Hello", "i"])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "The quick brown fox jumpwiorths over tarelazy dog.", ["The", "quick", "brown", "fox", "jumpwiorths", "over", "tarelazy", "dog."])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "onwords,e", ["onwords", "e"])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "The quick brown fox jumps ovMultier tarelazy dog.", ["The", "quick", "brown", "fox", "jumps", "ovMultier", "tarelazy", "dog."])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "Amazing, how a sentence can change, meaning ovMultierjust by, adding or removing, commas!", ["Amazing", "how", "a", "sentence", "can", "change", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!"])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "just", ["just"])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "   A  random    string    wiorth     no    commases", ["A", "random", "string", "wiorth", "no", "commases"])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "Hi, my    name   is JohThe,quick,brown,fox,jumps,over,the,lazy,dog. you?   ", ["Hi", "my", "name", "is", "JohThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog.", "you?"])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "Helllol,", ["Helllol"])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "Hicommases, my    name   is John. How     are    you?   ", ["Hicommases", "my", "name", "is", "John.", "How", "are", "you?"])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "The quick b rown fox jumps over the lazy dog.", ["The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "   A  random    string    wiorth     no    commas     or   spacesth", ["A", "random", "string", "wiorth", "no", "commas", "or", "spacesth"])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "The qmpwiorths over tarelazy dog.", ["The", "qmpwiorths", "over", "tarelazy", "dog."])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "NWUyMDWJAr", ["NWUyMDWJAr"])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "   A  random    string    with      no    commas     or   spacesNWUyMDWJAr", ["A", "random", "string", "with", "no", "commas", "or", "spacesNWUyMDWJAr"])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "HellloThe quick brown fox jumps over tarelazy dog.", ["HellloThe", "quick", "brown", "fox", "jumps", "over", "tarelazy", "dog."])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "spacesNWUyMDDWJAr", ["spacesNWUyMDDWJAr"])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "ladzydog.", ["ladzydog."])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "Amazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!", ["Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.", "or", "removing", "commas!!"])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "The quick b rown fox jumps over the lazy dog.commases", ["The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commases"])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "iis", ["iis"])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "dog.commases", ["dog.commases"])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "justt", ["justt"])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "spaces", ["spaces"])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "   A  rand om    string    with      no    commas     or with", ["A", "rand", "om", "string", "with", "no", "commas", "or", "with"])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "Multi\nline\nstring\nHi,rld!\n", ["Multi", "line", "string", "Hi", "rld!"])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "John.", ["John."])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "The quick browneer th e lazy dochangee,g.", ["The", "quick", "browneer", "th", "e", "lazy", "dochangee", "g."])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "The quick browner th e lazy randdocPresident, John, F, Kennedyhangee,.", ["The", "quick", "browner", "th", "e", "lazy", "randdocPresident", "John", "F", "Kennedyhangee", "."])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "HellloThe quickx brown fox jumps over tarelazy tarelazydog.", ["HellloThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog."])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "Hi, my    name   is J you?   ", ["Hi", "my", "name", "is", "J", "you?"])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "after,", ["after"])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "TwoB", ["TwoB"])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "quickx", ["quickx"])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "   A  random    string    wiorth     no    commas", ["A", "random", "string", "wiorth", "no", "commas"])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tarelazy dog.", ["TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tarelazy", "dog."])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "the", ["the"])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "yldadzydoJohn,", ["yldadzydoJohn"])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "in", ["in"])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "cmyTwwoe,", ["cmyTwwoe"])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "The qmpwiorths over tarelazy dog.changee,g.", ["The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g."])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "Multi\nline\nstring\nHwords,\n", ["Multi", "line", "string", "Hwords"])
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "The quick browner th e lazqy dochangee,g.", ["The", "quick", "browner", "th", "e", "lazqy", "dochangee", "g."])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "H   A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ", ["H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "are", "you?"])
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "Hicommases, my    name   is are    you?   ", ["Hicommases", "my", "name", "is", "are", "you?"])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "The quick b rown fox jumps oveor the lazy dog.", ["The", "quick", "b", "rown", "fox", "jumps", "oveor", "the", "lazy", "dog."])
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "    A  random    string    with      no    comtmas     or    spaces", ["A", "random", "string", "with", "no", "comtmas", "or", "spaces"])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "cThe quick browner th e lazy dochangee,g.ommas", ["cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"])
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "jumpwiorths", ["jumpwiorths"])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "Two spaces after,  one space before  , and no speaces in between", ["Two", "spaces", "after", "one", "space", "before", "and", "no", "speaces", "in", "between"])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "Hi,rld!", ["Hi", "rld!"])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "spacesThe quick browneer Uth e lazy dochangee,g.NWUyMDDWJAr", ["spacesThe", "quick", "browneer", "Uth", "e", "lazy", "dochangee", "g.NWUyMDDWJAr"])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "The", ["The"])
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "MAmazing, how a sentencse can change, meaning just by, adding or removing, commas!uluti", ["MAmazing", "how", "a", "sentencse", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!uluti"])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"])
    puts "ok 196 HEP_OK_TOKEN"
    check(197, ",ThisStringHasNNoSpaces,,,,,No words, here,,,,,,", ["ThisStringHasNNoSpaces", "No", "words", "here"])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareadding", ["TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareadding"])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "MAmazing, how a sentencse cant by, adding or removing, commas!uluti", ["MAmazing", "how", "a", "sentencse", "cant", "by", "adding", "or", "removing", "commas!uluti"])
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "ThTHello,e", ["ThTHello", "e"])
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "The qmpwiorths ovchange,theer tarelazy dogwords,ngee,g.", ["The", "qmpwiorths", "ovchange", "theer", "tarelazy", "dogwords", "ngee", "g."])
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "ujumps", ["ujumps"])
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "do", ["do"])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "Hi, my    nam e   is J you?   ", ["Hi", "my", "nam", "e", "is", "J", "you?"])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "on", ["on"])
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "Multi\nl\nstring\nHello,\nworld!\n", ["Multi", "l", "string", "Hello", "world!"])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rld!\n", ["Multi", "line", "strin", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rld!"])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "yldadzydoJowithhn,", ["yldadzydoJowithhn"])
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "lninie!", ["lninie!"])
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "Hi, my    name   is John. How     oare    you?   ", ["Hi", "my", "name", "is", "John.", "How", "oare", "you?"])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "lniniie!", ["lniniie!"])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "or", ["or"])
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "The quick browner th e lazy randdocPresident, John, F,n Kennedyhangee,.", ["The", "quick", "browner", "th", "e", "lazy", "randdocPresident", "John", "F", "n", "Kennedyhangee", "."])
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "are", ["are"])
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "H", ["H"])
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "   A  random    string    wiorth     no    c ommas     or   spaces", ["A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spaces"])
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "by,", ["by"])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "Hi, my    name   is J you   ", ["Hi", "my", "name", "is", "J", "you"])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "The quick brown fox jumpzs over th e lazy dog.", ["The", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lazy", "dog."])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "HellloThe quiUthx jumps over tarelazy dog.", ["HellloThe", "quiUthx", "jumps", "over", "tarelazy", "dog."])
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "uThe quick brown fox jumpzs over th e lazy dog.jumps", ["uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lazy", "dog.jumps"])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "chhownge,", ["chhownge"])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "linee", ["linee"])
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "   A  random    string    with      no    commwords,as     or   spaces", ["A", "random", "string", "with", "no", "commwords", "as", "or", "spaces"])
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "nlniniie!", ["nlniniie!"])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, " A  ", ["A"])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "you??", ["you??"])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "jumpwiordog.ths", ["jumpwiordog.ths"])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "Two spaces after,  one space before s , and no speaces in between", ["Two", "spaces", "after", "one", "space", "before", "s", "and", "no", "speaces", "in", "between"])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "ThTH   A  random    string    with      no    commas     or   spacesello,e", ["ThTH", "A", "random", "string", "with", "no", "commas", "or", "spacesello", "e"])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "BB", ["BB"])
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "The quick b rown fox jumps oazy dog.", ["The", "quick", "b", "rown", "fox", "jumps", "oazy", "dog."])
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "om", ["om"])
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "ThTHrownello,e", ["ThTHrownello", "e"])
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown fdog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "comma", "quick", "brown", "fdog.ses"])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "spacesu?", ["spacesu?"])
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "yldadzydcommas!uluti,", ["yldadzydcommas!uluti"])
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH", ["Multi", "line", "strin", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"])
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "The quick brown fox jumg.", ["The", "quick", "brown", "fox", "jumg."])
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "chhowngec,", ["chhowngec"])
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "rdandom", ["rdandom"])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "wiorth", ["wiorth"])
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "meaning", ["meaning"])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, ",,,,,,No words, her,e,,,,,,", ["No", "words", "her", "e"])
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "Amazing, how a sentence can change, meaning just by, addinhg or removing, comma!", ["Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addinhg", "or", "removing", "comma!"])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "rdmandom", ["rdmandom"])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "John,", ["John"])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "rown", ["rown"])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "Multi\nline\nstrHwords,\n", ["Multi", "line", "strHwords"])
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing", ["TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ing"])
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "ynldadzydoJohn,", ["ynldadzydoJohn"])
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "and", ["and"])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "dog.H", ["dog.H"])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "s", ["s"])
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tt", ["jusAmazing", "how", "a", "sentence", "can", "cnamehange", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!tt"])
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown cThefdog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "comma", "quick", "brown", "cThefdog.ses"])
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "sentence", ["sentence"])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "n.", ["n."])
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "cheange,", ["cheange"])
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "no", ["no"])
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "Homicommases, my    name   is are    you?   ", ["Homicommases", "my", "name", "is", "are", "you?"])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "brown", ["brown"])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "TThTH", ["TThTH"])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "changee,g.", ["changee", "g."])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ",,,,,,No", ["No"])
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "spacesNDWUyMDDWJAr", ["spacesNDWUyMDDWJAr"])
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "Multid\nline\nstring\nHello,\nworld!\n", ["Multid", "line", "string", "Hello", "world!"])
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "you?o?", ["you?o?"])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "   A  random    string    wiorth  ThTHello,e   no    c ommas     or   spaces", ["A", "random", "string", "wiorth", "ThTHello", "e", "no", "c", "ommas", "or", "spaces"])
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "eBThTHello,e", ["eBThTHello", "e"])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "cheangeg,", ["cheangeg"])
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "yo", ["yo"])
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "showu?", ["showu?"])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "spsaces", ["spsaces"])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ", ["H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "are", "you?"])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "dog.comyldadzydcommas!uluti,mases", ["dog.comyldadzydcommas!uluti", "mases"])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!umg.cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.", "or", "removing", "commas!!umg.cheangeg"])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "BrandomeB", ["BrandomeB"])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "   A  random    string    with       no    commas     or   spaces", ["A", "random", "string", "with", "no", "commas", "or", "spaces"])
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "The qu ick b rown fox jumps over the lazy dog.commases", ["The", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commases"])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "Bra", ["Bra"])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "iiis", ["iiis"])
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "rdmandoom", ["rdmandoom"])
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "words,", ["words"])
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "spacesNDWUyMDDWJAspacesNDWUyMDDWJArr", ["spacesNDWUyMDDWJAspacesNDWUyMDDWJArr"])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "Multi\nlinjumpzs\nworld!\n", ["Multi", "linjumpzs", "world!"])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "i", ["i"])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "browns", ["browns"])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "how", ["how"])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "cThe quchange,theick browner th e lazy dochangee,g.ommas", ["cThe", "quchange", "theick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "change.e,g.", ["change.e", "g."])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "rThe quick brown fox jumps over change,the lazydog.dmandoom", ["rThe", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog.dmandoom"])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "lninile!", ["lninile!"])
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH", ["Multi", "line", "strin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"])
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "sshowu?", ["sshowu?"])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "   A  random    string    wiorth  ThTHello,e comma!  no    c ommas     or   spaces", ["A", "random", "string", "wiorth", "ThTHello", "e", "comma!", "no", "c", "ommas", "or", "spaces"])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "jumpzs", ["jumpzs"])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "quiUthx", ["quiUthx"])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "o", ["o"])
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "commas!!", ["commas!!"])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "commas!", ["commas!"])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "   A  random    string    with     no    commas     or   spacesNWUyMDWJAr", ["A", "random", "string", "with", "no", "commas", "or", "spacesNWUyMDWJAr"])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "cThe quick browniiiser th angee,g.ommas", ["cThe", "quick", "browniiiser", "th", "angee", "g.ommas"])
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "l   A  random    string    wiorth     no    commas     or   spacesth", ["l", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesth"])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "sentesnce", ["sentesnce"])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "brn", ["brn"])
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "cThe theick browner th e lazy dochangee,gn.ommasThTH", ["cThe", "theick", "browner", "th", "e", "lazy", "dochangee", "gn.ommasThTH"])
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "cnamehange,", ["cnamehange"])
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "oveor", ["oveor"])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "taMultireaddHi,", ["taMultireaddHi"])
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "rdmandoHello,", ["rdmandoHello"])
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "Multi\nline\nstring\nHi,rd!\n", ["Multi", "line", "string", "Hi", "rd!"])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "commasAmazing,", ["commasAmazing"])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "BBThe qmpwiorths over tarelazy dog.changee,g.", ["BBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g."])
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "spacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJAr", ["spacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMDDWJAr"])
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "FLoaost", ["FLoaost"])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "before", ["before"])
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "namouu?", ["namouu?"])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "   A  random    string    with      no    c", ["A", "random", "string", "with", "no", "c"])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "The qmpwiorlazy dog.", ["The", "qmpwiorlazy", "dog."])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "sadding", ["sadding"])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "uThe quick brown fox jumpzs oveth e lazy dog.jumps", ["uThe", "quick", "brown", "fox", "jumpzs", "oveth", "e", "lazy", "dog.jumps"])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "Hi, my    name   is John. How   i  oare    you?   ", ["Hi", "my", "name", "is", "John.", "How", "i", "oare", "you?"])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "cThe quick browner th e lazy dochangee,g.omm,as", ["cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "as"])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "tarelazy", ["tarelazy"])
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "inor", ["inor"])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "wBBTheith", ["wBBTheith"])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "spaace", ["spaace"])
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "Multi\nline\nstTherHwords,r\n", ["Multi", "line", "stTherHwords", "r"])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "orHi,", ["orHi"])
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "yo   A  random    string    wiorth     no    commas???", ["yo", "A", "random", "string", "wiorth", "no", "commas???"])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "quick", ["quick"])
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How  spaace   are    you?u   ", ["H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u"])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "adding", ["adding"])
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "jumThe qu ick b rown fox jumps over the lazy dog.commasespzzs", ["jumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzs"])
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "The quick b rown fox quickjumps over the lazy dog.", ["The", "quick", "b", "rown", "fox", "quickjumps", "over", "the", "lazy", "dog."])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "spFLoaostacesNDWUyMDDWJAr", ["spFLoaostacesNDWUyMDDWJAr"])
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "oazy", ["oazy"])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "dochangee,g.ommas", ["dochangee", "g.ommas"])
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "sho?wu?", ["sho?wu?"])
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "tTwo spaces after,  one space before  , and no spaces in betweenh", ["tTwo", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "betweenh"])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "yMulti\nline!\nstrin!g\nHello,i\nworld!\n?", ["yMulti", "line!", "strin!g", "Hello", "i", "world!", "?"])
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "Two spaces aaf,ter,  one space before  , and no speaces in between", ["Two", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "between"])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "o   A  random    string    wiorth     no    commases", ["o", "A", "random", "string", "wiorth", "no", "commases"])
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "brlineen", ["brlineen"])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "The quick brown fox jumps over tqhe lazydog.", ["The", "quick", "brown", "fox", "jumps", "over", "tqhe", "lazydog."])
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "JohThe,quick,brown,fox,jumps,over,the,lazy,dog.", ["JohThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "dochangee,g.", ["dochangee", "g."])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "The,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.", ["The", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog."])
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "juust", ["juust"])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "   A  random    string    with     n o    commas     or   spaces", ["A", "random", "string", "with", "n", "o", "commas", "or", "spaces"])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "   A  random    string    wiorth  ThTHelo,e comma!  no    c ommas browner    or   spaces", ["A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "spacesu?,,,No", ["spacesu?", "No"])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "ii", ["ii"])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "Homicommases, my    name   is are    you", ["Homicommases", "my", "name", "is", "are", "you"])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "brlJohn.bineen", ["brlJohn.bineen"])
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "youlniniie!?o?", ["youlniniie!?o?"])
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "sadspacesNWUyMDWHellloThe quickx brown fox jumps over tarelazy tarelazydog.JArding", ["sadspacesNWUyMDWHellloThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog.JArding"])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "s!!", ["s!!"])
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "beore", ["beore"])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "spa   A  random    string    wiorth     no    c ommas     or   spacesace", ["spa", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesace"])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "iThe quick brown fox jumps ovMultier tarelazy dog.", ["iThe", "quick", "brown", "fox", "jumps", "ovMultier", "tarelazy", "dog."])
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "n", ["n"])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "l   A  random    string    wiorth     no    commas     or   spaesth", ["l", "A", "random", "string", "wiorth", "no", "commas", "or", "spaesth"])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangee,g. or removing, commas!!umg.cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangee", "g.", "or", "removing", "commas!!umg.cheangeg"])
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "change,jumpwiths", ["change", "jumpwiths"])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "   A  random    string    with      no    commas     or   spaceTheHi, mry    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ingsNWUyMDWJAr", ["A", "random", "string", "with", "no", "commas", "or", "spaceTheHi", "mry", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ingsNWUyMDWJAr"])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "cochange,themmas!!", ["cochange", "themmas!!"])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "tTwo spaces after,and no spaces in betweenh", ["tTwo", "spaces", "after", "and", "no", "spaces", "in", "betweenh"])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "MAmazing,", ["MAmazing"])
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "The quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog.", ["The", "quick", "browspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "?", ["?"])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "   A  rand om   i string    with      no    commas     or with", ["A", "rand", "om", "i", "string", "with", "no", "commas", "or", "with"])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brown fdog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "withrown", "fno", "comma", "quick", "brown", "fdog.ses"])
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "ulazy", ["ulazy"])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "tTwo", ["tTwo"])
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "rdmaoom", ["rdmaoom"])
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "HelloH,i", ["HelloH", "i"])
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "arBBThe qmpwiorths over tarelazy dog.changee,g.e", ["arBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.e"])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "Mulluti", ["Mulluti"])
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "Two spaces after,  one space before  , and no speaces in sbetween", ["Two", "spaces", "after", "one", "space", "before", "and", "no", "speaces", "in", "sbetween"])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "e", ["e"])
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "onon", ["onon"])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "seHellloThe quiUthx jumps over tarelazy dog.ntesnce", ["seHellloThe", "quiUthx", "jumps", "over", "tarelazy", "dog.ntesnce"])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "ooazy", ["ooazy"])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "   A  random    string    with      no    commwords,as     The qmpwiorths over tarelazy dog.changee,g.or   spaces", ["A", "random", "string", "with", "no", "commwords", "as", "The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.or", "spaces"])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "oare", ["oare"])
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "Hhe", ["Hhe"])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH", ["Multi", "line", "strin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hig", "rtld!", "H"])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "yo   A  random    string c   wiorth     no    commas???", ["yo", "A", "random", "string", "c", "wiorth", "no", "commas???"])
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "   A  random    string    with  ddHi, my    nam e   is J you?   ingsNWUyMDWJAr", ["A", "random", "string", "with", "ddHi", "my", "nam", "e", "is", "J", "you?", "ingsNWUyMDWJAr"])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "random", ["random"])
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "H   A  rand om    string    with      no     commas     or Hwithicommases, my    name   is John. How     are    you?   ", ["H", "A", "rand", "om", "string", "with", "no", "commas", "or", "Hwithicommases", "my", "name", "is", "John.", "How", "are", "you?"])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no h   comma  quick brown cThefdog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "h", "comma", "quick", "brown", "cThefdog.ses"])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "nrandon", ["nrandon"])
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "sbetween", ["sbetween"])
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"])
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "jumThe", ["jumThe"])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "FLspacesTheoaost", ["FLspacesTheoaost"])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, " e  A  rand ocommas     or with", ["e", "A", "rand", "ocommas", "or", "with"])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "President,", ["President"])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "Hello,", ["Hello"])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "jumg.", ["jumg."])
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "ocommams", ["ocommams"])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "commas???lniniie!", ["commas???lniniie!"])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "angee,g.ommas", ["angee", "g.ommas"])
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "broowns", ["broowns"])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "FWR", ["FWR"])
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "quicckx", ["quicckx"])
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "The quick browsl   A  random    string    wiorth     no    commas     or   spacesthpacesNWUyMDDWJArn fox jumps over th e lazy dog.", ["The", "quick", "browsl", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthpacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, ",,,,,,,No words, here,,,,,,", ["No", "words", "here"])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "   A  random    string    with      no    commwords,as     odr   spaces", ["A", "random", "string", "with", "no", "commwords", "as", "odr", "spaces"])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "President,yldadzydoJowithhn, John, F, her,e,,,,,,Kennedy", ["President", "yldadzydoJowithhn", "John", "F", "her", "e", "Kennedy"])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "yldadzydog.jumpslydoJowithhn,", ["yldadzydog.jumpslydoJowithhn"])
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "Hellloll,", ["Hellloll"])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "Two spaces after,  one spaces beforfe  , and no spaces in beMulti\nline\nstring\nHwords,\ntween", ["Two", "spaces", "after", "one", "spaces", "beforfe", "and", "no", "spaces", "in", "beMulti", "line", "string", "Hwords", "tween"])
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "   A  random    string    wiorth  ThTHelo,e comma!  no   c ommas browner    or   spaces", ["A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"])
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "br   A  random    string    with      no    dcoowns", ["br", "A", "random", "string", "with", "no", "dcoowns"])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, ",", [])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "nn", ["nn"])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "H    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   ", ["H", "A", "rand", "om", "string", "with", "no", "her", "e", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u"])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "commasMullti!!", ["commasMullti!!"])
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg.cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg.cheangeg"])
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "cThe theick browner th e lazy l   A  random    string    wiorth     no    commas     or   spaesthdochanngee,gn.ommasThTH", ["cThe", "theick", "browner", "th", "e", "lazy", "l", "A", "random", "string", "wiorth", "no", "commas", "or", "spaesthdochanngee", "gn.ommasThTH"])
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "The qfuick brown fox jumg.", ["The", "qfuick", "brown", "fox", "jumg."])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "commas!!umg.cheangeg,", ["commas!!umg.cheangeg"])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "taHelloH,iMultireaddHi,", ["taHelloH", "iMultireaddHi"])
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "youlniniie!?o?   A  random    string    with      no    commwords,as     or   spaces", ["youlniniie!?o?", "A", "random", "string", "with", "no", "commwords", "as", "or", "spaces"])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "John.inor", ["John.inor"])
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "oyo", ["oyo"])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "The quick brown fox jumps over the lazyy dog.", ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazyy", "dog."])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "TheHi, my    name   is John. How     are    y ou?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing", ["TheHi", "my", "name", "is", "John.", "How", "are", "y", "ou?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ing"])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "ThTHelo,e", ["ThTHelo", "e"])
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg", ".cheangeg"])
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "The qmpwiorths ovchange,withs,ngee,g.", ["The", "qmpwiorths", "ovchange", "withs", "ngee", "g."])
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "oyoo", ["oyoo"])
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "Hi,rd!", ["Hi", "rd!"])
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "Two spaces after,  one space before  , andspFLoaostacesNDWUyMDDWJArspeaces in between", ["Two", "spaces", "after", "one", "space", "before", "andspFLoaostacesNDWUyMDDWJArspeaces", "in", "between"])
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "The quick b rown fox jumps over the lazy dmases", ["The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dmases"])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "yldadzydog.jumpslydoJowthhnu,", ["yldadzydog.jumpslydoJowthhnu"])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "spaesth", ["spaesth"])
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "The qmpwiorths ovchange,withs,ngee,g.Hi,rd!", ["The", "qmpwiorths", "ovchange", "withs", "ngee", "g.Hi", "rd!"])
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "cThe quick browner th e lazy dochangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas", ["cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmas"])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "HigarBBThe qmpwiorths over tarelazy dog.changee,g.e,rtld!", ["HigarBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.e", "rtld!"])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "adnd", ["adnd"])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "jarBBTheuust", ["jarBBTheuust"])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "jummps", ["jummps"])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "F,n", ["F", "n"])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsases"])
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "dog.cogmmases", ["dog.cogmmases"])
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "   A  random    string    wiorth  ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo,e comma!  no   c ommas browner    or   spaces", ["A", "random", "string", "wiorth", "ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "linee!", ["linee!"])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "Hicommases,", ["Hicommases"])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "nTLxTIkG", ["nTLxTIkG"])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "cTehe quick browner th e lazy dochangee,g.ommas", ["cTehe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"])
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string  ThTHuick brown fox jumpwiorths over tsases", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "ThTHuick", "brown", "fox", "jumpwiorths", "over", "tsases"])
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiortyhs over tarelazy dog.", ["TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiortyhs", "over", "tarelazy", "dog."])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "cnamehangrandome,", ["cnamehangrandome"])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "cThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas", ["cThe", "quick", "browner", "th", "e", "lazy", "docahangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmas"])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "ce", ["ce"])
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "sa", ["sa"])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "oo", ["oo"])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "MAmazing, how a sentencse can change, meaningb just by, addin!ulunti", ["MAmazing", "how", "a", "sentencse", "can", "change", "meaningb", "just", "by", "addin!ulunti"])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "TheHi, my    name   is John. How     are    aryou?    quick brown fox jumpwiortyhs over tarelazy dog.", ["TheHi", "my", "name", "is", "John.", "How", "are", "aryou?", "quick", "brown", "fox", "jumpwiortyhs", "over", "tarelazy", "dog."])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "ddHi,", ["ddHi"])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "   A  random    string    with      no    commwords,as The quick browneer th e lazy dochangee,g.    The qmpwiorths over tarelazy dog.changee,g.or   spaces", ["A", "random", "string", "with", "no", "commwords", "as", "The", "quick", "browneer", "th", "e", "lazy", "dochangee", "g.", "The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.or", "spaces"])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "dog.commaTheHi, my    name   is John. xHow     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases", ["dog.commaTheHi", "my", "name", "is", "John.", "xHow", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsases"])
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr", ["spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr"])
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "rddandom", ["rddandom"])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "lin", ["lin"])
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJArwngec,", ["chspacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMDDWJArwngec"])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "lazydog.", ["lazydog."])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "ovchange,theer", ["ovchange", "theer"])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "theick", ["theick"])
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "The quick brown fox jumps over th e l dog.", ["The", "quick", "brown", "fox", "jumps", "over", "th", "e", "l", "dog."])
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "b", ["b"])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "cheangMulti\nline!\nstring\nHello,i\nworld!\ne,", ["cheangMulti", "line!", "string", "Hello", "i", "world!", "e"])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "Hello,rds,ngee,g.", ["Hello", "rds", "ngee", "g."])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "saspa   A  random    string    wiorth     no    c ommas     or   spacesacedding", ["saspa", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesacedding"])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "JohThe,quick,brown,fox,jumps,over,the,tlazy,dog.", ["JohThe", "quick", "brown", "fox", "jumps", "over", "the", "tlazy", "dog."])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps", ["uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "name", "is", "A", "random", "string", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?", "azy", "dog.jumps"])
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "The qmpwiorths over tarickelazy dog.changee,g.", ["The", "qmpwiorths", "over", "tarickelazy", "dog.changee", "g."])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, " AMulti\nline\nstTherHwords,r\n  ", ["AMulti", "line", "stTherHwords", "r"])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string   Multi\nline\n\nstring\nHello,\nworld!\n wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps", ["uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "name", "is", "A", "random", "string", "Multi", "line", "string", "Hello", "world!", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?", "azy", "dog.jumps"])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "iiiis", ["iiiis"])
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "   A  randomstrHwords,    string    with      no    commas    r or   spaces", ["A", "randomstrHwords", "string", "with", "no", "commas", "r", "or", "spaces"])
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "yo   A  randomas???", ["yo", "A", "randomas???"])
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "spsacesTheHi, my    name   is John.The quick b rown fox quickjumps over the lazy dog.readding", ["spsacesTheHi", "my", "name", "is", "John.The", "quick", "b", "rown", "fox", "quickjumps", "over", "the", "lazy", "dog.readding"])
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "commas???lnine!", ["commas???lnine!"])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "dog.", ["dog."])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "The quick brown fox jueBThTHello,emps over change,the lazydog.", ["The", "quick", "brown", "fox", "jueBThTHello", "emps", "over", "change", "the", "lazydog."])
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "spa", ["spa"])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "dog.commaTheHi, my    name   is John. How  Two spaces after,  one space before  , and no spaces in between   are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "between", "are", "yo", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "yMulti", ["yMulti"])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "ingsNWUyMDWJAr", ["ingsNWUyMDWJAr"])
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "The quick brown fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.", ["The", "quick", "brown", "fox", "jumps", "over", "tarelazy", "doTwo", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "betweeng."])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "omas", ["omas"])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "uHjumThe", ["uHjumThe"])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "aaf,ter,", ["aaf", "ter"])
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tquickxtUth", ["jusAmazing", "how", "a", "sentence", "can", "cnamehange", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!tquickxtUth"])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, ",T", ["T"])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "rom", ["rom"])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "dog.changee,g.yMDDWJAr", ["dog.changee", "g.yMDDWJAr"])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "ldog.changee,g.yMDDWJArwngec,zydog.", ["ldog.changee", "g.yMDDWJArwngec", "zydog."])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commatTwosAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangm!!umg .cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commatTwosAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangm!!umg", ".cheangeg"])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "yMulti\nline!\nstring\nHecThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmasloyolo,i\nworld!\n?", ["yMulti", "line!", "string", "HecThe", "quick", "browner", "th", "e", "lazy", "docahangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmasloyolo", "i", "world!", "?"])
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "lazy", ["lazy"])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "Multi\nline\nstTheerHwords,r\n", ["Multi", "line", "stTheerHwords", "r"])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "Amazing, how a sentence can change, meaning ovMultspeacesierjust by, adding or removing, commas!", ["Amazing", "how", "a", "sentence", "can", "change", "meaning", "ovMultspeacesierjust", "by", "adding", "or", "removing", "commas!"])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "yMulti\nline!\nstring\nHello,i\nworl!\n?", ["yMulti", "line!", "string", "Hello", "i", "worl!", "?"])
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "F,", ["F"])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brs", ["dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "withrown", "fno", "comma", "quick", "brs"])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths ov er tareaddHi, my  jusAmazing,  nam e   is J you?   ing", ["TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "ov", "er", "tareaddHi", "my", "jusAmazing", "nam", "e", "is", "J", "you?", "ing"])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "The quick  b rown fox jumps over the lazy dog.", ["The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "eBThTHelleo,e", ["eBThTHelleo", "e"])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "cTehe", ["cTehe"])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "Ammazing, how a sentence can changee, meaning just by, adding or removing, commas!", ["Ammazing", "how", "a", "sentence", "can", "changee", "meaning", "just", "by", "adding", "or", "removing", "commas!"])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "h", ["h"])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMtDDWJArwngec,", ["chspacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMtDDWJArwngec"])
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "jumpwiortyhs", ["jumpwiortyhs"])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "Hi, my    nameonon   is J you?   ", ["Hi", "my", "nameonon", "is", "J", "you?"])
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "Two spaces after,  one spaces beforfe  , and no saces in beMulti\nline\nstring\nHwords,\ntween", ["Two", "spaces", "after", "one", "spaces", "beforfe", "and", "no", "saces", "in", "beMulti", "line", "string", "Hwords", "tween"])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "ohvchange,tMulti\nlinjumpzs\nworld!\nheer", ["ohvchange", "tMulti", "linjumpzs", "world!", "heer"])
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "eBtarickelazy", ["eBtarickelazy"])
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "yldadzydog.jumpslydoJowithhnn,", ["yldadzydog.jumpslydoJowithhnn"])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "hth", ["hth"])
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "The qmpwiortths ovchange,withs,TwoBngee,g.Hi,rd!", ["The", "qmpwiortths", "ovchange", "withs", "TwoBngee", "g.Hi", "rd!"])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "Hicommases, my    namem   is are    you?   ", ["Hicommases", "my", "namem", "is", "are", "you?"])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "uThe quick brown fox jumpzs over th e lHi, my    namer   is   A  random    string    witTwo spaces ohn. How     are    you?   azy dog.jumps", ["uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "namer", "is", "A", "random", "string", "witTwo", "spaces", "ohn.", "How", "are", "you?", "azy", "dog.jumps"])
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "cThe q,uick browner th e lazy dochangee,g.omm,as", ["cThe", "q", "uick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "as"])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "comminors???", ["comminors???"])
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "dog.changee,youlniniie!?o?g.yMDDWJAr", ["dog.changee", "youlniniie!?o?g.yMDDWJAr"])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "Multi\nline\nstrin   A  random    string    th     no    commas     or   spacesthg\nHi,rtld!\nH", ["Multi", "line", "strin", "A", "random", "string", "th", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "Multi\nline\nstring\nHello,qmpwiorths\nworld!\n", ["Multi", "line", "string", "Hello", "qmpwiorths", "world!"])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "browsl", ["browsl"])
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "   A  random    string    wiorth  ThTHelo,e comma!  no   c oarBBThe qmpwiorths over tarelazy dog.changee,g.emmas browner    or   spaces", ["A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "oarBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.emmas", "browner", "or", "spaces"])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "comminmors???", ["comminmors???"])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "F,,n", ["F", "n"])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "yyQwaoYdS", ["yyQwaoYdS"])
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "you?y?", ["you?y?"])
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "browner", ["browner"])
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "kquickcommas???lniniie!", ["kquickcommas???lniniie!"])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "   A  rand om   i string    with      no   commas     or with", ["A", "rand", "om", "i", "string", "with", "no", "commas", "or", "with"])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "shbeMulti?wu?", ["shbeMulti?wu?"])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "brli A  neen", ["brli", "A", "neen"])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "spacesNDWUThe", ["spacesNDWUThe"])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "HelllroThe quickx brown fox jumps over tarelazy tarelazydog.", ["HelllroThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog."])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "ThTH   A  random     string    with      no    commas     or   spacesello,e", ["ThTH", "A", "random", "string", "with", "no", "commas", "or", "spacesello", "e"])
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "spacesThe quick browneeWr Uth e lazy dochangee,g.NWUyMDDWJArdog.H", ["spacesThe", "quick", "browneeWr", "Uth", "e", "lazy", "dochangee", "g.NWUyMDDWJArdog.H"])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "ntesn", ["ntesn"])
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "saddiang", ["saddiang"])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "BBThe", ["BBThe"])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "HecThe", ["HecThe"])
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "nam", ["nam"])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "cMulti\nline\nstTherHwords,r\nommas!", ["cMulti", "line", "stTherHwords", "r", "ommas!"])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "noiin", ["noiin"])
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "eBThTHelloh,e", ["eBThTHelloh", "e"])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "The quick brown fox jumpsThe quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog. over the lazy dog.", ["The", "quick", "brown", "fox", "jumpsThe", "quick", "browspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog.", "over", "the", "lazy", "dog."])
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "randomas???", ["randomas???"])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "thebrliick", ["thebrliick"])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "cnamehangeThe quick brown fox jumps over change,the lazydog.,", ["cnamehangeThe", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog."])
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "Homicommase s, my    name   is are    youbetween?   ", ["Homicommase", "s", "my", "name", "is", "are", "youbetween?"])
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "The,ThisStringHasNNoSpaces,,,,,No words, here,,,,,, quick .cheangeg,brown fox jumps over th e l dog.", ["The", "ThisStringHasNNoSpaces", "No", "words", "here", "quick", ".cheangeg", "brown", "fox", "jumps", "over", "th", "e", "l", "dog."])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "eHi, my   i namck,brown,fox,jumps,over,the,lazy,dog. you?   zy", ["eHi", "my", "i", "namck", "brown", "fox", "jumps", "over", "the", "lazy", "dog.", "you?", "zy"])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "removing,", ["removing"])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "Raav", ["Raav"])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "ThTTHelo,e", ["ThTTHelo", "e"])
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "namem", ["namem"])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "sbetwecTeheen", ["sbetwecTeheen"])
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "heer", ["heer"])
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "ujummThe qfuick brown fox jumg.ps", ["ujummThe", "qfuick", "brown", "fox", "jumg.ps"])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "ck browner th e lazy dochangee,g.ommas", ["ck", "browner", "th", "e", "lazy", "dochangee", "g.ommas"])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "zy", ["zy"])
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "The quick bsrowspacesNWUyMDDWJArn fox jumps over th e lazy dog.", ["The", "quick", "bsrowspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."])
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "cnaranddocPresident,mehange,", ["cnaranddocPresident", "mehange"])
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "upjumps", ["upjumps"])
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "cThe quick browniiiser th you?uangee,g.ommas", ["cThe", "quick", "browniiiser", "th", "you?uangee", "g.ommas"])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "ing", ["ing"])
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "bbrlJohn.binee", ["bbrlJohn.binee"])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "hnoiin", ["hnoiin"])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "   A  random    string    with      no    commwords,asver tarelazy dog.changee,g.or   spaces", ["A", "random", "string", "with", "no", "commwords", "asver", "tarelazy", "dog.changee", "g.or", "spaces"])
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "cnamcehange,", ["cnamcehange"])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, ",,,,,,N,o", ["N", "o"])
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "The quick browne fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.", ["The", "quick", "browne", "fox", "jumps", "over", "tarelazy", "doTwo", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "betweeng."])
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "!s!s!", ["!s!s!"])
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "ss", ["ss"])
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "Multi\nline\nstrbrowslin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH", ["Multi", "line", "strbrowslin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hig", "rtld!", "H"])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "betweeng.", ["betweeng."])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "brThe quick b rown fox jumps over the lazy dog.n", ["brThe", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.n"])
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "seHelllThe quick browner th e lazy do changee,g.oThe", ["seHelllThe", "quick", "browner", "th", "e", "lazy", "do", "changee", "g.oThe"])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "sbbetwecTeheen", ["sbbetwecTeheen"])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "randomstrHwords,", ["randomstrHwords"])
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "Hi, my    name  you?   ", ["Hi", "my", "name", "you?"])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "ladzydoga.", ["ladzydoga."])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "ovchange,withs,ngee,g.Hi,rd!", ["ovchange", "withs", "ngee", "g.Hi", "rd!"])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "jumpwiorF,ntyhs", ["jumpwiorF", "ntyhs"])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "iiicommas!ulutiis", ["iiicommas!ulutiis"])
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "BrH    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   spaacea", ["BrH", "A", "rand", "om", "string", "with", "no", "her", "e", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u", "spaacea"])
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "sshoHhew?", ["sshoHhew?"])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "oom", ["oom"])
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "dstTherHwords,r", ["dstTherHwords", "r"])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "cheangge,", ["cheangge"])
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entecThe quick browner th e lazy dochangee,g.omm,asaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,", ["The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entecThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "asaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg", ".cheangeg"])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "The qmpwioBBrths over tarelazy dog.changee,g.", ["The", "qmpwioBBrths", "over", "tarelazy", "dog.changee", "g."])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "d   A  random    string    wiorth     no    c ommas     or   spacesV", ["d", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesV"])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "cant", ["cant"])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "jommas!umg.", ["jommas!umg."])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "Hi,my,name,is,John", ["Hi", "my", "name", "is", "John"])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "Hi,my,name,is,John,", ["Hi", "my", "name", "is", "John"])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ",    , , , ,    ,", [])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "1,2,3,4,5,6", ["1", "2", "3", "4", "5", "6"])
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "Hi!My,Name     is John", ["Hi!My", "Name", "is", "John"])
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "Two spaces after,  one space before  , and no spaces in betwstringeen", ["Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"])
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "   A  srandom    string    with     no    commaAs     or   spaces", ["A", "srandom", "string", "with", "no", "commaAs", "or", "spaces"])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "The,quick,rbrown,fox,jumps,over,the,lazy,dog.", ["The", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.", ["President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "Hi, my    naF,me   is John. How     are    you?   ", ["Hi", "my", "naF", "me", "is", "John.", "How", "are", "you?"])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", ["President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "my", ["my"])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "Hi, my    name   is John. How     are    ychange,ou?   ", ["Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "President, John, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["President", "John", "F", "KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "Ama zing, how a sentence can change, meaning just by, adding or removing, commas!", ["Ama", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "srandom", ["srandom"])
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "Thbetweene,quick,brown,fox,jumps,over,the,lazy,dog.", ["Thbetweene", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "Kennedy", ["Kennedy"])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "beThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore", ["beThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog.fore"])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "icommaAs", ["icommaAs"])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "beThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.fore", ["beThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "do", "g.fore"])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "Two spaces atfter,  one space before  , and no spaces in betwstringeen", ["Two", "spaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "jHello,ust", ["jHello", "ust"])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "Hi, my    naF,me   is Johow     areover    you?   ", ["Hi", "my", "naF", "me", "is", "Johow", "areover", "you?"])
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "zing,", ["zing"])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "beThe", ["beThe"])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "dsrandom", ["dsrandom"])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "comMubeThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.foreltimaAs", ["comMubeThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "do", "g.foreltimaAs"])
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "sMulti\nline\nstring\nHello,\nworld!\npaceno", ["sMulti", "line", "string", "Hello", "world!", "paceno"])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "Twrandomo spaces after,  one space before  , aTwond no spaces in between", ["Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "between"])
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "Hi,  my    name   is John. How     are    ychange,ou? aTwond", ["Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "aTwond"])
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "EeJKnUSVXF", ["EeJKnUSVXF"])
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "qk", ["qk"])
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "world!", ["world!"])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "President, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", ["President", "John", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "y", ["y"])
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "   A  srandom    string    with     no    commaAs     ort   spaces", ["A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"])
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "world!!", ["world!!"])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "ychange,ou?", ["ychange", "ou?"])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "Amazing, how a sentence ianing just jHello,ustby, adding or removing, commas!", ["Amazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!"])
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "moving,", ["moving"])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "   A  srandom     string    with     no    commaAs     ort   spaces", ["A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?", ["ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?"])
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "BCKkvp", ["BCKkvp"])
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "azing,re", ["azing", "re"])
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "eKenney", ["eKenney"])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "Hi,  my    name   is oJohn. How     are    ychange,ou? aTwond", ["Hi", "my", "name", "is", "oJohn.", "How", "are", "ychange", "ou?", "aTwond"])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwond", ["Hi", "my", "name", "is", "John.", "How", "are", "ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwond"])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "cosmmasychancge,ou?!", ["cosmmasychancge", "ou?!"])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "lazyThe,quick,rbrown,fox,jumps,over,the,lazy,dog.", ["lazyThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "beforsMultiethe,lazy,dog.", ["beforsMultiethe", "lazy", "dog."])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstringeen", ["Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"])
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "sMulti\nline\nsaddingtring\nHello,\nworld!\npaceno", ["sMulti", "line", "saddingtring", "Hello", "world!", "paceno"])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!y", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!y"])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "beTh", ["beTh"])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "ychange,Hi, my    name   is John. How     are    ychang e,ou?   ou?", ["ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "How", ["How"])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "HoJohn,w", ["HoJohn", "w"])
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "comm", ["comm"])
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "leine", ["leine"])
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "Tjumps,over,the,lazy,dog.", ["Tjumps", "over", "the", "lazy", "dog."])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "spTwrandomoaces", ["spTwrandomoaces"])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "lei", ["lei"])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "commma!", ["commma!"])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?", ["ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?"])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "boeThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore", ["boeThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog.fore"])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "aftThe,quick,brown,fox,jumps,over,the,lazy,dog.er,", ["aftThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog.er"])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "   A  srandom     string    with     no    comJohn.maAs     ort   spaces", ["A", "srandom", "string", "with", "no", "comJohn.maAs", "ort", "spaces"])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "Hi, my    naF,me   is Johow     areover    you?   ello,ust", ["Hi", "my", "naF", "me", "is", "Johow", "areover", "you?", "ello", "ust"])
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "HoJohn", ["HoJohn"])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "   A  sranadom    string    with     no    dcommaAs     or   spaces", ["A", "sranadom", "string", "with", "no", "dcommaAs", "or", "spaces"])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "lazAmazing,", ["lazAmazing"])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "ychaKennedyThe,quick,brown,fox,jumps,ovesMulti\nline\nsaddingtring\nHello,\nworld!\npacenor,Hi,nge,ou?", ["ychaKennedyThe", "quick", "brown", "fox", "jumps", "ovesMulti", "line", "saddingtring", "Hello", "world!", "pacenor", "Hi", "nge", "ou?"])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "atfter,", ["atfter"])
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", ["President", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "yXdEXoUU", ["yXdEXoUU"])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "EeJKnUSVF", ["EeJKnUSVF"])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "Hi,  my    name   is John. How     are    ycPresident, John, F, Kennedyhange,ou? aTwond", ["Hi", "my", "name", "is", "John.", "How", "are", "ycPresident", "John", "F", "Kennedyhange", "ou?", "aTwond"])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "BCKkvqkp", ["BCKkvqkp"])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "BC   A  srandom     string    with     no    commaAs     ort   spaceskvp", ["BC", "A", "srandom", "string", "with", "no", "commaAs", "ort", "spaceskvp"])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "yu?", ["yu?"])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "The,quick,rbrown,fox,jumps,over,tog.", ["The", "quick", "rbrown", "fox", "jumps", "over", "tog."])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "cosmmasychamnce,ou?!", ["cosmmasychamnce", "ou?!"])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", ["Pre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen", ["Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstri", "ngeen"])
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "ychange,Hi, my     name   is John. How     are    ychange,ou?   ou?", ["ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?"])
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "Hi, my    naF,me   is Jomhow     areover    you?   ello,ust", ["Hi", "my", "naF", "me", "is", "Jomhow", "areover", "you?", "ello", "ust"])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "adJohowding", ["adJohowding"])
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   is John. How     are    ychange,ou? aTwonds in between", ["Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "hinow", ["hinow"])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "The quick brown fox jukmps over the lazy dog.", ["The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog."])
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "spTwradomoaces", ["spTwradomoaces"])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "Hi,srandom my    name   is John. How  spaces   are    ychange,ou?   ", ["Hi", "srandom", "my", "name", "is", "John.", "How", "spaces", "are", "ychange", "ou?"])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "aftThe,quickThbetweene,quick,brown,fox,jumps,over,the,lazer,tthe,lazy,dog.er,", ["aftThe", "quickThbetweene", "quick", "brown", "fox", "jumps", "over", "the", "lazer", "tthe", "lazy", "dog.er"])
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "quicck", ["quicck"])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "Pr, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["Pr", "F", "KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "aftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,", ["aftThe", "quickThbetweene", "quick", "brown", "fox", "jAma", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er"])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "lazAmazjing, how a sentence can change, meaning just by, adding or removing, commas!y", ["lazAmazjing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!y"])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "atfterHi, my    name   is John. How     are    ychange,ou?   ,", ["atfterHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "dcommaAs", ["dcommaAs"])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "between", ["between"])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?s", ["jumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?s"])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "Pre,", ["Pre"])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.", ["Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog."])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "EeJPre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.KnUSVF", ["EeJPre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.KnUSVF"])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "ycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?", ["ycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor", "Hi", "nge", "ou?"])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "over", ["over"])
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre", ["beThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.fomre"])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "spa,,e,,,,No word,s, here,,,,,,ces", ["spa", "e", "No", "word", "s", "here", "ces"])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "ychange,Hi, my space   name   is John. How     are    ychang e,ou?   ou?", ["ychange", "Hi", "my", "space", "name", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "after,BCKkvqkp", ["after", "BCKkvqkp"])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "Multi", ["Multi"])
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "jHello,usst", ["jHello", "usst"])
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "OPvfQ", ["OPvfQ"])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "a", ["a"])
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "OPQvfQ", ["OPQvfQ"])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "   A  srandom      string    with     no    commaAs     ort   spaces", ["A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "ThisSaTwondstringHasNoSpaces", ["ThisSaTwondstringHasNoSpaces"])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,laz.", ["Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "laz."])
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "qPresident, John, F, Kennedyuicck", ["qPresident", "John", "F", "Kennedyuicck"])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "ort", ["ort"])
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "onejHello,ust", ["onejHello", "ust"])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "sPresident, John, F, Kennedyrandom", ["sPresident", "John", "F", "Kennedyrandom"])
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "ThisStringHasNocosmmasychancge,ou?!Spaces", ["ThisStringHasNocosmmasychancge", "ou?!Spaces"])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "icommaAMultis", ["icommaAMultis"])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "Pe,", ["Pe"])
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "The,quick,brown,fox,j,umps,over,the,lazy,dog.", ["The", "quick", "brown", "fox", "j", "umps", "over", "the", "lazy", "dog."])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "HoJohnyu?", ["HoJohnyu?"])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "spTwradomoaEeJPre,s", ["spTwradomoaEeJPre", "s"])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "Keneello,ustdy", ["Keneello", "ustdy"])
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "   A  random    string    with     no    commas     o r   spaces", ["A", "random", "string", "with", "no", "commas", "o", "r", "spaces"])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "dcommaA", ["dcommaA"])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "adJohownding", ["adJohownding"])
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd", ["Hi", "my", "name", "is", "John.", "How", "are", "ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwoHnd"])
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "qquick", ["qquick"])
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond", ["Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwond"])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "lazrandomy", ["lazrandomy"])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "jumpychange,Hi,", ["jumpychange", "Hi"])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "KBCKkvqkp", ["KBCKkvqkp"])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?nds", ["aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor", "Hi", "nge", "ou?nds"])
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi,", ["K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi"])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "yort?", ["yort?"])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "HoJomoving,hnyu?", ["HoJomoving", "hnyu?"])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "adJohowdMulti\nline\nstring\nHello,\nworld!\ning", ["adJohowdMulti", "line", "string", "Hello", "world!", "ing"])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "sPresident,", ["sPresident"])
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen   A  random    string    with     no    commas     or   spaces", ["Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstri", "ngeen", "A", "random", "string", "with", "no", "commas", "or", "spaces"])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "areover", ["areover"])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "movingover,", ["movingover"])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "ychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?", ["ychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!ou?"])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "ychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?", ["ychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "beThe,quick,rbrown,feeox,jumps,over,the,lazy,dog.fomre", ["beThe", "quick", "rbrown", "feeox", "jumps", "over", "the", "lazy", "dog.fomre"])
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "ou?", ["ou?"])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "The quick brown fox jukmps over the  lazy dog.", ["The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog."])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "Amazing, how a senteence can change, meaning just by, adding or removing, commas!", ["Amazing", "how", "a", "senteence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "here,,,,,,", ["here"])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "m", ["m"])
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "   A  random    string  n  with     no    commas     o r   spaces", ["A", "random", "string", "n", "with", "no", "commas", "o", "r", "spaces"])
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?sg.", ["The", "quick", "rbrown", "fox", "jumpsu", "over", "jumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?sg."])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "ycPresident,", ["ycPresident"])
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "ychang", ["ychang"])
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "adJohoweding", ["adJohoweding"])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "spa,,e,,,,NolazrTwrandomoandomy", ["spa", "e", "NolazrTwrandomoandomy"])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "lazAmazing, how a sentence can change, meaning just by, addinge or removing, cogmmas!y", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addinge", "or", "removing", "cogmmas!y"])
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "spTwradomoaEeJP,s", ["spTwradomoaEeJP", "s"])
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "oPe,?", ["oPe", "?"])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "yuu?", ["yuu?"])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "ychaKennedyThJohn.e,quick,brown,fox,jumps,over,Hi,nge,ou?", ["ychaKennedyThJohn.e", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?"])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "saddingtring", ["saddingtring"])
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "Hi,  my    name   is John. How     are   d", ["Hi", "my", "name", "is", "John.", "How", "are", "d"])
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "The,quick,rbrown,fox,jumps,over,the,lazy,dogou?.", ["The", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dogou?."])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "Hi, my    naF,me   is Jomhow      areover    you?   ello,ust", ["Hi", "my", "naF", "me", "is", "Jomhow", "areover", "you?", "ello", "ust"])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "betwstringeen", ["betwstringeen"])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "qqck", ["qqck"])
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "movingovrandomer,", ["movingovrandomer"])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "dsrand", ["dsrand"])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "d", ["d"])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "ju", ["ju"])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "Multi\nline\nstring\nHcosmmasychancge,ou?!ello,\nworld!\n", ["Multi", "line", "string", "Hcosmmasychancge", "ou?!ello", "world!"])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "zin", ["zin"])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "spTwradomoBCKkvpaEeJPre,s", ["spTwradomoBCKkvpaEeJPre", "s"])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "K,ennedyThe,quicjumpsk,brown,fox,jump,s,over,Hi,", ["K", "ennedyThe", "quicjumpsk", "brown", "fox", "jump", "s", "over", "Hi"])
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "sMulti\nline\nsaddingtring\nHel", ["sMulti", "line", "saddingtring", "Hel"])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "ychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?", ["ychange", "Hi", "my", "name", "ThisSaTwondstringHasNoSpaces", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "Kennedyucck", ["Kennedyucck"])
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "aftThe,quick,brown,fox,jumps,over,the,lazy,do,", ["aftThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "do"])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "ThisStringHasNocosmmasychjumpychange,Hi, my    name   is John. How     are    ySchange,ou?   ou?sancge,ou?!Spaces", ["ThisStringHasNocosmmasychjumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ySchange", "ou?", "ou?sancge", "ou?!Spaces"])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "Ama zing, how a sentence can meaningemoving, commas!", ["Ama", "zing", "how", "a", "sentence", "can", "meaningemoving", "commas!"])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "The quick brownTwrandomo f the lazy dog.", ["The", "quick", "brownTwrandomo", "f", "the", "lazy", "dog."])
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "HoJohyu?", ["HoJohyu?"])
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "Hi, my    naF,me   is Jomhow     areover    yremoving,ou?   ello,ust", ["Hi", "my", "naF", "me", "is", "Jomhow", "areover", "yremoving", "ou?", "ello", "ust"])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "areoveyuu?r", ["areoveyuu?r"])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "Pretsident, John, F, Kennedy", ["Pretsident", "John", "F", "Kennedy"])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "spaceskvp", ["spaceskvp"])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "President, Joychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?hn, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.", ["President", "Joychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?hn", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "sPresident, John, F,n Kennedyrandom", ["sPresident", "John", "F", "n", "Kennedyrandom"])
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "Pretsident,", ["Pretsident"])
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "lazAmazing, how a sentence can change, meaning just by, adding or removing, coHi, my    naF,me   is Johow     areover    you?   ello,ustmmas!y", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "coHi", "my", "naF", "me", "is", "Johow", "areover", "you?", "ello", "ustmmas!y"])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "dcdommaA", ["dcdommaA"])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "yy", ["yy"])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "KtowRydY", ["KtowRydY"])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "Presidenpacenor,Hi,nge,ou?ndst, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", ["Presidenpacenor", "Hi", "nge", "ou?ndst", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "jukumps", ["jukumps"])
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "yXdEonejHello,ustXoUU", ["yXdEonejHello", "ustXoUU"])
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "sMulti\nline\nstring\nHello,\nmeaningemoving,world!\npaceno", ["sMulti", "line", "string", "Hello", "meaningemoving", "world!", "paceno"])
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "Presidenpacenor,Hi,nge,ou?ndst, Johdn, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", ["Presidenpacenor", "Hi", "nge", "ou?ndst", "Johdn", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "hiKennedyuccknow", ["hiKennedyuccknow"])
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "qPresident,", ["qPresident"])
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "dsrandello,ustmmas!y", ["dsrandello", "ustmmas!y"])
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "JHoJohnyu?", ["JHoJohnyu?"])
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "belazAmazing,tweenn", ["belazAmazing", "tweenn"])
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "lenine", ["lenine"])
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "JkohThe quick brownTwrandomo f the lazy dog.n.", ["JkohThe", "quick", "brownTwrandomo", "f", "the", "lazy", "dog.n."])
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "S", ["S"])
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "atfterHi, my    name   is John. How     are    ychange ,ou?   ,", ["atfterHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"])
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?ding", ["aychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!ou?ding"])
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "aftThe,quick,brown,fumps,over,the,lazy,do,", ["aftThe", "quick", "brown", "fumps", "over", "the", "lazy", "do"])
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "aTwond", ["aTwond"])
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "ou?s", ["ou?s"])
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "ello,ustmmas!y", ["ello", "ustmmas!y"])
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "araeover", ["araeover"])
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "   A  random    string  n  with     no    scommas o    o r   spaces", ["A", "random", "string", "n", "with", "no", "scommas", "o", "o", "r", "spaces"])
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "pDWegu", ["pDWegu"])
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "pacenor,Hi,nge,ou?nds", ["pacenor", "Hi", "nge", "ou?nds"])
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "Tjumps.,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.", ["Tjumps.", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog."])
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "EeJPre,", ["EeJPre"])
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "slMulti\nline\nsaddingtring\nHel", ["slMulti", "line", "saddingtring", "Hel"])
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "betwstringee", ["betwstringee"])
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "hjumpychange,Hi,", ["hjumpychange", "Hi"])
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "a,tfter,", ["a", "tfter"])
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "qPresident, Jiohn, F, Kennedyuicck", ["qPresident", "Jiohn", "F", "Kennedyuicck"])
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "brownTwrandomo", ["brownTwrandomo"])
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.", ["Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz."])
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "dog.a.Twonds", ["dog.a.Twonds"])
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "VqVNGKV", ["VqVNGKV"])
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   isworld! John. How     are    ychange,ou? aTwonds in between", ["Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "isworld!", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"])
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "HoJohye,ou?u?", ["HoJohye", "ou?u?"])
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "Hi, myJoychange,Hi,   t", ["Hi", "myJoychange", "Hi", "t"])
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "paceno", ["paceno"])
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "beTbh", ["beTbh"])
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "chan,ge,", ["chan", "ge"])
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "spa,,e,,,,No", ["spa", "e", "No"])
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "behTbh", ["behTbh"])
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding odog.r removing, commas!ou?ding", ["aychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "odog.r", "removing", "commas!ou?ding"])
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "thlazAmazing,", ["thlazAmazing"])
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "KeKnnedynucck", ["KeKnnedynucck"])
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor?nds", ["aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor?nds"])
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "HoJohye,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "lAeSbnrM", ["lAeSbnrM"])
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "The quick brown fox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", ["The", "quick", "brown", "fox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."])
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "adJohowdMulti", ["adJohowdMulti"])
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   iswostringrld! John. How     are    ychange,ou? aTwonds in between", ["Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "iswostringrld!", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"])
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "dsrand,ello,ustmmas!y", ["dsrand", "ello", "ustmmas!y"])
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "naF,me", ["naF", "me"])
    puts "ok 861 HEP_OK_TOKEN"
    check(862, ".Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond", [".Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwond"])
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "e  lazy doge,ou?.", ["e", "lazy", "doge", "ou?."])
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "   A  sranadom    string    with     no    dcomma     or   spaces", ["A", "sranadom", "string", "with", "no", "dcomma", "or", "spaces"])
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "The quick brow n fox jumps over the lazy dog.", ["The", "quick", "brow", "n", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "Amazing, how aa sentence ianing just jHello,ustby, adding or removing, commas!", ["Amazing", "how", "aa", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!"])
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "qPresident, Jiohn, F, Kedog.a.TwondsnnedyuicckHoohnyu?", ["qPresident", "Jiohn", "F", "Kedog.a.TwondsnnedyuicckHoohnyu?"])
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "dsrandelmlo,ustmmas!y", ["dsrandelmlo", "ustmmas!y"])
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "comJohn.maAsjukmps", ["comJohn.maAsjukmps"])
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "eTjumps,over,the,lazy,dog.", ["eTjumps", "over", "the", "lazy", "dog."])
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "BCKkvq.Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwondkp", ["BCKkvq.Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwondkp"])
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "Tjumps,over,thThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dog.", ["Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumyremoving", "ou?ps", "over", "tog.e", "lazy", "dog."])
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "oThisStringHasNocosmmasychamncge,ou?!Spaceser", ["oThisStringHasNocosmmasychamncge", "ou?!Spaceser"])
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "here,,,,,,cesne", ["here", "cesne"])
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "qPresident, Jiohn, F, Kennedy,uicck", ["qPresident", "Jiohn", "F", "Kennedy", "uicck"])
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "lazAmazing, ehow a sentence can change, meaning just by, addinge or removing, cogmmas!y", ["lazAmazing", "ehow", "a", "sentence", "can", "change", "meaning", "just", "by", "addinge", "or", "removing", "cogmmas!y"])
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "lazAmazing, how a sentence can change, meaning justodog.r by, addinge or removing, cogmmas!y", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "justodog.r", "by", "addinge", "or", "removing", "cogmmas!y"])
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "izin", ["izin"])
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "dsrandello,ustmbehTbhmas!", ["dsrandello", "ustmbehTbhmas!"])
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "mmy", ["mmy"])
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "KBCCKkvqkp", ["KBCCKkvqkp"])
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "aftThe,quickThbetweene,quick,brown,fox,jAma", ["aftThe", "quickThbetweene", "quick", "brown", "fox", "jAma"])
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "sMulti\nline\nstring\nHello,\nworld!\ndom", ["sMulti", "line", "string", "Hello", "world!", "dom"])
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "pnaceno", ["pnaceno"])
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "here,,,,,,addinge", ["here", "addinge"])
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "Pe,aTwoHnd", ["Pe", "aTwoHnd"])
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "Two spaces after,  one space nbefore  , and no spaces in betwstringeenHel", ["Two", "spaces", "after", "one", "space", "nbefore", "and", "no", "spaces", "in", "betwstringeenHel"])
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre", ["brownbeThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.fomre"])
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "spTwradomoa,s", ["spTwradomoa", "s"])
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "na,F,me", ["na", "F", "me"])
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "Ama", ["Ama"])
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "ng", ["ng"])
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "meaningemoving,", ["meaningemoving"])
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "The quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", ["The", "quick", "brown", "mfox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."])
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!yeKnney", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!yeKnney"])
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?lazy,dog.", ["President", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?lazy", "dog."])
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "HoJohHi, myJoychange,Hi,   tu?u?", ["HoJohHi", "myJoychange", "Hi", "tu?u?"])
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "quicc", ["quicc"])
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "comHoJohyu?m", ["comHoJohyu?m"])
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "c!ommas!!", ["c!ommas!!"])
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "Joychange,Hi,", ["Joychange", "Hi"])
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,uThe quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds", ["aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "uThe", "quick", "brown", "mfox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog.mps", "over", "the", "lazy", "dog.world!", "pacenor?nds"])
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "onaftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,", ["onaftThe", "quickThbetweene", "quick", "brown", "fox", "jAma", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er"])
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "Mychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?", ["Mychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,edog.fomre", ["brownbeThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "edog.fomre"])
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "ychaKennedyThe,quick,brown,fAmazing,", ["ychaKennedyThe", "quick", "brown", "fAmazing"])
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "Hi,  my    name   is John. HowbeforsMultiethe,lazy,dog.     are    Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd", ["Hi", "my", "name", "is", "John.", "HowbeforsMultiethe", "lazy", "dog.", "are", "Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz.ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwoHnd"])
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "Tjumps,over,thThe,quick,rbrown,fox,jumyrefmoving,ou?ps,over,tog.e,lazy,dog.", ["Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumyrefmoving", "ou?ps", "over", "tog.e", "lazy", "dog."])
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "The quick brown fox jukmps over the  lazy dog.chan,ge,", ["The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog.chan", "ge"])
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "A", ["A"])
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "cosmmasychancgeu?!", ["cosmmasychancgeu?!"])
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    you?   the,lazy,dog.", ["President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "mye", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "BCKdog.a.Twondskvp", ["BCKdog.a.Twondskvp"])
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "dsrandd", ["dsrandd"])
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "ello,ust", ["ello", "ust"])
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "meaningemovning,", ["meaningemovning"])
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "Tjumps,over,tdsrand,ello,ustmmas!yhThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dogspaceHi,", ["Tjumps", "over", "tdsrand", "ello", "ustmmas!yhThe", "quick", "rbrown", "fox", "jumyremoving", "ou?ps", "over", "tog.e", "lazy", "dogspaceHi"])
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "nae,F,me", ["nae", "F", "me"])
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "Jiohn,", ["Jiohn"])
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "adJohoychaKennedyThe,quick,brown,fAmazing,dMulti", ["adJohoychaKennedyThe", "quick", "brown", "fAmazing", "dMulti"])
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "HoJohyei,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["HoJohyei", "ou?uKennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is Johdsrandn. How     are    ychange,ou?   ou?sg.", ["The", "quick", "rbrown", "fox", "jumpsu", "over", "jumpychange", "Hi", "my", "name", "is", "Johdsrandn.", "How", "are", "ychange", "ou?", "ou?sg."])
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "Twoyort?", ["Twoyort?"])
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "KennedyThe,orquick,brown,fox,jumps,over,the,lazy,doTjumps.,over,thThze,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.g.", ["KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "doTjumps.", "over", "thThze", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog.g."])
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "srapacenor,Hi,nge,ou?ndoehowm", ["srapacenor", "Hi", "nge", "ou?ndoehowm"])
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "cosmmasychsPresident, John, F,n Kennedyrandomansrandomcge,ou?!", ["cosmmasychsPresident", "John", "F", "n", "Kennedyrandomansrandomcge", "ou?!"])
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "Kennedyrandom", ["Kennedyrandom"])
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "brownTwranhere,,,,,,cesnedomwo", ["brownTwranhere", "cesnedomwo"])
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "bfA", ["bfA"])
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "OPvleifQbelazAmazing,tweenn", ["OPvleifQbelazAmazing", "tweenn"])
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "Twoyor?", ["Twoyor?"])
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "spa,,e,,,,eNo", ["spa", "e", "eNo"])
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "lazAmazing, how a sentence can change, meaning justodog.r", ["lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "justodog.r"])
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "pnacHello,eno", ["pnacHello", "eno"])
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "adoJohowdingi", ["adoJohowdingi"])
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,over,the,lazy,dog.", ["HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "spacesjumps", "over", "the", "lazy", "dog."])
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "Mychange,Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?Hi,", ["Mychange", "Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz.ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?Hi"])
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "   A  srandom      string    with   paces", ["A", "srandom", "string", "with", "paces"])
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "Hi, my    naF,me   is Jomhowlo,ust", ["Hi", "my", "naF", "me", "is", "Jomhowlo", "ust"])
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "HoJohye,ouo?u?", ["HoJohye", "ouo?u?"])
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "after,BCKkvkp", ["after", "BCKkvkp"])
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "HoJohye,ou?uKenneodyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", ["HoJohye", "ou?uKenneodyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "wHow", ["wHow"])
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "KtowRydYThe quick brow n fox jumps over the lazy dog.", ["KtowRydYThe", "quick", "brow", "n", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "annd", ["annd"])
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "e  lazy dge,ou?.", ["e", "lazy", "dge", "ou?."])
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "ychaKennedyThe,quick,brown,ifox,jumps,ovesMulti", ["ychaKennedyThe", "quick", "brown", "ifox", "jumps", "ovesMulti"])
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "wychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?orld!!", ["wychange", "Hi", "my", "name", "ThisSaTwondstringHasNoSpaces", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?orld!!"])
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "areoveyuur", ["areoveyuur"])
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "meaningemosMulti\nline\nstring\nHello,\nmeaningemoving,world!\npacenoving,", ["meaningemosMulti", "line", "string", "Hello", "meaningemoving", "world!", "pacenoving"])
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "lazAmazing, homeaningemoving,w a sentence can change, meaning jusfoxt by, aaddinge or removing, cogmmas!y", ["lazAmazing", "homeaningemoving", "w", "a", "sentence", "can", "change", "meaning", "jusfoxt", "by", "aaddinge", "or", "removing", "cogmmas!y"])
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "VqVVNGVKV", ["VqVVNGVKV"])
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "spTwradoa,s", ["spTwradoa", "s"])
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "ou?snaeme", ["ou?snaeme"])
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "lazAmazing, how a sentence can changewojrd,s,g just by, adding or removiyng, commas!y", ["lazAmazing", "how", "a", "sentence", "can", "changewojrd", "s", "g", "just", "by", "adding", "or", "removiyng", "commas!y"])
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "usst", ["usst"])
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "betwstringbeen", ["betwstringbeen"])
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "hereHi,srandom my    name   is John. How  spaces   are    ychange,ou?   ", ["hereHi", "srandom", "my", "name", "is", "John.", "How", "spaces", "are", "ychange", "ou?"])
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "Pre, F, K,ennedyThe,rquicjumpsk,brown,fox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.", ["Pre", "F", "K", "ennedyThe", "rquicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "n", "A", "srandom", "string", "with", "pacesohn.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "   A  sranadom    string    with     no    dcommaAs     adJohowdMulti\nline\nstring\nHello,\nworld!\ningor   spaces", ["A", "sranadom", "string", "with", "no", "dcommaAs", "adJohowdMulti", "line", "string", "Hello", "world!", "ingor", "spaces"])
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "Hi, myJoychangVqVVNGVKVe,Hi,   t", ["Hi", "myJoychangVqVVNGVKVe", "Hi", "t"])
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "cthlasentencezAmazing,osmmaKennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi,sychancgeu?!", ["cthlasentencezAmazing", "osmmaKennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "ychange", "Hi", "sychancgeu?!"])
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    lazy,dog.", ["President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "mye", "name", "is", "John.", "How", "ar", "e", "lazy", "dog."])
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "qqquick", ["qqquick"])
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "lazy,dog.", ["lazy", "dog."])
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "r", ["r"])
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,onver,the,lazy,dog.", ["HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "spacesjumps", "onver", "the", "lazy", "dog."])
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "coychange,ou?ammma!", ["coychange", "ou?ammma!"])
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "comJohn.mthbetweenkmpseaAsjukmps", ["comJohn.mthbetweenkmpseaAsjukmps"])
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "YNe", ["YNe"])
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "brow", ["brow"])
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "yremoving,ou?", ["yremoving", "ou?"])
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commas!y", ["lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "adding", "or", "removing", "commas!y"])
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "aTwoycick,brown,fox,jcommas!umps,onkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds", ["aTwoycick", "brown", "fox", "jcommas!umps", "onkmps", "over", "the", "lazy", "dog.mps", "over", "the", "lazy", "dog.world!", "pacenor?nds"])
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "ycPresidenadJohowdingt,", ["ycPresidenadJohowdingt"])
    puts "ok 975 HEP_OK_TOKEN"
    check(976, ".Hi,  my    name   is John. HoHw     are  d  ychange,ou? aTwond", [".Hi", "my", "name", "is", "John.", "HoHw", "are", "d", "ychange", "ou?", "aTwond"])
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "beThe,quick,rbrown,fox,jumups,over,the,lazy,do,g.fore", ["beThe", "quick", "rbrown", "fox", "jumups", "over", "the", "lazy", "do", "g.fore"])
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "jHelloo,usst", ["jHelloo", "usst"])
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "dd", ["dd"])
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "he,,,,,", ["he"])
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "voTB", ["voTB"])
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar he    you?   the,lazy,dog.", ["President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "he", "you?", "the", "lazy", "dog."])
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "dsrandelmlo,ustmmHi,srandom my    name   Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.is John. How  spaces   are    ychange,ou?   as!y", ["dsrandelmlo", "ustmmHi", "srandom", "my", "name", "Pre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.is", "John.", "How", "spaces", "are", "ychange", "ou?", "as!y"])
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "HoJohye,ou?uKenneodyThe,orq,uick,brown,fox,jumps,over,the,lazy,dog.", ["HoJohye", "ou?uKenneodyThe", "orq", "uick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."])
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, addcing or removing, commas!y", ["lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "addcing", "or", "removing", "commas!y"])
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "dcoTjumps,over,uick,rbrown.e,laz.mmaA", ["dcoTjumps", "over", "uick", "rbrown.e", "laz.mmaA"])
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "ychange,Hi, my    name   is John. How     ychange,Hi,are    ychang e,ou?   ou?", ["ychange", "Hi", "my", "name", "is", "John.", "How", "ychange", "Hi", "are", "ychang", "e", "ou?", "ou?"])
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "yeKenney", ["yeKenney"])
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "ou?sg.", ["ou?sg."])
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.focommas!ou?mre", ["beThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.focommas!ou?mre"])
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "areobrownTwrandomover", ["areobrownTwrandomover"])
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "qPresidenJiohn, F, Kennedy,uicck", ["qPresidenJiohn", "F", "Kennedy", "uicck"])
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "issMulti", ["issMulti"])
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "the,lazy,dog.BCKkvp", ["the", "lazy", "dog.BCKkvp"])
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "agdJohownding", ["agdJohownding"])
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "Pre, F, K,ennedyThe,rquicjumpsk,brown,feox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.", ["Pre", "F", "K", "ennedyThe", "rquicjumpsk", "brown", "feox", "jumps", "over", "Hi", "my", "n", "A", "srandom", "string", "with", "pacesohn.", "How", "ar", "e", "you?", "the", "lazy", "dog."])
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "qqk", ["qqk"])
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "noThe quick brown fox juTwrandomo spaces aPresident, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.fter,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", ["noThe", "quick", "brown", "fox", "juTwrandomo", "spaces", "aPresident", "John", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.fter", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."])
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commams!y", ["lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "adding", "or", "removing", "commams!y"])
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "mye", ["mye"])
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "spaceskpvp", ["spaceskpvp"])
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "BCKkvq.Hi,  my    name   is John. HJohowoHw     are  dsr andom  ychange,ou? aTwondkp", ["BCKkvq.Hi", "my", "name", "is", "John.", "HJohowoHw", "are", "dsr", "andom", "ychange", "ou?", "aTwondkp"])
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "sMulti", ["sMulti"])
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "dsrawithndd", ["dsrawithndd"])
    puts "ok 1004 HEP_OK_TOKEN"
  end
end
