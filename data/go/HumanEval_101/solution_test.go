package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected []string) {
	t.Helper()
	result := WordsString(s)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: WordsString(%q) = %q, expected %q", c, s, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Hi, my name is John", []string{"Hi", "my", "name", "is", "John"})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "One, two, three, four, five, six", []string{"One", "two", "three", "four", "five", "six"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "Hi, my name", []string{"Hi", "my", "name"})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "One,, two, three, four, five, six,", []string{"One", "two", "three", "four", "five", "six"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "", []string{})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "ahmed     , gamal", []string{"ahmed", "gamal"})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, ",,,,", []string{})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, " ", []string{})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "Elephant,giraffe,,lion,zebra", []string{"Elephant", "giraffe", "lion", "zebra"})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "Hi,there is,a lot,of,space   ,     ,", []string{"Hi", "there", "is", "a", "lot", "of", "space"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "        ", []string{})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "apple,", []string{"apple"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "cat dog, fish", []string{"cat", "dog", "fish"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "hello,  world", []string{"hello", "world"})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "One,two ,  three , four", []string{"One", "two", "three", "four"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "The quick brown fox jumps over the lazy dog", []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "hello,  oworld", []string{"hello", "oworld"})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "         ", []string{})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "The quick brown f the lazy dog", []string{"The", "quick", "brown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "          ", []string{})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "The quickbrown f the lazy dog", []string{"The", "quickbrown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "   ", []string{})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "The quickbrowny f the lazy dog", []string{"The", "quickbrowny", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "The quTick brown f the lazy dog", []string{"The", "quTick", "brown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "The quick brown fox jumps over tohe lazy dog", []string{"The", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "The quickbrown y dog", []string{"The", "quickbrown", "y", "dog"})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "One,two ,  three , fouOne,two ,  three , fourr", []string{"One", "two", "three", "fouOne", "two", "three", "fourr"})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "cagt dog, fish", []string{"cagt", "dog", "fish"})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "Elephant,gieraffe,,lion,zebra", []string{"Elephant", "gieraffe", "lion", "zebra"})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, ",,", []string{})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "The quickbrown  dog", []string{"The", "quickbrown", "dog"})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, ",The quTick brown f the lazy dog,", []string{"The", "quTick", "brown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "cat dofish", []string{"cat", "dofish"})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "hehello,  oworldllo,  oworld", []string{"hehello", "oworldllo", "oworld"})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, " cat dofish       ", []string{"cat", "dofish"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, ",         ,The quickbrown  dog", []string{"The", "quickbrown", "dog"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "The quTick brown f One,two ,  three , fourthe lazy dog", []string{"The", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dog"})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, ",The quTick bThe quick brown fox jumps over tohe lazy dogrown f the lazy dog,", []string{"The", "quTick", "bThe", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "The quTickf the lazy dog", []string{"The", "quTickf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "app cat dofish       e,", []string{"app", "cat", "dofish", "e"})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "The quTicat dog, fishckf the lazy dog", []string{"The", "quTicat", "dog", "fishckf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "The quTicat dog, fishckf the lazy doyg", []string{"The", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, ",,,,,", []string{})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "         appl e,", []string{"appl", "e"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "The qucfTickf the lazy dog", []string{"The", "qucfTickf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "XUI", []string{"XUI"})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "hllo,  wold", []string{"hllo", "wold"})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "One,two ,  three , fouOne,thello,  oworldwo ,  three , fourr", []string{"One", "two", "three", "fouOne", "thello", "oworldwo", "three", "fourr"})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "app,The quTick brown f the lazy dog, cat dofish       e,", []string{"app", "The", "quTick", "brown", "f", "the", "lazy", "dog", "cat", "dofish", "e"})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, " The quTickf the lazy dog  ", []string{"The", "quTickf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "cat dofis", []string{"cat", "dofis"})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "Theh quTicat dog, fishckf the lazy doyg", []string{"Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "The quTickTheh quTicat dog, fishckf the lazy doyg brown f the lazy dog", []string{"The", "quTickTheh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg", "brown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "Tx jumps over tohe lazy dog", []string{"Tx", "jumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "The quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dog", []string{"The", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "cat dhofishOne,two ,  three , four", []string{"cat", "dhofishOne", "two", "three", "four"})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "The quick brown fox jumps over tohe lazy dog      ", []string{"The", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis", []string{"cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis"})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, ",,,", []string{})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "The quTick brownThe quickbrown y dog f One,two ,  three , fourthe lazy dog", []string{"The", "quTick", "brownThe", "quickbrown", "y", "dog", "f", "One", "two", "three", "fourthe", "lazy", "dog"})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "The quTicat dog, fishckf the l         appl e,azy dog", []string{"The", "quTicat", "dog", "fishckf", "the", "l", "appl", "e", "azy", "dog"})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "The quTick brown f the lazy The quicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog", []string{"The", "quTick", "brown", "f", "the", "lazy", "The", "quicThe", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdog"})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "The hquickbg", []string{"The", "hquickbg"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "Tx xjumps over tohe lazy dog", []string{"Tx", "xjumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "The quTick brownThe quickbrown y dog f One,two ,  three , fourthe flazy dog", []string{"The", "quTick", "brownThe", "quickbrown", "y", "dog", "f", "One", "two", "three", "fourthe", "flazy", "dog"})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "Elephant,         appl e,giraffe,,lion,zebra", []string{"Elephant", "appl", "e", "giraffe", "lion", "zebra"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "The quTicat dog, fishckf the l         appl e,azy dogI", []string{"The", "quTicat", "dog", "fishckf", "the", "l", "appl", "e", "azy", "dogI"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "   Theh quTicat dog, fishckf the lazy doyg      ", []string{"Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, " he quTickf the lazy dog  ", []string{"he", "quTickf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "Theh quTicat dog, fishckf the lazy The qucfTickf the lazy dogdoyg", []string{"Theh", "quTicat", "dog", "fishckf", "the", "lazy", "The", "qucfTickf", "the", "lazy", "dogdoyg"})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "cat dfofish", []string{"cat", "dfofish"})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "XI", []string{"XI"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,", []string{"Hi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis"})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "eesrvDWbLL", []string{"eesrvDWbLL"})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "The quick bThe quick brown f the lazy dogrown fox jumps over tohe lazy dog", []string{"The", "quick", "bThe", "quick", "brown", "f", "the", "lazy", "dogrown", "fox", "jumps", "over", "tohe", "lazy", "dog"})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "cagt dogfish", []string{"cagt", "dogfish"})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, " hOne,two ,  three , foure quTickf the lazy dog  ", []string{"hOne", "two", "three", "foure", "quTickf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "The qkuickbrown y dog", []string{"The", "qkuickbrown", "y", "dog"})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, ",The quTick bT,,,,he quick brown fox jumps over tohe lazy dogrown f the lazy dog,", []string{"The", "quTick", "bT", "he", "quick", "brown", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "  ", []string{})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "app cat dofish       e,Elephant,gieraffe,,lion,zebra", []string{"app", "cat", "dofish", "e", "Elephant", "gieraffe", "lion", "zebra"})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "The quTick brown f the lazy The quThe quickbrown f the lazy dogicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog", []string{"The", "quTick", "brown", "f", "the", "lazy", "The", "quThe", "quickbrown", "f", "the", "lazy", "dogicThe", "quick", "brown", "f", "The", "quTick", "br", "own", "f", "the", "lazy", "dog", "ox", "jumps", "over", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdog"})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "   Theh quTicat dog, fishckf the lazy doyg     ", []string{"Theh", "quTicat", "dog", "fishckf", "the", "lazy", "doyg"})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, ",         ,The quickbrown  dobg", []string{"The", "quickbrown", "dobg"})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "The quTiThe queri tohe lazy dogk brown f,The quTick brgdogckf the lazy dog", []string{"The", "quTiThe", "queri", "tohe", "lazy", "dogk", "brown", "f", "The", "quTick", "brgdogckf", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, " The quTickf the lazy dog The quick brown f the lazy dog ", []string{"The", "quTickf", "the", "lazy", "dog", "The", "quick", "brown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "The qu  dog", []string{"The", "qu", "dog"})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "hello, l oworld", []string{"hello", "l", "oworld"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, ",The quTick bT,,,,he quick bro,wn fox jumps over tohe lazy dogrown f the lazy dog,", []string{"The", "quTick", "bT", "he", "quick", "bro", "wn", "fox", "jumps", "over", "tohe", "lazy", "dogrown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "Elephant,         appl e,girTx xjumps over tohe lazy dogaffe,,lion,zebra", []string{"Elephant", "appl", "e", "girTx", "xjumps", "over", "tohe", "lazy", "dogaffe", "lion", "zebra"})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "       ", []string{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "The quick ybrown f the lazy dog", []string{"The", "quick", "ybrown", "f", "the", "lazy", "dog"})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "One,two ,  three , fouOne,two ,  thre fourr", []string{"One", "two", "three", "fouOne", "two", "thre", "fourr"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "cat dhofishne,two ,  three , four", []string{"cat", "dhofishne", "two", "three", "four"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "cat dofiElephant,         a,ppl e,girTx xjumps over tohe lazy dogaffe,,lion,zebras", []string{"cat", "dofiElephant", "a", "ppl", "e", "girTx", "xjumps", "over", "tohe", "lazy", "dogaffe", "lion", "zebras"})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "TThe quTick brown f One,two ,  three , fourthe lazy doghe qck brown f the he quTickf the lazy dog   lazy dog", []string{"TThe", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "doghe", "qck", "brown", "f", "the", "he", "quTickf", "the", "lazy", "dog", "lazy", "dog"})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "hello,  woXUIrld", []string{"hello", "woXUIrld"})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, " hOne,two ,  three , foure quTickf thef lazy dog  ", []string{"hOne", "two", "three", "foure", "quTickf", "thef", "lazy", "dog"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogyt dofis ,     ,", []string{"Hi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogyt", "dofis"})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "Theh quTicat diog, fishckf the lhazy The qucfTickf the lazy dogdoyg", []string{"Theh", "quTicat", "diog", "fishckf", "the", "lhazy", "The", "qucfTickf", "the", "lazy", "dogdoyg"})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "cat dog,  fish", []string{"cat", "dog", "fish"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "         apple,", []string{"apple"})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "hHi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,llo,  wold", []string{"hHi", "there", "is", "a", "lot", "of", "space", "cT", "he", "quTick", "brown", "f", "One", "two", "three", "fourthe", "lazy", "dogt", "dofis", "llo", "wold"})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "hwoXUhIrld", []string{"hwoXUhIrld"})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "Hi, my    name   is John. How     are    you?   ", []string{"Hi", "my", "name", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "The,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "Two spaces after,  one space before  , and no spaces in between", []string{"Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "between"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, ",,,,,,No words, here,,,,,,", []string{"No", "words", "here"})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "   A  random    string    with     no    commas     or   spaces", []string{"A", "random", "string", "with", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "Amazing, how a sentence can change, meaning just by, adding or removing, commas!", []string{"Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "Multi\nline\nstring\nHello,\nworld!\n", []string{"Multi", "line", "string", "Hello", "world!"})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "President, John, F, Kennedy", []string{"President", "John", "F", "Kennedy"})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox jumps over the lazy dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "ThisStringHasNoSpaces", []string{"ThisStringHasNoSpaces"})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "Muluti", []string{"Muluti"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "   A  random    string    wiorth     no    commas     or   spaces", []string{"A", "random", "string", "wiorth", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "eB", []string{"eB"})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "   A  random    string    with      no    commas     or   spaces", []string{"A", "random", "string", "with", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "Multi\nline\n\nstring\nHello,\nworld!\n", []string{"Multi", "line", "string", "Hello", "world!"})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "Amazing, how a sentence can changee, meaning just by, adding or removing, commas!", []string{"Amazing", "how", "a", "sentence", "can", "changee", "meaning", "just", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "The quick brown fox jumps over the lazydog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazydog."})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "The quick brown fox jumps over th e lazy dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "th", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "The quick browner th e lazy dochangee,g.", []string{"The", "quick", "browner", "th", "e", "lazy", "dochangee", "g."})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "B", []string{"B"})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "change,", []string{"change"})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "is", []string{"is"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "Multi\nline!\nstring\nHello,i\nworld!\n", []string{"Multi", "line!", "string", "Hello", "i", "world!"})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "th", []string{"th"})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "line", []string{"line"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "you?", []string{"you?"})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "The quick brown fox jumps over change,the lazydog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog."})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "Mullti", []string{"Mullti"})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "   A  random    string    with      no    commas     or    spaces", []string{"A", "random", "string", "with", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "yMulti\nline!\nstring\nHello,i\nworld!\n?", []string{"yMulti", "line!", "string", "Hello", "i", "world!", "?"})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "line!", []string{"line!"})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "Hi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   ", []string{"Hi", "my", "name", "is", "A", "random", "string", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "space", []string{"space"})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "The quick brown fox jumps over tarelazy dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "The quick browner th e lazy do changee,g.", []string{"The", "quick", "browner", "th", "e", "lazy", "do", "changee", "g."})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "BeB", []string{"BeB"})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "jumps", []string{"jumps"})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "   A  random    string    with      no    commas    r or   spaces", []string{"A", "random", "string", "with", "no", "commas", "r", "or", "spaces"})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "Hello,i", []string{"Hello", "i"})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "The quick brown fox jumpwiorths over tarelazy dog.", []string{"The", "quick", "brown", "fox", "jumpwiorths", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "onwords,e", []string{"onwords", "e"})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "The quick brown fox jumps ovMultier tarelazy dog.", []string{"The", "quick", "brown", "fox", "jumps", "ovMultier", "tarelazy", "dog."})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "Amazing, how a sentence can change, meaning ovMultierjust by, adding or removing, commas!", []string{"Amazing", "how", "a", "sentence", "can", "change", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "just", []string{"just"})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "   A  random    string    wiorth     no    commases", []string{"A", "random", "string", "wiorth", "no", "commases"})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "Hi, my    name   is JohThe,quick,brown,fox,jumps,over,the,lazy,dog. you?   ", []string{"Hi", "my", "name", "is", "JohThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog.", "you?"})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "Helllol,", []string{"Helllol"})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "Hicommases, my    name   is John. How     are    you?   ", []string{"Hicommases", "my", "name", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "The quick b rown fox jumps over the lazy dog.", []string{"The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "   A  random    string    wiorth     no    commas     or   spacesth", []string{"A", "random", "string", "wiorth", "no", "commas", "or", "spacesth"})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "The qmpwiorths over tarelazy dog.", []string{"The", "qmpwiorths", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "NWUyMDWJAr", []string{"NWUyMDWJAr"})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "   A  random    string    with      no    commas     or   spacesNWUyMDWJAr", []string{"A", "random", "string", "with", "no", "commas", "or", "spacesNWUyMDWJAr"})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "HellloThe quick brown fox jumps over tarelazy dog.", []string{"HellloThe", "quick", "brown", "fox", "jumps", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "spacesNWUyMDDWJAr", []string{"spacesNWUyMDDWJAr"})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "ladzydog.", []string{"ladzydog."})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "Amazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!", []string{"Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.", "or", "removing", "commas!!"})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "The quick b rown fox jumps over the lazy dog.commases", []string{"The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commases"})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "iis", []string{"iis"})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "dog.commases", []string{"dog.commases"})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "justt", []string{"justt"})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "spaces", []string{"spaces"})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "   A  rand om    string    with      no    commas     or with", []string{"A", "rand", "om", "string", "with", "no", "commas", "or", "with"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "Multi\nline\nstring\nHi,rld!\n", []string{"Multi", "line", "string", "Hi", "rld!"})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "John.", []string{"John."})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "The quick browneer th e lazy dochangee,g.", []string{"The", "quick", "browneer", "th", "e", "lazy", "dochangee", "g."})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "The quick browner th e lazy randdocPresident, John, F, Kennedyhangee,.", []string{"The", "quick", "browner", "th", "e", "lazy", "randdocPresident", "John", "F", "Kennedyhangee", "."})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "HellloThe quickx brown fox jumps over tarelazy tarelazydog.", []string{"HellloThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog."})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "Hi, my    name   is J you?   ", []string{"Hi", "my", "name", "is", "J", "you?"})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "after,", []string{"after"})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "TwoB", []string{"TwoB"})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "quickx", []string{"quickx"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "   A  random    string    wiorth     no    commas", []string{"A", "random", "string", "wiorth", "no", "commas"})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tarelazy dog.", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "the", []string{"the"})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "yldadzydoJohn,", []string{"yldadzydoJohn"})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "in", []string{"in"})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "cmyTwwoe,", []string{"cmyTwwoe"})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "The qmpwiorths over tarelazy dog.changee,g.", []string{"The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g."})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "Multi\nline\nstring\nHwords,\n", []string{"Multi", "line", "string", "Hwords"})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "The quick browner th e lazqy dochangee,g.", []string{"The", "quick", "browner", "th", "e", "lazqy", "dochangee", "g."})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "H   A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ", []string{"H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "Hicommases, my    name   is are    you?   ", []string{"Hicommases", "my", "name", "is", "are", "you?"})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "The quick b rown fox jumps oveor the lazy dog.", []string{"The", "quick", "b", "rown", "fox", "jumps", "oveor", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "    A  random    string    with      no    comtmas     or    spaces", []string{"A", "random", "string", "with", "no", "comtmas", "or", "spaces"})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "cThe quick browner th e lazy dochangee,g.ommas", []string{"cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "jumpwiorths", []string{"jumpwiorths"})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "Two spaces after,  one space before  , and no speaces in between", []string{"Two", "spaces", "after", "one", "space", "before", "and", "no", "speaces", "in", "between"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "Hi,rld!", []string{"Hi", "rld!"})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "spacesThe quick browneer Uth e lazy dochangee,g.NWUyMDDWJAr", []string{"spacesThe", "quick", "browneer", "Uth", "e", "lazy", "dochangee", "g.NWUyMDDWJAr"})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "The", []string{"The"})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "MAmazing, how a sentencse can change, meaning just by, adding or removing, commas!uluti", []string{"MAmazing", "how", "a", "sentencse", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!uluti"})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, ",ThisStringHasNNoSpaces,,,,,No words, here,,,,,,", []string{"ThisStringHasNNoSpaces", "No", "words", "here"})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareadding", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareadding"})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "MAmazing, how a sentencse cant by, adding or removing, commas!uluti", []string{"MAmazing", "how", "a", "sentencse", "cant", "by", "adding", "or", "removing", "commas!uluti"})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "ThTHello,e", []string{"ThTHello", "e"})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "The qmpwiorths ovchange,theer tarelazy dogwords,ngee,g.", []string{"The", "qmpwiorths", "ovchange", "theer", "tarelazy", "dogwords", "ngee", "g."})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "ujumps", []string{"ujumps"})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "do", []string{"do"})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "Hi, my    nam e   is J you?   ", []string{"Hi", "my", "nam", "e", "is", "J", "you?"})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "on", []string{"on"})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "Multi\nl\nstring\nHello,\nworld!\n", []string{"Multi", "l", "string", "Hello", "world!"})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rld!\n", []string{"Multi", "line", "strin", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rld!"})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "yldadzydoJowithhn,", []string{"yldadzydoJowithhn"})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "lninie!", []string{"lninie!"})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "Hi, my    name   is John. How     oare    you?   ", []string{"Hi", "my", "name", "is", "John.", "How", "oare", "you?"})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "lniniie!", []string{"lniniie!"})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "or", []string{"or"})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "The quick browner th e lazy randdocPresident, John, F,n Kennedyhangee,.", []string{"The", "quick", "browner", "th", "e", "lazy", "randdocPresident", "John", "F", "n", "Kennedyhangee", "."})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "are", []string{"are"})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "H", []string{"H"})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "   A  random    string    wiorth     no    c ommas     or   spaces", []string{"A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spaces"})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "by,", []string{"by"})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "Hi, my    name   is J you   ", []string{"Hi", "my", "name", "is", "J", "you"})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "The quick brown fox jumpzs over th e lazy dog.", []string{"The", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "HellloThe quiUthx jumps over tarelazy dog.", []string{"HellloThe", "quiUthx", "jumps", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "uThe quick brown fox jumpzs over th e lazy dog.jumps", []string{"uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lazy", "dog.jumps"})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "chhownge,", []string{"chhownge"})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "linee", []string{"linee"})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "   A  random    string    with      no    commwords,as     or   spaces", []string{"A", "random", "string", "with", "no", "commwords", "as", "or", "spaces"})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "nlniniie!", []string{"nlniniie!"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, " A  ", []string{"A"})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "you??", []string{"you??"})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "jumpwiordog.ths", []string{"jumpwiordog.ths"})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "Two spaces after,  one space before s , and no speaces in between", []string{"Two", "spaces", "after", "one", "space", "before", "s", "and", "no", "speaces", "in", "between"})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "ThTH   A  random    string    with      no    commas     or   spacesello,e", []string{"ThTH", "A", "random", "string", "with", "no", "commas", "or", "spacesello", "e"})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "BB", []string{"BB"})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "The quick b rown fox jumps oazy dog.", []string{"The", "quick", "b", "rown", "fox", "jumps", "oazy", "dog."})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "om", []string{"om"})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "ThTHrownello,e", []string{"ThTHrownello", "e"})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown fdog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "comma", "quick", "brown", "fdog.ses"})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "spacesu?", []string{"spacesu?"})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "yldadzydcommas!uluti,", []string{"yldadzydcommas!uluti"})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH", []string{"Multi", "line", "strin", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "The quick brown fox jumg.", []string{"The", "quick", "brown", "fox", "jumg."})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "chhowngec,", []string{"chhowngec"})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "rdandom", []string{"rdandom"})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "wiorth", []string{"wiorth"})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "meaning", []string{"meaning"})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, ",,,,,,No words, her,e,,,,,,", []string{"No", "words", "her", "e"})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "Amazing, how a sentence can change, meaning just by, addinhg or removing, comma!", []string{"Amazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addinhg", "or", "removing", "comma!"})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "rdmandom", []string{"rdmandom"})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "John,", []string{"John"})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "rown", []string{"rown"})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "Multi\nline\nstrHwords,\n", []string{"Multi", "line", "strHwords"})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ing"})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "ynldadzydoJohn,", []string{"ynldadzydoJohn"})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "and", []string{"and"})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "dog.H", []string{"dog.H"})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "s", []string{"s"})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tt", []string{"jusAmazing", "how", "a", "sentence", "can", "cnamehange", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!tt"})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown cThefdog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "comma", "quick", "brown", "cThefdog.ses"})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "sentence", []string{"sentence"})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "n.", []string{"n."})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "cheange,", []string{"cheange"})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "no", []string{"no"})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "Homicommases, my    name   is are    you?   ", []string{"Homicommases", "my", "name", "is", "are", "you?"})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "brown", []string{"brown"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "TThTH", []string{"TThTH"})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "changee,g.", []string{"changee", "g."})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, ",,,,,,No", []string{"No"})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "spacesNDWUyMDDWJAr", []string{"spacesNDWUyMDDWJAr"})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "Multid\nline\nstring\nHello,\nworld!\n", []string{"Multid", "line", "string", "Hello", "world!"})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "you?o?", []string{"you?o?"})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "   A  random    string    wiorth  ThTHello,e   no    c ommas     or   spaces", []string{"A", "random", "string", "wiorth", "ThTHello", "e", "no", "c", "ommas", "or", "spaces"})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "eBThTHello,e", []string{"eBThTHello", "e"})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "cheangeg,", []string{"cheangeg"})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "yo", []string{"yo"})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "showu?", []string{"showu?"})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "spsaces", []string{"spsaces"})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ", []string{"H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "dog.comyldadzydcommas!uluti,mases", []string{"dog.comyldadzydcommas!uluti", "mases"})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!umg.cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.", "or", "removing", "commas!!umg.cheangeg"})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "BrandomeB", []string{"BrandomeB"})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "   A  random    string    with       no    commas     or   spaces", []string{"A", "random", "string", "with", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "The qu ick b rown fox jumps over the lazy dog.commases", []string{"The", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commases"})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "Bra", []string{"Bra"})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "iiis", []string{"iiis"})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "rdmandoom", []string{"rdmandoom"})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "words,", []string{"words"})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "spacesNDWUyMDDWJAspacesNDWUyMDDWJArr", []string{"spacesNDWUyMDDWJAspacesNDWUyMDDWJArr"})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "Multi\nlinjumpzs\nworld!\n", []string{"Multi", "linjumpzs", "world!"})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "i", []string{"i"})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "browns", []string{"browns"})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "how", []string{"how"})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "cThe quchange,theick browner th e lazy dochangee,g.ommas", []string{"cThe", "quchange", "theick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "change.e,g.", []string{"change.e", "g."})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "rThe quick brown fox jumps over change,the lazydog.dmandoom", []string{"rThe", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog.dmandoom"})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "lninile!", []string{"lninile!"})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH", []string{"Multi", "line", "strin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "sshowu?", []string{"sshowu?"})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "   A  random    string    wiorth  ThTHello,e comma!  no    c ommas     or   spaces", []string{"A", "random", "string", "wiorth", "ThTHello", "e", "comma!", "no", "c", "ommas", "or", "spaces"})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "jumpzs", []string{"jumpzs"})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "quiUthx", []string{"quiUthx"})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "o", []string{"o"})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "commas!!", []string{"commas!!"})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "commas!", []string{"commas!"})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "   A  random    string    with     no    commas     or   spacesNWUyMDWJAr", []string{"A", "random", "string", "with", "no", "commas", "or", "spacesNWUyMDWJAr"})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "cThe quick browniiiser th angee,g.ommas", []string{"cThe", "quick", "browniiiser", "th", "angee", "g.ommas"})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "l   A  random    string    wiorth     no    commas     or   spacesth", []string{"l", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesth"})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "sentesnce", []string{"sentesnce"})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "brn", []string{"brn"})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "cThe theick browner th e lazy dochangee,gn.ommasThTH", []string{"cThe", "theick", "browner", "th", "e", "lazy", "dochangee", "gn.ommasThTH"})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "cnamehange,", []string{"cnamehange"})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "oveor", []string{"oveor"})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "taMultireaddHi,", []string{"taMultireaddHi"})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "rdmandoHello,", []string{"rdmandoHello"})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "Multi\nline\nstring\nHi,rd!\n", []string{"Multi", "line", "string", "Hi", "rd!"})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "commasAmazing,", []string{"commasAmazing"})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "BBThe qmpwiorths over tarelazy dog.changee,g.", []string{"BBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g."})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "spacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJAr", []string{"spacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMDDWJAr"})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "FLoaost", []string{"FLoaost"})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "before", []string{"before"})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "namouu?", []string{"namouu?"})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "   A  random    string    with      no    c", []string{"A", "random", "string", "with", "no", "c"})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "The qmpwiorlazy dog.", []string{"The", "qmpwiorlazy", "dog."})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "sadding", []string{"sadding"})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "uThe quick brown fox jumpzs oveth e lazy dog.jumps", []string{"uThe", "quick", "brown", "fox", "jumpzs", "oveth", "e", "lazy", "dog.jumps"})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "Hi, my    name   is John. How   i  oare    you?   ", []string{"Hi", "my", "name", "is", "John.", "How", "i", "oare", "you?"})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "cThe quick browner th e lazy dochangee,g.omm,as", []string{"cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "as"})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "tarelazy", []string{"tarelazy"})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "inor", []string{"inor"})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "wBBTheith", []string{"wBBTheith"})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "spaace", []string{"spaace"})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "Multi\nline\nstTherHwords,r\n", []string{"Multi", "line", "stTherHwords", "r"})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "orHi,", []string{"orHi"})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "yo   A  random    string    wiorth     no    commas???", []string{"yo", "A", "random", "string", "wiorth", "no", "commas???"})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "quick", []string{"quick"})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How  spaace   are    you?u   ", []string{"H", "A", "rand", "om", "string", "with", "no", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "adding", []string{"adding"})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "jumThe qu ick b rown fox jumps over the lazy dog.commasespzzs", []string{"jumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzs"})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "The quick b rown fox quickjumps over the lazy dog.", []string{"The", "quick", "b", "rown", "fox", "quickjumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "spFLoaostacesNDWUyMDDWJAr", []string{"spFLoaostacesNDWUyMDDWJAr"})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "oazy", []string{"oazy"})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "dochangee,g.ommas", []string{"dochangee", "g.ommas"})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "sho?wu?", []string{"sho?wu?"})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "tTwo spaces after,  one space before  , and no spaces in betweenh", []string{"tTwo", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "betweenh"})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "yMulti\nline!\nstrin!g\nHello,i\nworld!\n?", []string{"yMulti", "line!", "strin!g", "Hello", "i", "world!", "?"})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "Two spaces aaf,ter,  one space before  , and no speaces in between", []string{"Two", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "between"})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "o   A  random    string    wiorth     no    commases", []string{"o", "A", "random", "string", "wiorth", "no", "commases"})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "brlineen", []string{"brlineen"})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "The quick brown fox jumps over tqhe lazydog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "tqhe", "lazydog."})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "JohThe,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"JohThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "dochangee,g.", []string{"dochangee", "g."})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "The,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.", []string{"The", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "juust", []string{"juust"})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "   A  random    string    with     n o    commas     or   spaces", []string{"A", "random", "string", "with", "n", "o", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "   A  random    string    wiorth  ThTHelo,e comma!  no    c ommas browner    or   spaces", []string{"A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "spacesu?,,,No", []string{"spacesu?", "No"})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "ii", []string{"ii"})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "Homicommases, my    name   is are    you", []string{"Homicommases", "my", "name", "is", "are", "you"})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "brlJohn.bineen", []string{"brlJohn.bineen"})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "youlniniie!?o?", []string{"youlniniie!?o?"})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "sadspacesNWUyMDWHellloThe quickx brown fox jumps over tarelazy tarelazydog.JArding", []string{"sadspacesNWUyMDWHellloThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog.JArding"})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "s!!", []string{"s!!"})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "beore", []string{"beore"})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "spa   A  random    string    wiorth     no    c ommas     or   spacesace", []string{"spa", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesace"})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "iThe quick brown fox jumps ovMultier tarelazy dog.", []string{"iThe", "quick", "brown", "fox", "jumps", "ovMultier", "tarelazy", "dog."})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "n", []string{"n"})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "l   A  random    string    wiorth     no    commas     or   spaesth", []string{"l", "A", "random", "string", "wiorth", "no", "commas", "or", "spaesth"})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangee,g. or removing, commas!!umg.cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangee", "g.", "or", "removing", "commas!!umg.cheangeg"})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "change,jumpwiths", []string{"change", "jumpwiths"})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "   A  random    string    with      no    commas     or   spaceTheHi, mry    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ingsNWUyMDWJAr", []string{"A", "random", "string", "with", "no", "commas", "or", "spaceTheHi", "mry", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ingsNWUyMDWJAr"})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "cochange,themmas!!", []string{"cochange", "themmas!!"})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "tTwo spaces after,and no spaces in betweenh", []string{"tTwo", "spaces", "after", "and", "no", "spaces", "in", "betweenh"})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "MAmazing,", []string{"MAmazing"})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "The quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog.", []string{"The", "quick", "browspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "?", []string{"?"})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "   A  rand om   i string    with      no    commas     or with", []string{"A", "rand", "om", "i", "string", "with", "no", "commas", "or", "with"})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brown fdog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "withrown", "fno", "comma", "quick", "brown", "fdog.ses"})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "ulazy", []string{"ulazy"})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "tTwo", []string{"tTwo"})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "rdmaoom", []string{"rdmaoom"})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "HelloH,i", []string{"HelloH", "i"})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "arBBThe qmpwiorths over tarelazy dog.changee,g.e", []string{"arBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.e"})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "Mulluti", []string{"Mulluti"})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "Two spaces after,  one space before  , and no speaces in sbetween", []string{"Two", "spaces", "after", "one", "space", "before", "and", "no", "speaces", "in", "sbetween"})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "e", []string{"e"})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "onon", []string{"onon"})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "seHellloThe quiUthx jumps over tarelazy dog.ntesnce", []string{"seHellloThe", "quiUthx", "jumps", "over", "tarelazy", "dog.ntesnce"})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "ooazy", []string{"ooazy"})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "   A  random    string    with      no    commwords,as     The qmpwiorths over tarelazy dog.changee,g.or   spaces", []string{"A", "random", "string", "with", "no", "commwords", "as", "The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.or", "spaces"})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "oare", []string{"oare"})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "Hhe", []string{"Hhe"})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH", []string{"Multi", "line", "strin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hig", "rtld!", "H"})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "yo   A  random    string c   wiorth     no    commas???", []string{"yo", "A", "random", "string", "c", "wiorth", "no", "commas???"})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "   A  random    string    with  ddHi, my    nam e   is J you?   ingsNWUyMDWJAr", []string{"A", "random", "string", "with", "ddHi", "my", "nam", "e", "is", "J", "you?", "ingsNWUyMDWJAr"})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "random", []string{"random"})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "H   A  rand om    string    with      no     commas     or Hwithicommases, my    name   is John. How     are    you?   ", []string{"H", "A", "rand", "om", "string", "with", "no", "commas", "or", "Hwithicommases", "my", "name", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no h   comma  quick brown cThefdog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "with", "no", "h", "comma", "quick", "brown", "cThefdog.ses"})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "nrandon", []string{"nrandon"})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "sbetween", []string{"sbetween"})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "jumThe", []string{"jumThe"})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "FLspacesTheoaost", []string{"FLspacesTheoaost"})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, " e  A  rand ocommas     or with", []string{"e", "A", "rand", "ocommas", "or", "with"})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "President,", []string{"President"})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "Hello,", []string{"Hello"})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "jumg.", []string{"jumg."})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "ocommams", []string{"ocommams"})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "commas???lniniie!", []string{"commas???lniniie!"})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "angee,g.ommas", []string{"angee", "g.ommas"})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "broowns", []string{"broowns"})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "FWR", []string{"FWR"})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "quicckx", []string{"quicckx"})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "The quick browsl   A  random    string    wiorth     no    commas     or   spacesthpacesNWUyMDDWJArn fox jumps over th e lazy dog.", []string{"The", "quick", "browsl", "A", "random", "string", "wiorth", "no", "commas", "or", "spacesthpacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, ",,,,,,,No words, here,,,,,,", []string{"No", "words", "here"})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "   A  random    string    with      no    commwords,as     odr   spaces", []string{"A", "random", "string", "with", "no", "commwords", "as", "odr", "spaces"})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "President,yldadzydoJowithhn, John, F, her,e,,,,,,Kennedy", []string{"President", "yldadzydoJowithhn", "John", "F", "her", "e", "Kennedy"})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "yldadzydog.jumpslydoJowithhn,", []string{"yldadzydog.jumpslydoJowithhn"})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "Hellloll,", []string{"Hellloll"})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "Two spaces after,  one spaces beforfe  , and no spaces in beMulti\nline\nstring\nHwords,\ntween", []string{"Two", "spaces", "after", "one", "spaces", "beforfe", "and", "no", "spaces", "in", "beMulti", "line", "string", "Hwords", "tween"})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "   A  random    string    wiorth  ThTHelo,e comma!  no   c ommas browner    or   spaces", []string{"A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "br   A  random    string    with      no    dcoowns", []string{"br", "A", "random", "string", "with", "no", "dcoowns"})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, ",", []string{})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "nn", []string{"nn"})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "H    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   ", []string{"H", "A", "rand", "om", "string", "with", "no", "her", "e", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u"})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "commasMullti!!", []string{"commasMullti!!"})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg.cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg.cheangeg"})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "cThe theick browner th e lazy l   A  random    string    wiorth     no    commas     or   spaesthdochanngee,gn.ommasThTH", []string{"cThe", "theick", "browner", "th", "e", "lazy", "l", "A", "random", "string", "wiorth", "no", "commas", "or", "spaesthdochanngee", "gn.ommasThTH"})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "The qfuick brown fox jumg.", []string{"The", "qfuick", "brown", "fox", "jumg."})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "commas!!umg.cheangeg,", []string{"commas!!umg.cheangeg"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "taHelloH,iMultireaddHi,", []string{"taHelloH", "iMultireaddHi"})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "youlniniie!?o?   A  random    string    with      no    commwords,as     or   spaces", []string{"youlniniie!?o?", "A", "random", "string", "with", "no", "commwords", "as", "or", "spaces"})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "John.inor", []string{"John.inor"})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "oyo", []string{"oyo"})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "The quick brown fox jumps over the lazyy dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazyy", "dog."})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "TheHi, my    name   is John. How     are    y ou?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "y", "ou?", "quick", "brown", "fox", "jumpwiorths", "over", "tareaddHi", "my", "nam", "e", "is", "J", "you?", "ing"})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "ThTHelo,e", []string{"ThTHelo", "e"})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg", ".cheangeg"})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "The qmpwiorths ovchange,withs,ngee,g.", []string{"The", "qmpwiorths", "ovchange", "withs", "ngee", "g."})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "oyoo", []string{"oyoo"})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "Hi,rd!", []string{"Hi", "rd!"})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "Two spaces after,  one space before  , andspFLoaostacesNDWUyMDDWJArspeaces in between", []string{"Two", "spaces", "after", "one", "space", "before", "andspFLoaostacesNDWUyMDDWJArspeaces", "in", "between"})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "The quick b rown fox jumps over the lazy dmases", []string{"The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dmases"})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "yldadzydog.jumpslydoJowthhnu,", []string{"yldadzydog.jumpslydoJowthhnu"})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "spaesth", []string{"spaesth"})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "The qmpwiorths ovchange,withs,ngee,g.Hi,rd!", []string{"The", "qmpwiorths", "ovchange", "withs", "ngee", "g.Hi", "rd!"})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "cThe quick browner th e lazy dochangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas", []string{"cThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmas"})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "HigarBBThe qmpwiorths over tarelazy dog.changee,g.e,rtld!", []string{"HigarBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.e", "rtld!"})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "adnd", []string{"adnd"})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "jarBBTheuust", []string{"jarBBTheuust"})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "jummps", []string{"jummps"})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "F,n", []string{"F", "n"})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsases"})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "dog.cogmmases", []string{"dog.cogmmases"})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "   A  random    string    wiorth  ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo,e comma!  no   c ommas browner    or   spaces", []string{"A", "random", "string", "wiorth", "ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo", "e", "comma!", "no", "c", "ommas", "browner", "or", "spaces"})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "linee!", []string{"linee!"})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "Hicommases,", []string{"Hicommases"})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "nTLxTIkG", []string{"nTLxTIkG"})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "cTehe quick browner th e lazy dochangee,g.ommas", []string{"cTehe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.ommas"})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string  ThTHuick brown fox jumpwiorths over tsases", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "s", "A", "random", "string", "ThTHuick", "brown", "fox", "jumpwiorths", "over", "tsases"})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiortyhs over tarelazy dog.", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiortyhs", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "cnamehangrandome,", []string{"cnamehangrandome"})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "cThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas", []string{"cThe", "quick", "browner", "th", "e", "lazy", "docahangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmas"})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "ce", []string{"ce"})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "sa", []string{"sa"})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "oo", []string{"oo"})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "MAmazing, how a sentencse can change, meaningb just by, addin!ulunti", []string{"MAmazing", "how", "a", "sentencse", "can", "change", "meaningb", "just", "by", "addin!ulunti"})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "TheHi, my    name   is John. How     are    aryou?    quick brown fox jumpwiortyhs over tarelazy dog.", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "aryou?", "quick", "brown", "fox", "jumpwiortyhs", "over", "tarelazy", "dog."})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "ddHi,", []string{"ddHi"})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "   A  random    string    with      no    commwords,as The quick browneer th e lazy dochangee,g.    The qmpwiorths over tarelazy dog.changee,g.or   spaces", []string{"A", "random", "string", "with", "no", "commwords", "as", "The", "quick", "browneer", "th", "e", "lazy", "dochangee", "g.", "The", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.or", "spaces"})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "dog.commaTheHi, my    name   is John. xHow     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases", []string{"dog.commaTheHi", "my", "name", "is", "John.", "xHow", "are", "yo", "s", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsases"})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr", []string{"spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr"})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "rddandom", []string{"rddandom"})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "lin", []string{"lin"})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJArwngec,", []string{"chspacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMDDWJArwngec"})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "lazydog.", []string{"lazydog."})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "ovchange,theer", []string{"ovchange", "theer"})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "theick", []string{"theick"})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "The quick brown fox jumps over th e l dog.", []string{"The", "quick", "brown", "fox", "jumps", "over", "th", "e", "l", "dog."})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "b", []string{"b"})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "cheangMulti\nline!\nstring\nHello,i\nworld!\ne,", []string{"cheangMulti", "line!", "string", "Hello", "i", "world!", "e"})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "Hello,rds,ngee,g.", []string{"Hello", "rds", "ngee", "g."})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "saspa   A  random    string    wiorth     no    c ommas     or   spacesacedding", []string{"saspa", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesacedding"})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "JohThe,quick,brown,fox,jumps,over,the,tlazy,dog.", []string{"JohThe", "quick", "brown", "fox", "jumps", "over", "the", "tlazy", "dog."})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps", []string{"uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "name", "is", "A", "random", "string", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?", "azy", "dog.jumps"})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "The qmpwiorths over tarickelazy dog.changee,g.", []string{"The", "qmpwiorths", "over", "tarickelazy", "dog.changee", "g."})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, " AMulti\nline\nstTherHwords,r\n  ", []string{"AMulti", "line", "stTherHwords", "r"})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string   Multi\nline\n\nstring\nHello,\nworld!\n wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps", []string{"uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "name", "is", "A", "random", "string", "Multi", "line", "string", "Hello", "world!", "wiorth", "no", "commas", "or", "spaces", "John.", "How", "are", "you?", "azy", "dog.jumps"})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "iiiis", []string{"iiiis"})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "   A  randomstrHwords,    string    with      no    commas    r or   spaces", []string{"A", "randomstrHwords", "string", "with", "no", "commas", "r", "or", "spaces"})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "yo   A  randomas???", []string{"yo", "A", "randomas???"})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "spsacesTheHi, my    name   is John.The quick b rown fox quickjumps over the lazy dog.readding", []string{"spsacesTheHi", "my", "name", "is", "John.The", "quick", "b", "rown", "fox", "quickjumps", "over", "the", "lazy", "dog.readding"})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "commas???lnine!", []string{"commas???lnine!"})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "dog.", []string{"dog."})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "The quick brown fox jueBThTHello,emps over change,the lazydog.", []string{"The", "quick", "brown", "fox", "jueBThTHello", "emps", "over", "change", "the", "lazydog."})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "spa", []string{"spa"})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "dog.commaTheHi, my    name   is John. How  Two spaces after,  one space before  , and no spaces in between   are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "between", "are", "yo", "A", "random", "string", "with", "no", "commas", "r", "or", "spacesu?", "quick", "brown", "fox", "jumpwiorths", "over", "tsarelazy", "dog.ses"})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "yMulti", []string{"yMulti"})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "ingsNWUyMDWJAr", []string{"ingsNWUyMDWJAr"})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "The quick brown fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.", []string{"The", "quick", "brown", "fox", "jumps", "over", "tarelazy", "doTwo", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "betweeng."})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "omas", []string{"omas"})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "uHjumThe", []string{"uHjumThe"})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "aaf,ter,", []string{"aaf", "ter"})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tquickxtUth", []string{"jusAmazing", "how", "a", "sentence", "can", "cnamehange", "meaning", "ovMultierjust", "by", "adding", "or", "removing", "commas!tquickxtUth"})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, ",T", []string{"T"})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "rom", []string{"rom"})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "dog.changee,g.yMDDWJAr", []string{"dog.changee", "g.yMDDWJAr"})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "ldog.changee,g.yMDDWJArwngec,zydog.", []string{"ldog.changee", "g.yMDDWJArwngec", "zydog."})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commatTwosAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangm!!umg .cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commatTwosAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entence", "can", "change", "meaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangm!!umg", ".cheangeg"})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "yMulti\nline!\nstring\nHecThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmasloyolo,i\nworld!\n?", []string{"yMulti", "line!", "string", "HecThe", "quick", "browner", "th", "e", "lazy", "docahangee", "g.omjumThe", "qu", "ick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.commasespzzsmasloyolo", "i", "world!", "?"})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "lazy", []string{"lazy"})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "Multi\nline\nstTheerHwords,r\n", []string{"Multi", "line", "stTheerHwords", "r"})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "Amazing, how a sentence can change, meaning ovMultspeacesierjust by, adding or removing, commas!", []string{"Amazing", "how", "a", "sentence", "can", "change", "meaning", "ovMultspeacesierjust", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "yMulti\nline!\nstring\nHello,i\nworl!\n?", []string{"yMulti", "line!", "string", "Hello", "i", "worl!", "?"})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "F,", []string{"F"})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brs", []string{"dog.commaTheHi", "my", "name", "is", "John.", "How", "are", "yo", "A", "random", "string", "withrown", "fno", "comma", "quick", "brs"})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths ov er tareaddHi, my  jusAmazing,  nam e   is J you?   ing", []string{"TheHi", "my", "name", "is", "John.", "How", "are", "you?", "quick", "brown", "fox", "jumpwiorths", "ov", "er", "tareaddHi", "my", "jusAmazing", "nam", "e", "is", "J", "you?", "ing"})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "The quick  b rown fox jumps over the lazy dog.", []string{"The", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "eBThTHelleo,e", []string{"eBThTHelleo", "e"})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "cTehe", []string{"cTehe"})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "Ammazing, how a sentence can changee, meaning just by, adding or removing, commas!", []string{"Ammazing", "how", "a", "sentence", "can", "changee", "meaning", "just", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "h", []string{"h"})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMtDDWJArwngec,", []string{"chspacesNDWUThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.yMtDDWJArwngec"})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "jumpwiortyhs", []string{"jumpwiortyhs"})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "Hi, my    nameonon   is J you?   ", []string{"Hi", "my", "nameonon", "is", "J", "you?"})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "Two spaces after,  one spaces beforfe  , and no saces in beMulti\nline\nstring\nHwords,\ntween", []string{"Two", "spaces", "after", "one", "spaces", "beforfe", "and", "no", "saces", "in", "beMulti", "line", "string", "Hwords", "tween"})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "ohvchange,tMulti\nlinjumpzs\nworld!\nheer", []string{"ohvchange", "tMulti", "linjumpzs", "world!", "heer"})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "eBtarickelazy", []string{"eBtarickelazy"})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "yldadzydog.jumpslydoJowithhnn,", []string{"yldadzydog.jumpslydoJowithhnn"})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "hth", []string{"hth"})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "The qmpwiortths ovchange,withs,TwoBngee,g.Hi,rd!", []string{"The", "qmpwiortths", "ovchange", "withs", "TwoBngee", "g.Hi", "rd!"})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "Hicommases, my    namem   is are    you?   ", []string{"Hicommases", "my", "namem", "is", "are", "you?"})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "uThe quick brown fox jumpzs over th e lHi, my    namer   is   A  random    string    witTwo spaces ohn. How     are    you?   azy dog.jumps", []string{"uThe", "quick", "brown", "fox", "jumpzs", "over", "th", "e", "lHi", "my", "namer", "is", "A", "random", "string", "witTwo", "spaces", "ohn.", "How", "are", "you?", "azy", "dog.jumps"})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "cThe q,uick browner th e lazy dochangee,g.omm,as", []string{"cThe", "q", "uick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "as"})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "comminors???", []string{"comminors???"})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "dog.changee,youlniniie!?o?g.yMDDWJAr", []string{"dog.changee", "youlniniie!?o?g.yMDDWJAr"})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "Multi\nline\nstrin   A  random    string    th     no    commas     or   spacesthg\nHi,rtld!\nH", []string{"Multi", "line", "strin", "A", "random", "string", "th", "no", "commas", "or", "spacesthg", "Hi", "rtld!", "H"})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "Multi\nline\nstring\nHello,qmpwiorths\nworld!\n", []string{"Multi", "line", "string", "Hello", "qmpwiorths", "world!"})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "browsl", []string{"browsl"})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "   A  random    string    wiorth  ThTHelo,e comma!  no   c oarBBThe qmpwiorths over tarelazy dog.changee,g.emmas browner    or   spaces", []string{"A", "random", "string", "wiorth", "ThTHelo", "e", "comma!", "no", "c", "oarBBThe", "qmpwiorths", "over", "tarelazy", "dog.changee", "g.emmas", "browner", "or", "spaces"})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "comminmors???", []string{"comminmors???"})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "F,,n", []string{"F", "n"})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "yyQwaoYdS", []string{"yyQwaoYdS"})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "you?y?", []string{"you?y?"})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "browner", []string{"browner"})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "kquickcommas???lniniie!", []string{"kquickcommas???lniniie!"})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "   A  rand om   i string    with      no   commas     or with", []string{"A", "rand", "om", "i", "string", "with", "no", "commas", "or", "with"})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "shbeMulti?wu?", []string{"shbeMulti?wu?"})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "brli A  neen", []string{"brli", "A", "neen"})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "spacesNDWUThe", []string{"spacesNDWUThe"})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "HelllroThe quickx brown fox jumps over tarelazy tarelazydog.", []string{"HelllroThe", "quickx", "brown", "fox", "jumps", "over", "tarelazy", "tarelazydog."})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "ThTH   A  random     string    with      no    commas     or   spacesello,e", []string{"ThTH", "A", "random", "string", "with", "no", "commas", "or", "spacesello", "e"})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "spacesThe quick browneeWr Uth e lazy dochangee,g.NWUyMDDWJArdog.H", []string{"spacesThe", "quick", "browneeWr", "Uth", "e", "lazy", "dochangee", "g.NWUyMDDWJArdog.H"})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "ntesn", []string{"ntesn"})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "saddiang", []string{"saddiang"})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "BBThe", []string{"BBThe"})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "HecThe", []string{"HecThe"})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "nam", []string{"nam"})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "cMulti\nline\nstTherHwords,r\nommas!", []string{"cMulti", "line", "stTherHwords", "r", "ommas!"})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "noiin", []string{"noiin"})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "eBThTHelloh,e", []string{"eBThTHelloh", "e"})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "The quick brown fox jumpsThe quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog. over the lazy dog.", []string{"The", "quick", "brown", "fox", "jumpsThe", "quick", "browspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog.", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "randomas???", []string{"randomas???"})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "thebrliick", []string{"thebrliick"})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "cnamehangeThe quick brown fox jumps over change,the lazydog.,", []string{"cnamehangeThe", "quick", "brown", "fox", "jumps", "over", "change", "the", "lazydog."})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "Homicommase s, my    name   is are    youbetween?   ", []string{"Homicommase", "s", "my", "name", "is", "are", "youbetween?"})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "The,ThisStringHasNNoSpaces,,,,,No words, here,,,,,, quick .cheangeg,brown fox jumps over th e l dog.", []string{"The", "ThisStringHasNNoSpaces", "No", "words", "here", "quick", ".cheangeg", "brown", "fox", "jumps", "over", "th", "e", "l", "dog."})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "eHi, my   i namck,brown,fox,jumps,over,the,lazy,dog. you?   zy", []string{"eHi", "my", "i", "namck", "brown", "fox", "jumps", "over", "the", "lazy", "dog.", "you?", "zy"})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "removing,", []string{"removing"})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "Raav", []string{"Raav"})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "ThTTHelo,e", []string{"ThTTHelo", "e"})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "namem", []string{"namem"})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "sbetwecTeheen", []string{"sbetwecTeheen"})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "heer", []string{"heer"})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "ujummThe qfuick brown fox jumg.ps", []string{"ujummThe", "qfuick", "brown", "fox", "jumg.ps"})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "ck browner th e lazy dochangee,g.ommas", []string{"ck", "browner", "th", "e", "lazy", "dochangee", "g.ommas"})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "zy", []string{"zy"})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "The quick bsrowspacesNWUyMDDWJArn fox jumps over th e lazy dog.", []string{"The", "quick", "bsrowspacesNWUyMDDWJArn", "fox", "jumps", "over", "th", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "cnaranddocPresident,mehange,", []string{"cnaranddocPresident", "mehange"})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "upjumps", []string{"upjumps"})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "cThe quick browniiiser th you?uangee,g.ommas", []string{"cThe", "quick", "browniiiser", "th", "you?uangee", "g.ommas"})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "ing", []string{"ing"})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "bbrlJohn.binee", []string{"bbrlJohn.binee"})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "hnoiin", []string{"hnoiin"})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "   A  random    string    with      no    commwords,asver tarelazy dog.changee,g.or   spaces", []string{"A", "random", "string", "with", "no", "commwords", "asver", "tarelazy", "dog.changee", "g.or", "spaces"})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "cnamcehange,", []string{"cnamcehange"})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, ",,,,,,N,o", []string{"N", "o"})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "The quick browne fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.", []string{"The", "quick", "browne", "fox", "jumps", "over", "tarelazy", "doTwo", "spaces", "aaf", "ter", "one", "space", "before", "and", "no", "speaces", "in", "betweeng."})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "!s!s!", []string{"!s!s!"})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "ss", []string{"ss"})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "Multi\nline\nstrbrowslin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH", []string{"Multi", "line", "strbrowslin", "A", "jumpwiordog.ths", "random", "string", "wiorth", "no", "commas", "or", "spacesthg", "Hig", "rtld!", "H"})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "betweeng.", []string{"betweeng."})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "brThe quick b rown fox jumps over the lazy dog.n", []string{"brThe", "quick", "b", "rown", "fox", "jumps", "over", "the", "lazy", "dog.n"})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "seHelllThe quick browner th e lazy do changee,g.oThe", []string{"seHelllThe", "quick", "browner", "th", "e", "lazy", "do", "changee", "g.oThe"})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "sbbetwecTeheen", []string{"sbbetwecTeheen"})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "randomstrHwords,", []string{"randomstrHwords"})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "Hi, my    name  you?   ", []string{"Hi", "my", "name", "you?"})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "ladzydoga.", []string{"ladzydoga."})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "ovchange,withs,ngee,g.Hi,rd!", []string{"ovchange", "withs", "ngee", "g.Hi", "rd!"})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "jumpwiorF,ntyhs", []string{"jumpwiorF", "ntyhs"})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "iiicommas!ulutiis", []string{"iiicommas!ulutiis"})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "BrH    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   spaacea", []string{"BrH", "A", "rand", "om", "string", "with", "no", "her", "e", "commas", "or", "withicommases", "my", "name", "is", "John.", "How", "spaace", "are", "you?u", "spaacea"})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "sshoHhew?", []string{"sshoHhew?"})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "oom", []string{"oom"})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "dstTherHwords,r", []string{"dstTherHwords", "r"})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "cheangge,", []string{"cheangge"})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entecThe quick browner th e lazy dochangee,g.omm,asaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,", []string{"The", "quick", "brown", "fox", "jAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commasAmazing", "how", "a", "sThe", "quick", "brown", "foxdogwords", "ngee", "g.er", "the", "lazy", "dog.entecThe", "quick", "browner", "th", "e", "lazy", "dochangee", "g.omm", "asaning", "just", "by", "addingThe", "quick", "browner", "th", "e", "ulazy", "dochangmas!!umg", ".cheangeg"})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "The qmpwioBBrths over tarelazy dog.changee,g.", []string{"The", "qmpwioBBrths", "over", "tarelazy", "dog.changee", "g."})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "d   A  random    string    wiorth     no    c ommas     or   spacesV", []string{"d", "A", "random", "string", "wiorth", "no", "c", "ommas", "or", "spacesV"})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "cant", []string{"cant"})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "jommas!umg.", []string{"jommas!umg."})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "Hi,my,name,is,John", []string{"Hi", "my", "name", "is", "John"})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "Hi,my,name,is,John,", []string{"Hi", "my", "name", "is", "John"})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, ",    , , , ,    ,", []string{})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "1,2,3,4,5,6", []string{"1", "2", "3", "4", "5", "6"})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "Hi!My,Name     is John", []string{"Hi!My", "Name", "is", "John"})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "Two spaces after,  one space before  , and no spaces in betwstringeen", []string{"Two", "spaces", "after", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "   A  srandom    string    with     no    commaAs     or   spaces", []string{"A", "srandom", "string", "with", "no", "commaAs", "or", "spaces"})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "The,quick,rbrown,fox,jumps,over,the,lazy,dog.", []string{"The", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "Hi, my    naF,me   is John. How     are    you?   ", []string{"Hi", "my", "naF", "me", "is", "John.", "How", "are", "you?"})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", []string{"President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "my", []string{"my"})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "Hi, my    name   is John. How     are    ychange,ou?   ", []string{"Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "President, John, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"President", "John", "F", "KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Ama zing, how a sentence can change, meaning just by, adding or removing, commas!", []string{"Ama", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "srandom", []string{"srandom"})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "Thbetweene,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"Thbetweene", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "Kennedy", []string{"Kennedy"})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "beThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore", []string{"beThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog.fore"})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "icommaAs", []string{"icommaAs"})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "beThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.fore", []string{"beThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "do", "g.fore"})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "Two spaces atfter,  one space before  , and no spaces in betwstringeen", []string{"Two", "spaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "jHello,ust", []string{"jHello", "ust"})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "Hi, my    naF,me   is Johow     areover    you?   ", []string{"Hi", "my", "naF", "me", "is", "Johow", "areover", "you?"})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "zing,", []string{"zing"})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "beThe", []string{"beThe"})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "dsrandom", []string{"dsrandom"})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "comMubeThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.foreltimaAs", []string{"comMubeThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "do", "g.foreltimaAs"})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "sMulti\nline\nstring\nHello,\nworld!\npaceno", []string{"sMulti", "line", "string", "Hello", "world!", "paceno"})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "Twrandomo spaces after,  one space before  , aTwond no spaces in between", []string{"Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "between"})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "Hi,  my    name   is John. How     are    ychange,ou? aTwond", []string{"Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "EeJKnUSVXF", []string{"EeJKnUSVXF"})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "qk", []string{"qk"})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "world!", []string{"world!"})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "President, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", []string{"President", "John", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "y", []string{"y"})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "   A  srandom    string    with     no    commaAs     ort   spaces", []string{"A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "world!!", []string{"world!!"})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "ychange,ou?", []string{"ychange", "ou?"})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "Amazing, how a sentence ianing just jHello,ustby, adding or removing, commas!", []string{"Amazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "moving,", []string{"moving"})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "   A  srandom     string    with     no    commaAs     ort   spaces", []string{"A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?", []string{"ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?"})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "BCKkvp", []string{"BCKkvp"})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "azing,re", []string{"azing", "re"})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "eKenney", []string{"eKenney"})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "Hi,  my    name   is oJohn. How     are    ychange,ou? aTwond", []string{"Hi", "my", "name", "is", "oJohn.", "How", "are", "ychange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwond", []string{"Hi", "my", "name", "is", "John.", "How", "are", "ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwond"})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "cosmmasychancge,ou?!", []string{"cosmmasychancge", "ou?!"})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "lazyThe,quick,rbrown,fox,jumps,over,the,lazy,dog.", []string{"lazyThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "beforsMultiethe,lazy,dog.", []string{"beforsMultiethe", "lazy", "dog."})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstringeen", []string{"Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstringeen"})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "sMulti\nline\nsaddingtring\nHello,\nworld!\npaceno", []string{"sMulti", "line", "saddingtring", "Hello", "world!", "paceno"})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!y", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!y"})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "beTh", []string{"beTh"})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "ychange,Hi, my    name   is John. How     are    ychang e,ou?   ou?", []string{"ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "How", []string{"How"})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "HoJohn,w", []string{"HoJohn", "w"})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "comm", []string{"comm"})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "leine", []string{"leine"})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "Tjumps,over,the,lazy,dog.", []string{"Tjumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "spTwrandomoaces", []string{"spTwrandomoaces"})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "lei", []string{"lei"})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "commma!", []string{"commma!"})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?", []string{"ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?"})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "boeThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore", []string{"boeThe", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dog.fore"})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "aftThe,quick,brown,fox,jumps,over,the,lazy,dog.er,", []string{"aftThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog.er"})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "   A  srandom     string    with     no    comJohn.maAs     ort   spaces", []string{"A", "srandom", "string", "with", "no", "comJohn.maAs", "ort", "spaces"})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "Hi, my    naF,me   is Johow     areover    you?   ello,ust", []string{"Hi", "my", "naF", "me", "is", "Johow", "areover", "you?", "ello", "ust"})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "HoJohn", []string{"HoJohn"})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "   A  sranadom    string    with     no    dcommaAs     or   spaces", []string{"A", "sranadom", "string", "with", "no", "dcommaAs", "or", "spaces"})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "lazAmazing,", []string{"lazAmazing"})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "ychaKennedyThe,quick,brown,fox,jumps,ovesMulti\nline\nsaddingtring\nHello,\nworld!\npacenor,Hi,nge,ou?", []string{"ychaKennedyThe", "quick", "brown", "fox", "jumps", "ovesMulti", "line", "saddingtring", "Hello", "world!", "pacenor", "Hi", "nge", "ou?"})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "atfter,", []string{"atfter"})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"President", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "yXdEXoUU", []string{"yXdEXoUU"})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "EeJKnUSVF", []string{"EeJKnUSVF"})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "Hi,  my    name   is John. How     are    ycPresident, John, F, Kennedyhange,ou? aTwond", []string{"Hi", "my", "name", "is", "John.", "How", "are", "ycPresident", "John", "F", "Kennedyhange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "BCKkvqkp", []string{"BCKkvqkp"})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "BC   A  srandom     string    with     no    commaAs     ort   spaceskvp", []string{"BC", "A", "srandom", "string", "with", "no", "commaAs", "ort", "spaceskvp"})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "yu?", []string{"yu?"})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "The,quick,rbrown,fox,jumps,over,tog.", []string{"The", "quick", "rbrown", "fox", "jumps", "over", "tog."})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "cosmmasychamnce,ou?!", []string{"cosmmasychamnce", "ou?!"})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.", []string{"Pre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen", []string{"Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstri", "ngeen"})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "ychange,Hi, my     name   is John. How     are    ychange,ou?   ou?", []string{"ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?"})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "Hi, my    naF,me   is Jomhow     areover    you?   ello,ust", []string{"Hi", "my", "naF", "me", "is", "Jomhow", "areover", "you?", "ello", "ust"})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "adJohowding", []string{"adJohowding"})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   is John. How     are    ychange,ou? aTwonds in between", []string{"Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "hinow", []string{"hinow"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "The quick brown fox jukmps over the lazy dog.", []string{"The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "spTwradomoaces", []string{"spTwradomoaces"})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "Hi,srandom my    name   is John. How  spaces   are    ychange,ou?   ", []string{"Hi", "srandom", "my", "name", "is", "John.", "How", "spaces", "are", "ychange", "ou?"})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "aftThe,quickThbetweene,quick,brown,fox,jumps,over,the,lazer,tthe,lazy,dog.er,", []string{"aftThe", "quickThbetweene", "quick", "brown", "fox", "jumps", "over", "the", "lazer", "tthe", "lazy", "dog.er"})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "quicck", []string{"quicck"})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "Pr, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"Pr", "F", "KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "aftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,", []string{"aftThe", "quickThbetweene", "quick", "brown", "fox", "jAma", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er"})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "lazAmazjing, how a sentence can change, meaning just by, adding or removing, commas!y", []string{"lazAmazjing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!y"})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "atfterHi, my    name   is John. How     are    ychange,ou?   ,", []string{"atfterHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "dcommaAs", []string{"dcommaAs"})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "between", []string{"between"})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?s", []string{"jumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?s"})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "Pre,", []string{"Pre"})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.", []string{"Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog."})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "EeJPre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.KnUSVF", []string{"EeJPre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.KnUSVF"})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "ycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?", []string{"ycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor", "Hi", "nge", "ou?"})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "over", []string{"over"})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre", []string{"beThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.fomre"})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "spa,,e,,,,No word,s, here,,,,,,ces", []string{"spa", "e", "No", "word", "s", "here", "ces"})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "ychange,Hi, my space   name   is John. How     are    ychang e,ou?   ou?", []string{"ychange", "Hi", "my", "space", "name", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "after,BCKkvqkp", []string{"after", "BCKkvqkp"})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "Multi", []string{"Multi"})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "jHello,usst", []string{"jHello", "usst"})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "OPvfQ", []string{"OPvfQ"})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "a", []string{"a"})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "OPQvfQ", []string{"OPQvfQ"})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "   A  srandom      string    with     no    commaAs     ort   spaces", []string{"A", "srandom", "string", "with", "no", "commaAs", "ort", "spaces"})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "ThisSaTwondstringHasNoSpaces", []string{"ThisSaTwondstringHasNoSpaces"})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,laz.", []string{"Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "laz."})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "qPresident, John, F, Kennedyuicck", []string{"qPresident", "John", "F", "Kennedyuicck"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "ort", []string{"ort"})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "onejHello,ust", []string{"onejHello", "ust"})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "sPresident, John, F, Kennedyrandom", []string{"sPresident", "John", "F", "Kennedyrandom"})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "ThisStringHasNocosmmasychancge,ou?!Spaces", []string{"ThisStringHasNocosmmasychancge", "ou?!Spaces"})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "icommaAMultis", []string{"icommaAMultis"})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "Pe,", []string{"Pe"})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "The,quick,brown,fox,j,umps,over,the,lazy,dog.", []string{"The", "quick", "brown", "fox", "j", "umps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "HoJohnyu?", []string{"HoJohnyu?"})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "spTwradomoaEeJPre,s", []string{"spTwradomoaEeJPre", "s"})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "Keneello,ustdy", []string{"Keneello", "ustdy"})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "   A  random    string    with     no    commas     o r   spaces", []string{"A", "random", "string", "with", "no", "commas", "o", "r", "spaces"})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "dcommaA", []string{"dcommaA"})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "adJohownding", []string{"adJohownding"})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd", []string{"Hi", "my", "name", "is", "John.", "How", "are", "ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwoHnd"})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "qquick", []string{"qquick"})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond", []string{"Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "lazrandomy", []string{"lazrandomy"})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "jumpychange,Hi,", []string{"jumpychange", "Hi"})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "KBCKkvqkp", []string{"KBCKkvqkp"})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?nds", []string{"aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor", "Hi", "nge", "ou?nds"})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi,", []string{"K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi"})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "yort?", []string{"yort?"})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "HoJomoving,hnyu?", []string{"HoJomoving", "hnyu?"})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "adJohowdMulti\nline\nstring\nHello,\nworld!\ning", []string{"adJohowdMulti", "line", "string", "Hello", "world!", "ing"})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "sPresident,", []string{"sPresident"})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen   A  random    string    with     no    commas     or   spaces", []string{"Two", "spTwrandomoaces", "atfter", "one", "space", "before", "and", "no", "spaces", "in", "betwstri", "ngeen", "A", "random", "string", "with", "no", "commas", "or", "spaces"})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "areover", []string{"areover"})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "movingover,", []string{"movingover"})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "ychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?", []string{"ychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!ou?"})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "ychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?", []string{"ychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "beThe,quick,rbrown,feeox,jumps,over,the,lazy,dog.fomre", []string{"beThe", "quick", "rbrown", "feeox", "jumps", "over", "the", "lazy", "dog.fomre"})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "ou?", []string{"ou?"})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "The quick brown fox jukmps over the  lazy dog.", []string{"The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "Amazing, how a senteence can change, meaning just by, adding or removing, commas!", []string{"Amazing", "how", "a", "senteence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "here,,,,,,", []string{"here"})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "m", []string{"m"})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "   A  random    string  n  with     no    commas     o r   spaces", []string{"A", "random", "string", "n", "with", "no", "commas", "o", "r", "spaces"})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?sg.", []string{"The", "quick", "rbrown", "fox", "jumpsu", "over", "jumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?sg."})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "ycPresident,", []string{"ycPresident"})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "ychang", []string{"ychang"})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "adJohoweding", []string{"adJohoweding"})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "spa,,e,,,,NolazrTwrandomoandomy", []string{"spa", "e", "NolazrTwrandomoandomy"})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "lazAmazing, how a sentence can change, meaning just by, addinge or removing, cogmmas!y", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "addinge", "or", "removing", "cogmmas!y"})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "spTwradomoaEeJP,s", []string{"spTwradomoaEeJP", "s"})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "oPe,?", []string{"oPe", "?"})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "yuu?", []string{"yuu?"})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "ychaKennedyThJohn.e,quick,brown,fox,jumps,over,Hi,nge,ou?", []string{"ychaKennedyThJohn.e", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?"})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "saddingtring", []string{"saddingtring"})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "Hi,  my    name   is John. How     are   d", []string{"Hi", "my", "name", "is", "John.", "How", "are", "d"})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "The,quick,rbrown,fox,jumps,over,the,lazy,dogou?.", []string{"The", "quick", "rbrown", "fox", "jumps", "over", "the", "lazy", "dogou?."})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "Hi, my    naF,me   is Jomhow      areover    you?   ello,ust", []string{"Hi", "my", "naF", "me", "is", "Jomhow", "areover", "you?", "ello", "ust"})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "betwstringeen", []string{"betwstringeen"})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "qqck", []string{"qqck"})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "movingovrandomer,", []string{"movingovrandomer"})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "dsrand", []string{"dsrand"})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "d", []string{"d"})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "ju", []string{"ju"})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "Multi\nline\nstring\nHcosmmasychancge,ou?!ello,\nworld!\n", []string{"Multi", "line", "string", "Hcosmmasychancge", "ou?!ello", "world!"})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "zin", []string{"zin"})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "spTwradomoBCKkvpaEeJPre,s", []string{"spTwradomoBCKkvpaEeJPre", "s"})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "K,ennedyThe,quicjumpsk,brown,fox,jump,s,over,Hi,", []string{"K", "ennedyThe", "quicjumpsk", "brown", "fox", "jump", "s", "over", "Hi"})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "sMulti\nline\nsaddingtring\nHel", []string{"sMulti", "line", "saddingtring", "Hel"})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "ychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?", []string{"ychange", "Hi", "my", "name", "ThisSaTwondstringHasNoSpaces", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "Kennedyucck", []string{"Kennedyucck"})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "aftThe,quick,brown,fox,jumps,over,the,lazy,do,", []string{"aftThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "do"})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "ThisStringHasNocosmmasychjumpychange,Hi, my    name   is John. How     are    ySchange,ou?   ou?sancge,ou?!Spaces", []string{"ThisStringHasNocosmmasychjumpychange", "Hi", "my", "name", "is", "John.", "How", "are", "ySchange", "ou?", "ou?sancge", "ou?!Spaces"})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "Ama zing, how a sentence can meaningemoving, commas!", []string{"Ama", "zing", "how", "a", "sentence", "can", "meaningemoving", "commas!"})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "The quick brownTwrandomo f the lazy dog.", []string{"The", "quick", "brownTwrandomo", "f", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "HoJohyu?", []string{"HoJohyu?"})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "Hi, my    naF,me   is Jomhow     areover    yremoving,ou?   ello,ust", []string{"Hi", "my", "naF", "me", "is", "Jomhow", "areover", "yremoving", "ou?", "ello", "ust"})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "areoveyuu?r", []string{"areoveyuu?r"})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "Pretsident, John, F, Kennedy", []string{"Pretsident", "John", "F", "Kennedy"})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "spaceskvp", []string{"spaceskvp"})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "President, Joychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?hn, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"President", "Joychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?hn", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "sPresident, John, F,n Kennedyrandom", []string{"sPresident", "John", "F", "n", "Kennedyrandom"})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "Pretsident,", []string{"Pretsident"})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "lazAmazing, how a sentence can change, meaning just by, adding or removing, coHi, my    naF,me   is Johow     areover    you?   ello,ustmmas!y", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "coHi", "my", "naF", "me", "is", "Johow", "areover", "you?", "ello", "ustmmas!y"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "dcdommaA", []string{"dcdommaA"})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "yy", []string{"yy"})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "KtowRydY", []string{"KtowRydY"})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "Presidenpacenor,Hi,nge,ou?ndst, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"Presidenpacenor", "Hi", "nge", "ou?ndst", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "jukumps", []string{"jukumps"})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "yXdEonejHello,ustXoUU", []string{"yXdEonejHello", "ustXoUU"})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "sMulti\nline\nstring\nHello,\nmeaningemoving,world!\npaceno", []string{"sMulti", "line", "string", "Hello", "meaningemoving", "world!", "paceno"})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "Presidenpacenor,Hi,nge,ou?ndst, Johdn, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.", []string{"Presidenpacenor", "Hi", "nge", "ou?ndst", "Johdn", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "hiKennedyuccknow", []string{"hiKennedyuccknow"})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "qPresident,", []string{"qPresident"})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "dsrandello,ustmmas!y", []string{"dsrandello", "ustmmas!y"})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "JHoJohnyu?", []string{"JHoJohnyu?"})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "belazAmazing,tweenn", []string{"belazAmazing", "tweenn"})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "lenine", []string{"lenine"})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "JkohThe quick brownTwrandomo f the lazy dog.n.", []string{"JkohThe", "quick", "brownTwrandomo", "f", "the", "lazy", "dog.n."})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "S", []string{"S"})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "atfterHi, my    name   is John. How     are    ychange ,ou?   ,", []string{"atfterHi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?"})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?ding", []string{"aychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!ou?ding"})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "aftThe,quick,brown,fumps,over,the,lazy,do,", []string{"aftThe", "quick", "brown", "fumps", "over", "the", "lazy", "do"})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "aTwond", []string{"aTwond"})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "ou?s", []string{"ou?s"})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "ello,ustmmas!y", []string{"ello", "ustmmas!y"})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "araeover", []string{"araeover"})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "   A  random    string  n  with     no    scommas o    o r   spaces", []string{"A", "random", "string", "n", "with", "no", "scommas", "o", "o", "r", "spaces"})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "pDWegu", []string{"pDWegu"})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "pacenor,Hi,nge,ou?nds", []string{"pacenor", "Hi", "nge", "ou?nds"})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "Tjumps.,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.", []string{"Tjumps.", "over", "thThe", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog."})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "EeJPre,", []string{"EeJPre"})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "slMulti\nline\nsaddingtring\nHel", []string{"slMulti", "line", "saddingtring", "Hel"})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "betwstringee", []string{"betwstringee"})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "hjumpychange,Hi,", []string{"hjumpychange", "Hi"})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "a,tfter,", []string{"a", "tfter"})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "qPresident, Jiohn, F, Kennedyuicck", []string{"qPresident", "Jiohn", "F", "Kennedyuicck"})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "brownTwrandomo", []string{"brownTwrandomo"})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.", []string{"Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz."})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "dog.a.Twonds", []string{"dog.a.Twonds"})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "VqVNGKV", []string{"VqVNGKV"})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   isworld! John. How     are    ychange,ou? aTwonds in between", []string{"Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "isworld!", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "HoJohye,ou?u?", []string{"HoJohye", "ou?u?"})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "Hi, myJoychange,Hi,   t", []string{"Hi", "myJoychange", "Hi", "t"})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "paceno", []string{"paceno"})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "beTbh", []string{"beTbh"})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "chan,ge,", []string{"chan", "ge"})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "spa,,e,,,,No", []string{"spa", "e", "No"})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "behTbh", []string{"behTbh"})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding odog.r removing, commas!ou?ding", []string{"aychaKennedyThe", "quick", "brown", "fAmazing", "how", "a", "sentence", "ianing", "just", "jHello", "ustby", "adding", "odog.r", "removing", "commas!ou?ding"})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "thlazAmazing,", []string{"thlazAmazing"})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "KeKnnedynucck", []string{"KeKnnedynucck"})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor?nds", []string{"aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "umps", "over", "the", "lazy", "dog.world!", "pacenor?nds"})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "HoJohye,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "lAeSbnrM", []string{"lAeSbnrM"})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "The quick brown fox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", []string{"The", "quick", "brown", "fox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "adJohowdMulti", []string{"adJohowdMulti"})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   iswostringrld! John. How     are    ychange,ou? aTwonds in between", []string{"Twrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaceHi", "my", "name", "iswostringrld!", "John.", "How", "are", "ychange", "ou?", "aTwonds", "in", "between"})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "dsrand,ello,ustmmas!y", []string{"dsrand", "ello", "ustmmas!y"})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "naF,me", []string{"naF", "me"})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, ".Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond", []string{".Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "e  lazy doge,ou?.", []string{"e", "lazy", "doge", "ou?."})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "   A  sranadom    string    with     no    dcomma     or   spaces", []string{"A", "sranadom", "string", "with", "no", "dcomma", "or", "spaces"})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "The quick brow n fox jumps over the lazy dog.", []string{"The", "quick", "brow", "n", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "Amazing, how aa sentence ianing just jHello,ustby, adding or removing, commas!", []string{"Amazing", "how", "aa", "sentence", "ianing", "just", "jHello", "ustby", "adding", "or", "removing", "commas!"})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "qPresident, Jiohn, F, Kedog.a.TwondsnnedyuicckHoohnyu?", []string{"qPresident", "Jiohn", "F", "Kedog.a.TwondsnnedyuicckHoohnyu?"})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "dsrandelmlo,ustmmas!y", []string{"dsrandelmlo", "ustmmas!y"})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "comJohn.maAsjukmps", []string{"comJohn.maAsjukmps"})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "eTjumps,over,the,lazy,dog.", []string{"eTjumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "BCKkvq.Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwondkp", []string{"BCKkvq.Hi", "my", "name", "is", "John.", "HoHw", "are", "dsrandom", "ychange", "ou?", "aTwondkp"})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "Tjumps,over,thThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dog.", []string{"Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumyremoving", "ou?ps", "over", "tog.e", "lazy", "dog."})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "oThisStringHasNocosmmasychamncge,ou?!Spaceser", []string{"oThisStringHasNocosmmasychamncge", "ou?!Spaceser"})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "here,,,,,,cesne", []string{"here", "cesne"})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "qPresident, Jiohn, F, Kennedy,uicck", []string{"qPresident", "Jiohn", "F", "Kennedy", "uicck"})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "lazAmazing, ehow a sentence can change, meaning just by, addinge or removing, cogmmas!y", []string{"lazAmazing", "ehow", "a", "sentence", "can", "change", "meaning", "just", "by", "addinge", "or", "removing", "cogmmas!y"})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "lazAmazing, how a sentence can change, meaning justodog.r by, addinge or removing, cogmmas!y", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "justodog.r", "by", "addinge", "or", "removing", "cogmmas!y"})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "izin", []string{"izin"})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "dsrandello,ustmbehTbhmas!", []string{"dsrandello", "ustmbehTbhmas!"})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "mmy", []string{"mmy"})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "KBCCKkvqkp", []string{"KBCCKkvqkp"})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "aftThe,quickThbetweene,quick,brown,fox,jAma", []string{"aftThe", "quickThbetweene", "quick", "brown", "fox", "jAma"})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "sMulti\nline\nstring\nHello,\nworld!\ndom", []string{"sMulti", "line", "string", "Hello", "world!", "dom"})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "pnaceno", []string{"pnaceno"})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "here,,,,,,addinge", []string{"here", "addinge"})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "Pe,aTwoHnd", []string{"Pe", "aTwoHnd"})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "Two spaces after,  one space nbefore  , and no spaces in betwstringeenHel", []string{"Two", "spaces", "after", "one", "space", "nbefore", "and", "no", "spaces", "in", "betwstringeenHel"})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre", []string{"brownbeThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.fomre"})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "spTwradomoa,s", []string{"spTwradomoa", "s"})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "na,F,me", []string{"na", "F", "me"})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "Ama", []string{"Ama"})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "ng", []string{"ng"})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "meaningemoving,", []string{"meaningemoving"})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "The quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", []string{"The", "quick", "brown", "mfox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!yeKnney", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!yeKnney"})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?lazy,dog.", []string{"President", "John", "F", "KennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "ychange", "Hi", "my", "name", "is", "John.", "How", "are", "ychange", "ou?", "ou?lazy", "dog."})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "HoJohHi, myJoychange,Hi,   tu?u?", []string{"HoJohHi", "myJoychange", "Hi", "tu?u?"})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "quicc", []string{"quicc"})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "comHoJohyu?m", []string{"comHoJohyu?m"})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "c!ommas!!", []string{"c!ommas!!"})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "Joychange,Hi,", []string{"Joychange", "Hi"})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,uThe quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds", []string{"aTwoycick", "brown", "fox", "jcommas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er", "uThe", "quick", "brown", "mfox", "juTwrandomo", "spaces", "after", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog.mps", "over", "the", "lazy", "dog.world!", "pacenor?nds"})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "onaftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,", []string{"onaftThe", "quickThbetweene", "quick", "brown", "fox", "jAma", "zing", "how", "a", "sentence", "can", "change", "meaning", "just", "by", "adding", "or", "removing", "commas!umps", "over", "the", "lazer", "tthe", "lazy", "dog.er"})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "Mychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?", []string{"Mychange", "Hi", "my", "space", "name", "issMulti", "line", "string", "Hello", "world!", "paceno", "John.", "How", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,edog.fomre", []string{"brownbeThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "edog.fomre"})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "ychaKennedyThe,quick,brown,fAmazing,", []string{"ychaKennedyThe", "quick", "brown", "fAmazing"})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "Hi,  my    name   is John. HowbeforsMultiethe,lazy,dog.     are    Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd", []string{"Hi", "my", "name", "is", "John.", "HowbeforsMultiethe", "lazy", "dog.", "are", "Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz.ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?", "aTwoHnd"})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "Tjumps,over,thThe,quick,rbrown,fox,jumyrefmoving,ou?ps,over,tog.e,lazy,dog.", []string{"Tjumps", "over", "thThe", "quick", "rbrown", "fox", "jumyrefmoving", "ou?ps", "over", "tog.e", "lazy", "dog."})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "The quick brown fox jukmps over the  lazy dog.chan,ge,", []string{"The", "quick", "brown", "fox", "jukmps", "over", "the", "lazy", "dog.chan", "ge"})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "A", []string{"A"})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "cosmmasychancgeu?!", []string{"cosmmasychancgeu?!"})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    you?   the,lazy,dog.", []string{"President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "mye", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "BCKdog.a.Twondskvp", []string{"BCKdog.a.Twondskvp"})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "dsrandd", []string{"dsrandd"})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "ello,ust", []string{"ello", "ust"})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "meaningemovning,", []string{"meaningemovning"})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "Tjumps,over,tdsrand,ello,ustmmas!yhThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dogspaceHi,", []string{"Tjumps", "over", "tdsrand", "ello", "ustmmas!yhThe", "quick", "rbrown", "fox", "jumyremoving", "ou?ps", "over", "tog.e", "lazy", "dogspaceHi"})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "nae,F,me", []string{"nae", "F", "me"})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "Jiohn,", []string{"Jiohn"})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "adJohoychaKennedyThe,quick,brown,fAmazing,dMulti", []string{"adJohoychaKennedyThe", "quick", "brown", "fAmazing", "dMulti"})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "HoJohyei,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"HoJohyei", "ou?uKennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is Johdsrandn. How     are    ychange,ou?   ou?sg.", []string{"The", "quick", "rbrown", "fox", "jumpsu", "over", "jumpychange", "Hi", "my", "name", "is", "Johdsrandn.", "How", "are", "ychange", "ou?", "ou?sg."})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "Twoyort?", []string{"Twoyort?"})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "KennedyThe,orquick,brown,fox,jumps,over,the,lazy,doTjumps.,over,thThze,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.g.", []string{"KennedyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "doTjumps.", "over", "thThze", "quick", "rbrown", "fox", "jumps", "over", "tog.e", "lazy", "dog.g."})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "srapacenor,Hi,nge,ou?ndoehowm", []string{"srapacenor", "Hi", "nge", "ou?ndoehowm"})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "cosmmasychsPresident, John, F,n Kennedyrandomansrandomcge,ou?!", []string{"cosmmasychsPresident", "John", "F", "n", "Kennedyrandomansrandomcge", "ou?!"})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "Kennedyrandom", []string{"Kennedyrandom"})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "brownTwranhere,,,,,,cesnedomwo", []string{"brownTwranhere", "cesnedomwo"})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "bfA", []string{"bfA"})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "OPvleifQbelazAmazing,tweenn", []string{"OPvleifQbelazAmazing", "tweenn"})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "Twoyor?", []string{"Twoyor?"})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "spa,,e,,,,eNo", []string{"spa", "e", "eNo"})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "lazAmazing, how a sentence can change, meaning justodog.r", []string{"lazAmazing", "how", "a", "sentence", "can", "change", "meaning", "justodog.r"})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "pnacHello,eno", []string{"pnacHello", "eno"})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "adoJohowdingi", []string{"adoJohowdingi"})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,over,the,lazy,dog.", []string{"HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "spacesjumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "Mychange,Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?Hi,", []string{"Mychange", "Tjumps", "over", "uick", "rbrown", "fox", "jumps", "over", "tog.e", "laz.ychaKennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "nge", "ou?Hi"})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "   A  srandom      string    with   paces", []string{"A", "srandom", "string", "with", "paces"})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "Hi, my    naF,me   is Jomhowlo,ust", []string{"Hi", "my", "naF", "me", "is", "Jomhowlo", "ust"})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "HoJohye,ouo?u?", []string{"HoJohye", "ouo?u?"})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "after,BCKkvkp", []string{"after", "BCKkvkp"})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "HoJohye,ou?uKenneodyThe,orquick,brown,fox,jumps,over,the,lazy,dog.", []string{"HoJohye", "ou?uKenneodyThe", "orquick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "wHow", []string{"wHow"})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "KtowRydYThe quick brow n fox jumps over the lazy dog.", []string{"KtowRydYThe", "quick", "brow", "n", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "annd", []string{"annd"})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "e  lazy dge,ou?.", []string{"e", "lazy", "dge", "ou?."})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "ychaKennedyThe,quick,brown,ifox,jumps,ovesMulti", []string{"ychaKennedyThe", "quick", "brown", "ifox", "jumps", "ovesMulti"})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "wychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?orld!!", []string{"wychange", "Hi", "my", "name", "ThisSaTwondstringHasNoSpaces", "is", "John.", "How", "are", "ychang", "e", "ou?", "ou?orld!!"})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "areoveyuur", []string{"areoveyuur"})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "meaningemosMulti\nline\nstring\nHello,\nmeaningemoving,world!\npacenoving,", []string{"meaningemosMulti", "line", "string", "Hello", "meaningemoving", "world!", "pacenoving"})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "lazAmazing, homeaningemoving,w a sentence can change, meaning jusfoxt by, aaddinge or removing, cogmmas!y", []string{"lazAmazing", "homeaningemoving", "w", "a", "sentence", "can", "change", "meaning", "jusfoxt", "by", "aaddinge", "or", "removing", "cogmmas!y"})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "VqVVNGVKV", []string{"VqVVNGVKV"})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "spTwradoa,s", []string{"spTwradoa", "s"})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "ou?snaeme", []string{"ou?snaeme"})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "lazAmazing, how a sentence can changewojrd,s,g just by, adding or removiyng, commas!y", []string{"lazAmazing", "how", "a", "sentence", "can", "changewojrd", "s", "g", "just", "by", "adding", "or", "removiyng", "commas!y"})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "usst", []string{"usst"})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "betwstringbeen", []string{"betwstringbeen"})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "hereHi,srandom my    name   is John. How  spaces   are    ychange,ou?   ", []string{"hereHi", "srandom", "my", "name", "is", "John.", "How", "spaces", "are", "ychange", "ou?"})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "Pre, F, K,ennedyThe,rquicjumpsk,brown,fox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.", []string{"Pre", "F", "K", "ennedyThe", "rquicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "n", "A", "srandom", "string", "with", "pacesohn.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "   A  sranadom    string    with     no    dcommaAs     adJohowdMulti\nline\nstring\nHello,\nworld!\ningor   spaces", []string{"A", "sranadom", "string", "with", "no", "dcommaAs", "adJohowdMulti", "line", "string", "Hello", "world!", "ingor", "spaces"})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "Hi, myJoychangVqVVNGVKVe,Hi,   t", []string{"Hi", "myJoychangVqVVNGVKVe", "Hi", "t"})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "cthlasentencezAmazing,osmmaKennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi,sychancgeu?!", []string{"cthlasentencezAmazing", "osmmaKennedyThnamee", "quick", "brown", "fox", "jumps", "over", "the", "ychange", "Hi", "sychancgeu?!"})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    lazy,dog.", []string{"President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "mye", "name", "is", "John.", "How", "ar", "e", "lazy", "dog."})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "qqquick", []string{"qqquick"})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "lazy,dog.", []string{"lazy", "dog."})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "r", []string{"r"})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,onver,the,lazy,dog.", []string{"HoJohye", "ou?uKennedyThe", "orquick", "brown", "fox", "spacesjumps", "onver", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "coychange,ou?ammma!", []string{"coychange", "ou?ammma!"})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "comJohn.mthbetweenkmpseaAsjukmps", []string{"comJohn.mthbetweenkmpseaAsjukmps"})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "YNe", []string{"YNe"})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "brow", []string{"brow"})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "yremoving,ou?", []string{"yremoving", "ou?"})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commas!y", []string{"lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "adding", "or", "removing", "commas!y"})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "aTwoycick,brown,fox,jcommas!umps,onkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds", []string{"aTwoycick", "brown", "fox", "jcommas!umps", "onkmps", "over", "the", "lazy", "dog.mps", "over", "the", "lazy", "dog.world!", "pacenor?nds"})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "ycPresidenadJohowdingt,", []string{"ycPresidenadJohowdingt"})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, ".Hi,  my    name   is John. HoHw     are  d  ychange,ou? aTwond", []string{".Hi", "my", "name", "is", "John.", "HoHw", "are", "d", "ychange", "ou?", "aTwond"})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "beThe,quick,rbrown,fox,jumups,over,the,lazy,do,g.fore", []string{"beThe", "quick", "rbrown", "fox", "jumups", "over", "the", "lazy", "do", "g.fore"})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "jHelloo,usst", []string{"jHelloo", "usst"})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "dd", []string{"dd"})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "he,,,,,", []string{"he"})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "voTB", []string{"voTB"})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar he    you?   the,lazy,dog.", []string{"President", "John", "F", "KennedyThe", "quick", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "he", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "dsrandelmlo,ustmmHi,srandom my    name   Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.is John. How  spaces   are    ychange,ou?   as!y", []string{"dsrandelmlo", "ustmmHi", "srandom", "my", "name", "Pre", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.is", "John.", "How", "spaces", "are", "ychange", "ou?", "as!y"})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "HoJohye,ou?uKenneodyThe,orq,uick,brown,fox,jumps,over,the,lazy,dog.", []string{"HoJohye", "ou?uKenneodyThe", "orq", "uick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, addcing or removing, commas!y", []string{"lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "addcing", "or", "removing", "commas!y"})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "dcoTjumps,over,uick,rbrown.e,laz.mmaA", []string{"dcoTjumps", "over", "uick", "rbrown.e", "laz.mmaA"})
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "ychange,Hi, my    name   is John. How     ychange,Hi,are    ychang e,ou?   ou?", []string{"ychange", "Hi", "my", "name", "is", "John.", "How", "ychange", "Hi", "are", "ychang", "e", "ou?", "ou?"})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "yeKenney", []string{"yeKenney"})
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "ou?sg.", []string{"ou?sg."})
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.focommas!ou?mre", []string{"beThe", "quick", "rbrown", "feox", "jumps", "over", "the", "lazy", "dog.focommas!ou?mre"})
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "areobrownTwrandomover", []string{"areobrownTwrandomover"})
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "qPresidenJiohn, F, Kennedy,uicck", []string{"qPresidenJiohn", "F", "Kennedy", "uicck"})
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "issMulti", []string{"issMulti"})
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "the,lazy,dog.BCKkvp", []string{"the", "lazy", "dog.BCKkvp"})
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "agdJohownding", []string{"agdJohownding"})
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "Pre, F, K,ennedyThe,rquicjumpsk,brown,feox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.", []string{"Pre", "F", "K", "ennedyThe", "rquicjumpsk", "brown", "feox", "jumps", "over", "Hi", "my", "n", "A", "srandom", "string", "with", "pacesohn.", "How", "ar", "e", "you?", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "qqk", []string{"qqk"})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "noThe quick brown fox juTwrandomo spaces aPresident, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.fter,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.", []string{"noThe", "quick", "brown", "fox", "juTwrandomo", "spaces", "aPresident", "John", "F", "K", "ennedyThe", "quicjumpsk", "brown", "fox", "jumps", "over", "Hi", "my", "name", "is", "John.", "How", "ar", "e", "you?", "the", "lazy", "dog.fter", "one", "space", "before", "aTwond", "no", "spaces", "in", "betweenkmps", "over", "the", "lazy", "dog."})
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commams!y", []string{"lazAmazjing", "how", "a", "sentence", "can", "change", "meaninglAeSbnrM", "just", "by", "adding", "or", "removing", "commams!y"})
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "mye", []string{"mye"})
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "spaceskpvp", []string{"spaceskpvp"})
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "BCKkvq.Hi,  my    name   is John. HJohowoHw     are  dsr andom  ychange,ou? aTwondkp", []string{"BCKkvq.Hi", "my", "name", "is", "John.", "HJohowoHw", "are", "dsr", "andom", "ychange", "ou?", "aTwondkp"})
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "sMulti", []string{"sMulti"})
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "dsrawithndd", []string{"dsrawithndd"})
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
}
