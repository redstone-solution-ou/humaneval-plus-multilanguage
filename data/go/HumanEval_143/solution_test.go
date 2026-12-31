package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, sentence string, expected string) {
	t.Helper()
	got := WordsInSentence(sentence)
	if got != expected {
		t.Fatalf("case %d: WordsInSentence(%q) = %q, expected %q", c, sentence, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "This is a test", "is")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "lets go for swimming", "go for")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "there is no place available here", "there is no place")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "Hi I am Hussein", "Hi am Hussein")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "go for it", "go for it")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "here", "")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "here is", "is")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "cats and dogs", "and")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "I am a developer", "am")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "elephants are huge", "are")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "the quick brown fox jumps over the lazy dog", "the quick brown fox jumps the dog")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "this code challenge is tricky", "is")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "Python programming is fun", "programming is fun")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "mathematics can be easy", "mathematics can be")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "writing clean code is important", "writing clean is")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "I love eating pizza", "pizza")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "quick sort algorithm is efficient", "quick is")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "I am a dquick sort algorithm is efficienteveloper", "am is efficienteveloper")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "mathematics can be eacsy", "mathematics can be eacsy")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "eleephants are huge", "are")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "Python programmingg is fun", "is fun")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "this code schallenge is tricky", "is")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "this code mathematics can be eacsychalleI love eating pizzangge is tricky", "mathematics can be is")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "I athe quick brown fox jumps over the lazy dogm a developer", "quick brown fox jumps the")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "Io love eaI love eating pizzaquick sort algorithm is efficientting pizza", "Io eaI is efficientting pizza")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "this acode mathematics can be eacsychalleI love eating pizzangge is tricky", "acode mathematics can be is")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "Io love eaI love eating pizort algorithm is efficientting pizza", "Io eaI is efficientting pizza")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "I athe qurown fox jumps over the lazy dogm a developer", "fox jumps the")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "quick sort algoritI love eating pizzahm is efficient", "quick pizzahm is")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "this code challenge is triycky", "is triycky")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "I am a dquick sort algorithm isp efficientevelope r", "am isp")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "eleepnhantselephanpts are huge are huge", "are are")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "I am a deper", "am deper")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "Pyththe quick brown fox jumps over the lazy dogon programming is fun", "Pyththe quick brown fox jumps the dogon programming is fun")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "this code schayllenge is tricky", "schayllenge is")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "thse quick brown fox jumps over the lazy dog", "quick brown fox jumps the dog")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "I am a dquick sort algorithm is efficientthis code challenge is triyqckyeveloper", "am is efficientthis is")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "quick soithm is efficient", "quick is")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "eleepnhantselepmathematics can be easyhanpts are huge are huge", "can be are are")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "quick sort algoritI love eaating pizzahm is efficient", "quick eaating pizzahm is")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "elephants are hugeIo love eaI love eating pizort algorithm is efficientting pizza", "are eaI is efficientting pizza")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "this code schayllI am a dquick sort algorithm is efficienteveloperenge is tricky", "am is is")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "quick sort algorithm iselephants are hugeIo love eaI love eating pizort icient", "quick iselephants are eaI")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "thse q the lazy dog", "the dog")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "I am a deveoper", "am")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "I athe qurown fox jumps over the lazy dogm a developethse q the lazy dog", "fox jumps the the dog")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "this code e is tricky", "is")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "mahthematics can be easy", "can be")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "I athe quick brown fox jumpthis code e is trickys over the lazy dogm a ddeveloper", "quick brown fox is trickys the")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "Io love eaI love eting pizort algorithm is efficientting pizza", "Io eaI eting is efficientting pizza")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "I am a deveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer", "am mathematics can be is")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "I am ad deveoper", "am ad")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "mahthematics can be e asy", "can be asy")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "Pythothis code mathematics can be eacsychalleI love eating pizzangge is trickyprogrammingg is fun", "mathematics can be is is fun")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "quick soithmc ihs efficient", "quick soithmc ihs")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "I Io love eaI love eating pizort aligorithm is effIicientting pizzaeloper", "Io eaI is pizzaeloper")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "I am a dquick sort algorithm is efficienteveloperr", "am is")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "I am a dquick sort algorithm is efficienttehis code challenge is triyqckyeveloper", "am is is")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "quick sort algoritI love eating pizzahm ist", "quick pizzahm ist")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "mahthematics can bI athe qurown fox jumps over the lazy dogm a developethse q the lazy dog asy", "can bI fox jumps the the dog asy")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "Pyththe quick brown fox jumps over the lazy dogon proeleephants are hugegramming is fun", "Pyththe quick brown fox jumps the dogon proeleephants are is fun")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "I am a develthis code schayllI am a dquick sort algorithm is efficienteveloperenge is trickyoper", "am am is is")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "quick sort algoritI love this code schallenge is trickyeating pizzahm is efficient", "quick is pizzahm is")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "writing clean code iis rimportant", "writing clean iis")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "qu ick sort algoritI love eaating pizzahm is efficzient", "qu ick eaating pizzahm is")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "qu ick sort algoritI love eaating pizzvahm is efficzient", "qu ick eaating is")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "thisI am a dquick sort algorithm is efficienteveloperchayllenge is tricky", "thisI am is is")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "quick sort algoritefficient", "quick")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "I Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloper", "Io eaI is pizzaeloper")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "eleepnhantselephanpts are hthis code e is trickyuge are huge", "are hthis is are")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "Pyththe quick brown fox jumps over the lazy dogon programmi ng is fun", "Pyththe quick brown fox jumps the dogon ng is fun")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "my", "my")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "quick soithmc ihs efficientt", "quick soithmc ihs")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "eleeeuge", "")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "Python ogramming is fun", "is fun")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "I am a deveopI Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloperer", "am deveopI Io eaI is pizzaeloperer")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "mahthematics can bI athe qurown fox jumps over the lazy dogm a developeog asy", "can bI fox jumps the asy")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "Io love eaI love eatingr pizort palgorithm is efficientting pizza", "Io eaI eatingr is efficientting pizza")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "PythothisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyng is fun", "am is is is fun")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "Pyththe quick brown fox jumps over the lazy dogonleephants are hugegramming ins fun", "Pyththe quick brown fox jumps the are ins fun")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "this code schayllI am a dqk sort algorithm is efficienteveloperenge is tricky", "am dqk is is")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "quick sort algoritI love eating phm is efficient", "quick phm is")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "Pyththe quick brown fox jumps over the lazy dogonleephants I am a developerare hugegramming ins fun", "Pyththe quick brown fox jumps the am ins fun")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "mahthematics can be easty", "can be easty")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "qu ick sort algoritI love eaating pizzvahm is efficzeient", "qu ick eaating is efficzeient")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "I am a dedveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer", "am dedveopthis mathematics can be is")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "eleepnhantsethis code challenge is triyckyhuge are huge", "is triyckyhuge are")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "mathematI love eating pizzaics can be eacsy", "can be eacsy")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "thse quick brown fox jumps oover the lazy dog", "quick brown fox jumps oover the dog")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "writing tclean code is importamathematI love eating pizzaics can be eacsynt", "writing is can be eacsynt")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "quick soithmc ihs efI am a developerficient", "quick soithmc ihs efI am")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "I am a depethisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyr", "am am is is trickyr")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "quick sI am ad deveopercient", "quick sI am ad deveopercient")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "cquick sort algorithm is efficient", "is")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "quick soitc ihs uefficient", "quick soitc ihs")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "quick sort alsgoritI love this code sct", "quick sct")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "I enge is trickyr", "is trickyr")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "I am ad deveo per", "am ad deveo per")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "quick sort algorithm is efficI am a dquick sort algorithm isp efficientevelope rient", "quick is am isp rient")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "thse quick brown fox jumps oover the ladog", "quick brown fox jumps oover the ladog")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "quick soithmc ihs effkicientt", "quick soithmc ihs effkicientt")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "mat hematics can be eacsy", "mat can be eacsy")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "tPython programming is fun", "tPython programming is fun")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "I Io love eaI love eating pizort taligorithm is efpfIicientting pizzaeloper", "Io eaI taligorithm is pizzaeloper")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "I", "")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "Io love eaI love eatingr pizort palgor ithm is efficientting pizza", "Io eaI eatingr is efficientting pizza")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "tPython programm ing is fun", "tPython ing is fun")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "science some has branches of", "science has of")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "one two three four five six seven eight nine", "one two three six seven eight")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "abcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyz", "abc defghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "aa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "this is a test for prime numbers in words within a sentence", "is for prime numbers in words")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox jumps over the lazy dog", "The quick brown fox jumps the dog")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "The cat in the hat sat on the mat", "The cat in the hat sat on the mat")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "Peter Piper picked a peck of pickled peppers", "Peter Piper of pickled peppers")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "An apple a day keeps the doctor away", "An apple day keeps the")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "The cat in tofhe ahat sat on the mat", "The cat in tofhe sat on the mat")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "doctor", "")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "test", "")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "picaaaaaad", "")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "eight", "eight")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaa")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "abcdefghijklmnopqrstuvwxyz", "")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "doctaaaaor", "")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "Peter Piper picked a peck of pipers", "Peter Piper of")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "The quicdoctorown fox jumps over the lazy dog", "The quicdoctorown fox jumps the dog")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "abcpipers", "")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "six", "six")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "aabcaaaaa", "")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "zudeUmy", "zudeUmy")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "fox", "fox")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "clwFZYzs", "")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "aaaaaa", "")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "pcicaaaaaad", "pcicaaaaaad")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "Peter Piper psomeicked a peck of pickled peppers", "Peter Piper of pickled peppers")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "The cat in tofhe ahat asat on thte mat", "The cat in tofhe on mat")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "P eter Piper picked a peck of pickled peppers", "Piper of pickled peppers")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "clwZFZYzs", "")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "aabcaaaaaa", "")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "tesst", "tesst")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "ELBDOeWCp", "")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "fodoctorx", "")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "eighpeck", "")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "dooctaaaaor", "dooctaaaaor")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "Peter Piper picked a peck of picklled peppers", "Peter Piper of peppers")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "wFZYzs", "")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "The cat in tofhe aha t asat on thte mat", "The cat in tofhe aha on mat")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "aa aaaa aaaaaa aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "wFZYs", "wFZYs")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "doctaaaaorfoforr", "")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "brown", "brown")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "doctaaaaorfoftorr", "doctaaaaorfoftorr")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "ffox", "")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "nine", "")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "Pk of pickled peppers", "Pk of pickled peppers")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "a", "")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "seven", "seven")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "psomeicked", "")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "aa aaa aaaaaaaa aaaaaaa", "aa aaa aaaaaaa")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "this is a test for prime numbers in words wit hin a sentence", "is for prime numbers in words wit hin")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "doctthreefooftorr", "doctthreefooftorr")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "abcyz", "abcyz")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "browrn", "")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "Peter Piper pipcked a peck of pickled peppers", "Peter Piper pipcked of pickled peppers")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "picked", "")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "tofhe", "tofhe")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "wit", "wit")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "aaa aaa aaaaaaaa aaaaaaa", "aaa aaa aaaaaaa")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "aaaaaaa", "aaaaaaa")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "aabcnsatumbersaaaaa", "aabcnsatumbersaaaaa")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "twnumboneers", "")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "doctthrePeter Piper picked a peck of picklled peppersefooftorr", "doctthrePeter Piper of")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "hat", "hat")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "sciencedoctaaaaor", "sciencedoctaaaaor")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "tbwnumboneers", "tbwnumboneers")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "aa", "aa")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa aaa")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "three", "three")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "lazy", "")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "docctor", "docctor")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "lazynumbers", "lazynumbers")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "jumps", "jumps")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "siis", "")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "The quicdoctorown fox jumps over thed lazy dog", "The quicdoctorown fox jumps dog")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "aha", "aha")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor", "")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "pipcked", "pipcked")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "peppersefoofrtorr", "peppersefoofrtorr")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "aaaaa", "aaaaa")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "The cat in tofhe ahat sat onaabcnsatumbersaaaaa the mat", "The cat in tofhe sat the mat")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "P", "")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "Peter Piper pickepd a peck of picklled peppers", "Peter Piper pickepd of peppers")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "browrnsix", "")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "pickedwit", "")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "science sofhas branches oaf", "science oaf")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "aaaaaaaaaaaaaaaaaaaa", "")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "aahin", "aahin")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "one", "one")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "aaaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "awordsbc", "")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "browrisnsix", "browrisnsix")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "science sofhas branches otwoaf", "science")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor", "aaatbwnumboneersa")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "Peter Piper psomeicked a peck of piP eter Piper picked a peck of pickled peppersckled peppers", "Peter Piper of piP Piper of pickled peppers")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "abcppipeThears", "")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "defghijklmnopqrstuvwxyzbrowrn", "defghijklmnopqrstuvwxyzbrowrn")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "ahat", "")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "fffopipersx", "fffopipersx")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "asatdooctaaaaor", "")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "cat", "cat")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "thed", "")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "abc", "abc")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "si", "si")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "ssi", "ssi")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "piP", "piP")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "doctaaaaoraahin", "")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "has", "has")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "Piper", "Piper")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "psoed", "psoed")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "jmumps", "")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "caaaaaaaaaaaaaasixaaaaaaactor", "caaaaaaaaaaaaaasixaaaaaaactor")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "aaaathteaaaaaaaaa", "aaaathteaaaaaaaaa")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "aa aaa aaaaaaaa aaaaabrowrnaa", "aa aaa aaaaabrowrnaa")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "aa aaaa aaaaaa aaaapiPaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaaapiPaaaa")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "doctaaaaorrfoforor", "")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "s", "")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "fffox", "fffox")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "oaf", "oaf")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactoar", "")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "The quicdoctorown fox jumps over thed layzy dog", "The quicdoctorown fox jumps layzy dog")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "browrnjumps", "browrnjumps")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "eter", "")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "aaaAnaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "iss", "iss")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "aaaaaaa")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "bropickledn", "bropickledn")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "PP", "PP")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "oabcpipersttwoaf", "")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "prime", "prime")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "aa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "doctthrek of picklled peppersefooftorr", "of")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "docttThehrek", "")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "over", "")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "ipicked", "ipicked")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "brosiispickledn", "")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "ccat", "")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "quick", "quick")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "Peter Piper psomeicked a epeck of piP eter Piper picked a peck of pickleld peppersckled peppers", "Peter Piper epeck of piP Piper of peppers")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "fodoccto", "")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "abcy", "")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "pThe cat in the hat sat on the matrime", "cat in the hat sat on the matrime")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "aassibcnsatumbersaaaaa", "")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "uicdoctorown fox jumps over the lazy dog", "fox jumps the dog")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaapicklledaaa", "aa aaa")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "pickedquick", "pickedquick")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "aahina", "")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "abcppiapeTheaars", "")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "pickeddquick", "")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "aahinP eter Piper picked a peck of pickled peppersa", "Piper of pickled")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "wiit", "")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "doctthreefoolazynumbersftorr", "")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "ahhat", "ahhat")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "brosiispsickledn", "")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "sentence", "")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "P eter Piperkeepsrs", "")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "pidckedwit", "")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "doctoaaaaorfoforr", "doctoaaaaorfoforr")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "atwohhat", "")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "aahinP etpTheer Piper picked a peck of pickled peppersas", "Piper of pickled")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "haas", "")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "on", "on")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "aaa aaa aaaaaaaa aaaaabrowrnaaaaaaaaaaaaaasixaaaaaaactora", "aaa aaa")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "scxdLYL", "scxdLYL")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "aahinP", "")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "aaaaabrowrnaa", "aaaaabrowrnaa")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "The cat min tofhe aha t asat on thte mat", "The cat min tofhe aha on mat")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "witscience sofhas branchess oawf", "")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "wsFZYzs", "wsFZYzs")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "quuick", "")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "aaaapiPaaaa", "aaaapiPaaaa")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "abcyaabcaaaaaaz", "")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "The quicdoctorown fox jumps over the ldog", "The quicdoctorown fox jumps the")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "aaa aaa aaaaaaasixaaaaaaactora", "aaa aaa")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "aaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaapiPaaaa", "aaa")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "aaaaaaaaaaaaaaaaaaaactoar", "")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "forx", "")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "one two three four five six seven eight peppersnine", "one two three six seven eight peppersnine")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "defghiabcpipersjklmnopqrstuvwxyzbrowrn", "")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "eeter", "eeter")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "aathedaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "aaaaaaaaaaapipersaaaaaaaaactoar", "aaaaaaaaaaapipersaaaaaaaaactoar")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "doaa aaaa aaaaaa aaaaaaaa aaaaar", "")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "one two three four five siThe quicdoctorown fox jumps over thed lazy dogx seven eight peppersnine", "one two three siThe quicdoctorown fox jumps seven eight peppersnine")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "fffokeepsx", "")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaeWCp", "aaa")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "t", "")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "fffopiprersx", "")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "defghijklmnopqrstu", "")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "eiPeter Piper picked a peck of picklled peppersghpeck", "eiPeter Piper of peppersghpeck")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "quicdoctorown", "quicdoctorown")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "acaaaaaaaaaaaaaasixaaaaaaactora", "acaaaaaaaaaaaaaasixaaaaaaactora")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "abcppiapeaTheaars", "abcppiapeaTheaars")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter", "ewitscienaa aaappleaaaaaaaaaa")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "aaaaaaaaaaaaaaabrowrnaaaactor", "aaaaaaaaaaaaaaabrowrnaaaactor")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "Peter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppers", "Peter Piper apple day keeps the awayepd of peppers")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "bropickpleldn", "bropickpleldn")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "pickediwit", "")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "defghijkaaaalmnopqrstu", "")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaatwnumboneersaaaaasixaaaaaaactor", "aaatbwnumboneersa")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "quicka", "")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "aawfoura", "")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "qpThek", "")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "doctthrePeter Piper picked a peck of pickllfed peppersefooftorr", "doctthrePeter Piper of")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "aaaaaaaaaaaaaaaaaaaaaceeter", "")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "pctwoicaaaaaad", "")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "ffaaaaaaox", "")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "spiP", "")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "aaaapiThe cat in tofhe aha t asat on thte matPaaaa", "cat in tofhe aha on")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "dtoctaaaaorrfoforor", "dtoctaaaaorrfoforor")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "aaaaaaaaaaaaaaaaapicklledaaa", "")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "ipipcked", "")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "ly", "ly")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "The quick broELBDOeWCp", "The quick")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "Yzs", "Yzs")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "apple", "apple")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "aahihhna", "")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "aa aaaa aaaaaaaa aaaaaaa", "aa aaaaaaa")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "Tat on tmat", "Tat on")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "aa aaa aaaaaabrowrnsixa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa aaa aaaaaaaaaaaaa")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceeter", "ewitscienaa aaappleaaaaaaaaaa")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "aaa aaaa aaaaaa aaaaaaaa aaaaahatapiPaaaa", "aaa")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "quicdoctn", "")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "aahinP etpTheer Pipaer picked a peck of picklersas", "of")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "asatdooctor", "asatdooctor")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "fthteffokeepsx", "")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "twnumboeers", "twnumboeers")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "ipickeed", "")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "aaa aapeppersefooftorra aaaaaaasixaaaaaaactora", "aaa aapeppersefooftorra")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "ahhateight", "")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "brosiispicklledn", "")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "aa aaa aaaaaaaa aaaaa aa", "aa aaa aaaaa aa")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "ss", "ss")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "docotthrek of picklled peppersefooftorr", "of")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "aabcyaabcaaaaaaz", "")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "The quicdoct fox jumps over the lazy dsog", "The fox jumps the")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "ffaaaaahatapiPaaaaaaaaaaox", "")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "quicdoct", "")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "peck", "")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "docotthrek", "")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "aahinP eter Piper picked a peck of pickled peppersaeighpeck", "Piper of pickled")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "one two three four five six seforxven eight nine", "one two three six eight")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "bropickplpidckedwiteldn", "bropickplpidckedwiteldn")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "tbwnumboneoers", "")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "aahinP eter Piper piceppersa", "Piper")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "sss", "sss")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "etetpTheerest", "etetpTheerest")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "aaatbwnumboneersadoctor", "aaatbwnumboneersadoctor")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceePeterter", "ewitscienaa aaappleaaaaaaaaaa")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "quickaaahinP", "")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "aaa aaa aaaaaaaa aixaaaaaaactora", "aaa aaa")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "aworddsbc", "")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "eTtetpTheerest", "")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "wordswsFZYdoctaaaaorrfofororzsaa aaaa aaaaaaaa aaaaaaa", "aaaaaaa")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "matrime", "matrime")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "faa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaathteffokeepsx", "faa")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "abcppipeTheminars", "abcppipeTheminars")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "atwohsomehat", "")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "wordds", "")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "matsix", "")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "lzazy", "lzazy")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "caaaaaaaaaaaaaasixaor", "")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "quuuick", "quuuick")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "abcdefghaahinP eter Piper piceppersawxyz", "Piper")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "hhin", "")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "apbcppieminars", "")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "aa aaa a", "aa aaa")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "ipipckedapbcppieminars", "")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "aaa aaa aaaaaaa a aaaaaaa", "aaa aaa aaaaaaa aaaaaaa")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "broELBDOeWCp", "")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "ququicdoctorownn", "")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "faa", "faa")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "aaaaaaaaaaaaaaaaaaaaaeWCp", "")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "scxdLYtwnumboeers", "scxdLYtwnumboeers")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "fffopipersxeeter", "")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "aThe ciat in tofhe aha t asat on thte mattwohhat", "in tofhe aha on")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "pekck", "pekck")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "doctthrek of picklrled peppersefooftorr", "of")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "Anlazynumbers", "Anlazynumbers")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "aabcyaabcaaaaaazjumps", "")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "doctthrek of picklled peppersefooftorrccat", "of")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "aathis is a test for prime numbers in words within a sentencebcaaaa", "is for prime numbers in words")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaa aaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "aabcaaa", "aabcaaa")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "The ocat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "spiwiit", "spiwiit")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "peppersghpecrk", "")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "oone", "")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "witscience sofhas branchessc oawf", "")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "lazynumbrs", "")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "abcdefghaahinP eter Pir piceppersawxyz", "Pir")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "iPiper", "")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactorhers", "")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaacator", "aaatbwnumboneersa")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "aaatbwnumboneersa", "aaatbwnumboneersa")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "browbn", "")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "hin", "hin")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "abcdefghijklmnopqrstuvwxabcppipeThearsyz", "")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "dooctaaaaorbrowrnjumps", "")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "aaa aaa aaaaaaa aa aaaaaaa", "aaa aaa aaaaaaa aa aaaaaaa")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "aaaAnaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "dooctaaaor", "")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "sefofrxven", "")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "The onaabcnsatumbersaaaaaocat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "The cat in tofhe ahat saat onaabcnsatumbersaaaaa the mat", "The cat in tofhe the mat")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "doctoaapsoedaaorfoforr", "")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "Peter Piper pk of pipers", "Peter Piper pk of")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "quicdoctorownaaa aaa aaaaaaaa aaaaaaa", "aaa aaaaaaa")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "az", "az")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "ELquickaaahinPBDOeWCp", "")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "one two three four five sieven eight peppersnine", "one two three eight peppersnine")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "The quicdoct brosiispsickledn jumps over the lazy dsog", "The jumps the")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "pickeduquick", "")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "bfffopipersxeeterrown", "")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "science sofhas branches oaffodoctorx", "science")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "zudeU", "zudeU")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "ff", "ff")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "picklled", "")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "picdoctaaaaorked", "")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers", "")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "sstofhe", "sstofhe")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "bropipekckckpleldn", "")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaainaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "sciencedoctaaaeaor", "")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "Peter Piper pickAn apple a day keeps the doctor awayepd a peck of paicklled peppers", "Peter Piper apple day keeps the awayepd of peppers")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "fodoceiPeter Piper picked a peck of picklled peppersghpeckcto", "Piper of")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "aahidooctaaaaorbrowrnjumpsna", "")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "aa aaa", "aa aaa")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "Pk", "Pk")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "peppersghpeck", "peppersghpeck")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "cccat", "cccat")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "iPithe quick brown fox jumps over the lazy dogper", "quick brown fox jumps the")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "Paabcnsatumbersaaaaak", "")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "aaaaaascience sofhas branches otwoaf", "aaaaaascience")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "tthed", "tthed")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "aaaAnaaaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "docttaaa aaa aaaaaaa a aaaaaaahrek of picklled peppersefooftorrccat", "aaa aaaaaaa aaaaaaahrek of")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "lazyndooctaaaaorumbers", "")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "aaaaaaaaaaaaa", "aaaaaaaaaaaaa")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "aahidooctetpTheeraaaaorbrowrnjfodoceiPeter Piper picked a peck of picklled peppersghpeckctoumpsna", "Piper of")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "aaaaaaaa", "")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "seveen", "")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "tbwnumrs", "")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "pipP", "")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "ascience some has branches ofaaapiPaaaa", "has")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "docttaaa", "")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "doctthrePetooftorr", "")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "doctaaaaaor", "doctaaaaaor")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "jmjps", "jmjps")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "The cat in tofhe ahat saat onaabcnsatumberaaaaa the mat", "The cat in tofhe the mat")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "science some has branchesone two three four five six seven eight peppersnine of", "science has branchesone two three six seven eight peppersnine of")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "pepperseffoofrtorr", "")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "picaaaad", "")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "docotthrek of picklled peppersefThe quicdoctorown fox jumps over the ldogorr", "of quicdoctorown fox jumps the ldogorr")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "the quick brown forx jumps over the lazy dog", "the quick brown jumps the dog")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "peppersckled", "")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "dooctor", "dooctor")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "peppersas", "")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "aaaaaaaaaaaaaaaaaaaeaaceeter", "")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "peppersckleed", "peppersckleed")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "within", "")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "witscience sofhas branchess owawf", "owawf")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "oaaf", "")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "fffokeepshinx", "fffokeepshinx")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "ahthat", "")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "aaaaaaaaaaaaasixaaaaaaactor", "")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "abcdefghijklmnopqrsqtuvwxyz abc defghijklmnopqrstuvwxyz", "abc defghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "pekkck", "")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "awordsbcawf", "awordsbcawf")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "apickeduquickaaAnaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "PkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat", "PkPeter Piper apple day keeps the awayepd of peppersmattwohhat")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "pepperseffoofrtoorr", "pepperseffoofrtoorr")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "aaa aaaa aapaicklleda aaaaaaaa aaaaahatapiPaaaa", "aaa")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "quicdone two three four five six seforxven eight nineoctn", "two three six eight")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "doaa aaaa aaaaaaa aaaaaaaa aaaaabcaaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "aaaaaaa aaaaabcaaaaaaaaaaaa")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "twnusioeers", "twnusioeers")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaAnaaaaaaaator", "aaaaaaa aaaaa")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "The q brown fox jumps over the lazy dog", "The brown fox jumps the dog")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "Peter Piper pipcked a peck of pickled ppeppersghpecrkeppers", "Peter Piper pipcked of pickled")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "ayz", "ayz")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "aaa", "aaa")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "doumbersftorr", "doumbersftorr")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "defghijkaaaalmnabcdefghaahinP eter Piper piceppersawxyzpqrstu", "defghijkaaaalmnabcdefghaahinP Piper")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "fodtoctaaaaorrfofoaa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaarorx", "")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "tofhhe", "")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "abcppiaepeaTheaars", "")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "jmjpps", "")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "laozyndooctaaaaorumbers", "laozyndooctaaaaorumbers")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "aa aaa aaaaaaseforxven aa aaaaaaa", "aa aaa aa aaaaaaa")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "ELOeWCp", "ELOeWCp")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "the quick breown forx jumps over the lazy dog", "the quick jumps the dog")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "aa aaa aaaaaaaa aaaaabrdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaawrnaa", "aa aaa aaaaabrdoaa")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "science seome has branches of", "science seome has of")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaa aaa")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "pickeduquickaaAnaaaaaaaaaator", "pickeduquickaaAnaaaaaaaaaator")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "science sofhas bran ches otwoaf", "science")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "twnipipckedumboneers", "")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "piiP", "")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "aasciencedoctaaaeaoraaaaaaaaaaa", "aasciencedoctaaaeaoraaaaaaaaaaa")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "jmjpp", "jmjpp")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "one two three four five six seven eight nineasatdooctaaaaor", "one two three six seven eight nineasatdooctaaaaor")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "brownn", "")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "quicdoneaaaAnaaaaaaaaaaaawrnaa", "")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "aaaaaaaaaaaaaaaaaaaaaaceeter", "")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "PaaaAnaaaaaaaatoriper", "")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "YYzs", "")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "Pk of pickledaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa peppaers", "Pk of aaa")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "defghiabcpipersjklmnopqrstuwn", "defghiabcpipersjklmnopqrstuwn")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "ipipckpeppersghpeckctoumpsnaminars", "")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "docrek", "")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "ahaewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter", "aaappleaaaaaaaaaa")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "brownnn", "brownnn")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "aawfooura", "")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "otwoaf", "")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "oceiPeter", "")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "doctoaaaaorfdoctthrePetooftorroforr", "")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "woaaaaaaaaaaaaaaaaaaaardds", "")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "Pet", "Pet")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "quicdoctorownaaa aaa aaaaaaaaa aaaaaaa", "aaa aaaaaaa")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "caaaaaaaaaaaaaaaaaaaaaaceeteraaaaaaaaaaaaaasixaaaaaaaactor", "")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "matrimecat", "")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "ssentennce", "")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "mkZrwvKDr", "")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "ayabcy", "")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "Peter Piper psomeicked a ppicklrledeck of pickled peppers", "Peter Piper ppicklrledeck of pickled peppers")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "twnumboaaaaabrdoaaneers", "twnumboaaaaabrdoaaneers")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "one two threne four five sieven eight peppersnine", "one two eight peppersnine")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "Yzzfodoccotos", "Yzzfodoccotos")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabrowrnaa", "aaa aaa")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "aahinP etpTheer Pipaer pickedeighpecka peck of picklersas", "of")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "q", "")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "The ceat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "The quicdoct fox jumps over the", "The fox jumps the")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaapeppersckleedaaaaaaaaaaaaaactor", "aaaaaaa")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "aaaapiatwohsomehatThe cadoctaaaaaort in tofhe aha t asat on thte matPaaaa", "in tofhe aha on")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "pieckleld", "")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "defghijklmnopqrstruvwxyz", "")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "aa aaa aaaaaaseforxven aav aaaaaaa", "aa aaa aav aaaaaaa")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "jjmummmps", "")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "fodoctorox", "")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "pThe cat in the hat saYzst on the matrime", "cat in the hat on the matrime")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "clwZFZYz", "")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "ZGmkXBsVH", "")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "defghijkaaaalmnabcdefghaahinP", "defghijkaaaalmnabcdefghaahinP")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "The cat in tofhe ahat sat at", "The cat in tofhe sat at")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaeWCp", "aaa")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "ofaaapiPaaaa", "")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "onn", "onn")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "e", "")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "doctaaaaorlly", "doctaaaaorlly")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "aabc", "")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "aaaaabrdoaa", "aaaaabrdoaa")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "quicdoc aaaaaaaaa aaaaaaa", "quicdoc aaaaaaa")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaainaaaaaaaaaaaaaaa", "aa")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "ipipckpepperckctoumpsnaminars", "ipipckpepperckctoumpsnaminars")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "fodabcppiaepeaTheaarsoccto", "")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "pepck", "pepck")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "twnusioeeighters", "")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "aav", "aav")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "aaaaaaaaaaaaaaaaaaaatorhers", "")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "piecklpeld", "")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "The quiaaa aaa aaaaaaa a aaaaaaacdoctorown fox jumps over the lazy dog", "The aaa aaaaaaa aaaaaaacdoctorown fox jumps the dog")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "breown", "")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "doaa aaaa aaaaaa aaaahhateightaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "aa aaa aThe cat in tofhe ahat sat ataaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa", "aa aaa cat in tofhe sat")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "olazynumbersn", "olazynumbersn")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "doctthr picked a peck of picklled peppersefooftorr", "doctthr of")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "docttaaa aaa aaaaaaa a aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of picklled peppersefooftorrccat", "aaa aaaaaaa aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers", "aaaaaaaaaaaaa")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "this is a test for prime numbers in words wit hhin a sentence", "is for prime numbers in words wit")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "pk", "pk")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "dogper", "")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "quicdoctorownaaa aaa aaaffoxaaaaaa aaaaaaa", "aaa aaaffoxaaaaaa aaaaaaa")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "ofaaaaaaaaaaaaaaaaaaaaaaaaaapiPaaaapiPaaaa", "")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "aaatbwnuoneersa", "")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "aaAnaaaaa", "")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "The q brown fox jumps over trhe lazy dog", "The brown fox jumps dog")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "qpThekk", "qpThekk")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "fodaapaicklledarox", "")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "lyazy", "lyazy")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "pThe cat in the hat sat on the maetrime", "cat in the hat sat on the")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "prbreownime", "prbreownime")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaaaator", "aaaaaaa aaaaa")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "mecat", "mecat")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "science some has branchesone two three four five six seven eightn peppersnine of", "science has branchesone two three six seven peppersnine of")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "Peter Piper picked aa aaa aaaaaaaa aaaaa aaa peck of pickled peppers", "Peter Piper aa aaa aaaaa aaa of pickled peppers")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "defghijkxlmnopqaaaarstruvwxyz", "defghijkxlmnopqaaaarstruvwxyz")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "piawordsbciwit", "")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "doctaaaaoorrfoforor", "doctaaaaoorrfoforor")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "pseppersghpecrkree", "")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "sieven", "")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "aaaAnaaaaaaaaahinaaaaaaaaactor", "")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "aasciencedocteaaaeaoraaaaaaaaaaa", "")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "twnumaaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aars", "")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "tpipP", "tpipP")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "dooctaaaaorbrowrcnjumps", "dooctaaaaorbrowrcnjumps")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "dooctaaaaorbrwornjuwmps", "dooctaaaaorbrwornjuwmps")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "aaaaaascience", "aaaaaascience")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "aa aaaPkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat", "aa Piper apple day keeps the awayepd of peppersmattwohhat")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "witscience sofhas braninchess owawf", "braninchess owawf")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "dehrek", "")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "doctthrePetowitscience sofhas braoftorr", "")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "x y z", "")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "numbers", "numbers")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "quicninek", "")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "the quick brown fox jumps over the lazy twodog", "the quick brown fox jumps the")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "this is a test for prime numbers foxin words within a sentence", "is for prime numbers foxin words")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "quicniinek", "")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "two", "two")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "aone two three fou r five six seven eight nine", "two three fou six seven eight")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "scPeterience some has branches of", "has of")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "this is a test for prime numbers in wodaynce", "is for prime numbers in")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "twPetero", "")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "numbeonrs", "")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "wWFWJpaA", "")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "science some has brsentencehes of", "science has brsentencehes of")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "pceck", "pceck")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "tesnumbeonrs", "")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "some", "")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "aonePiper two three fou r five six seven eight nine", "two three fou six seven eight")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "twPro", "twPro")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "aonepple", "")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "aaaaaaaaaaaa", "")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "The quick brown fox jumps over the lazy dogscPeterience some has branches of", "The quick brown fox jumps the has of")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "twProo", "")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "wWFWJaa", "wWFWJaa")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "f", "")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "quik", "")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "the quick bazy dog", "the quick dog")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "nusmbers", "")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "o", "")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "fThe cat in the hat sat on the mat", "cat in the hat sat on the mat")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "quaoneppleek", "")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "priime", "")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "quicniscience some has inbrsentencehes ofinek", "quicniscience has")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "aaaaaaaaaaaakeepsaaaaaaaapaAf", "aaaaaaaaaaaakeepsaaaaaaaapaAf")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "this", "")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaapaA", "wWFWJaa aaaaaaa aaaaaaapsaaaaaonePiperaaaapaA")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "peppers", "peppers")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "tesAnnumbeonrs", "")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "apbcopqrstuvwxyz", "")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "words", "words")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "science some has brsentenncehes of", "science has of")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "in", "in")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "aaaaaaaaaaaakeepsatwPeteroapaA", "")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "branches", "")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "wordcats", "")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "The q uick brown fox jumps brsentencehesterience some has branches of", "The brown fox jumps has of")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "aaaaaaaaaaaaaa", "")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "afThe cat in the hat sat on the mataa", "afThe cat in the hat sat on the mataa")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "bazy", "")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "r", "")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "n", "")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "ThAn apple a day keeps the doctor awaye cat in the hat sat on the mat", "apple day keeps the awaye cat in the hat sat on the mat")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "Peter", "Peter")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "wordcthe quick brown fox jumps over the lazy twodogats", "quick brown fox jumps the")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "Ther quick brown fox jumps over the lazy dog", "quick brown fox jumps the dog")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "science threesome has brsentencehes of", "science has brsentencehes of")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "this is for prime numbers in wodaynce", "is for prime numbers in")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "science threesome has bcrsentencehes of", "science has of")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "this is a tesninet for prime numbers in words within a sentence", "is for prime numbers in words")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "aa aaaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaaaa")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "science threeshas brsentencehes of", "science brsentencehes of")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "afThe Ther quick brown fox jumps over the lazy dogt on the mataa", "afThe quick brown fox jumps the on the mataa")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "thhree", "")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "this is for prime numbers ian wodaynce", "is for prime numbers ian")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "quicnibazynek", "quicnibazynek")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "mataa", "mataa")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "twPettero", "")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "aonepplee", "")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "eZnNBxOH", "")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "quicniscie some has inbrsentencehes ofinek", "has")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "quicniscwodaynceience some has inbrsentencehes ofinek", "has")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "ofinek", "")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "overpceck", "")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "nusmbscience some has brsentencehes ofers", "has brsentencehes ofers")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "ofers", "ofers")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "this is a test for prime numbers in woodaynce", "is for prime numbers in")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "wtwo", "")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "nusmbscience", "")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "aaaatwodogaa", "")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "science threesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of", "science threesquicniscience has has of")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "aone", "")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "FwWFWJpaA", "")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentence", "thisscience has of is numbers in words")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "this is a atest for prime numbers in woodaynce", "is atest for prime numbers in")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "Ther quick brown fox jumps over the lazy do g", "quick brown fox jumps the do")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "scPeterience some hacs branches of", "of")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "priisiimofineke", "")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "rtwPetero", "")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "Peter Pkled peppers", "Peter Pkled peppers")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "quipriisiimofinekek", "quipriisiimofinekek")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "ni", "ni")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "defghijklmnopqrstuvwxyz", "defghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "the quk brown fox jumps over the lazy dog", "the quk brown fox jumps the dog")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "peppeers", "")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentenceaoe", "thisscience has of is numbers in words sentenceaoe")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "priisiimofinTheke", "priisiimofinTheke")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "twodogats", "")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "threeshas", "")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "eZnNBxOHAn", "")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "threesome", "")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "keeps", "keeps")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "quicniscwodaynceience", "")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "this is for prime numbers ian wodaynce o", "is for prime numbers ian")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "niaonepplee", "niaonepplee")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "The", "The")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "ofinekome", "")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "Peeter", "")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "oveAn apple a day keeps the doctor awayr", "oveAn apple day keeps the awayr")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "ninee", "ninee")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaawtwopaA", "wWFWJaa aaaaaaa")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "lpZlaIbZZ", "")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "pickled", "pickled")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "uick", "")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "eZnNBxOHH", "")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "wordscience some has brseentenncehes ofs", "wordscience has ofs")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce", "is for prime numbers in")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "this is a test for prime numbers in twodogatswords within a sentence", "is for prime numbers in")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "this is a test for prime numbers in inwordsentence", "is for prime numbers in")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "ThAn apple a day kweeps the doctor awaye cat in the hat sat on the mat", "apple day the awaye cat in the hat sat on the mat")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "quicnibaczynek", "")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "ofoveAn apple a day keeps the doctor awayrek", "ofoveAn apple day keeps the awayrek")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "ateest", "")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "tuickesome", "")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "An", "An")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "An apple abcdefghijklmnopqrstuvwxyza day keeps thdoctor away", "An apple day keeps")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "uithis is for prime numbersofers ian wodayncek", "is for prime ian")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "eZnNaonepple", "")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "apbcpoxyz", "")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "rtwPro", "")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "sentenceaoe", "sentenceaoe")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "wodayncek", "")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "peppeatesters", "peppeatesters")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "aaaaaaaaaaaakeepsaaaaaaaaapaAf", "")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "ThAn", "")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "kekeps", "")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "word", "")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "aaaaaaaaaaaakeepsaaaaaaaapaA", "")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "science", "science")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA", "wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "kweeps", "")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "bcrsentencehes", "")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "nTThAn", "")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "niaonepplquicniscwoodaynceienceee", "")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "bcrsentebrseentenncehesnceheafThes", "")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "thhreescience some has branches of", "thhreescience has of")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "ThAn apple a day kweeps the doctor awaye cat in the ehat sat on the mat", "apple day the awaye cat in the sat on the mat")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "scPeterienscience some has branches ofce", "scPeterienscience has")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "owodayabcdefghijklmnopqrstuvwxyz", "")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "quicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinek", "hasthis is for prirs in")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "threesha", "")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "ovrlazy", "ovrlazy")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "quicniscience some has inbrsentencehesek", "quicniscience has inbrsentencehesek")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "branchers", "")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "ovekweeps awayr", "awayr")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "wordrs", "")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "tesnumbeonrrs", "tesnumbeonrrs")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "tukickesome", "tukickesome")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "The quick brown fox jumps over the lazyo dog", "The quick brown fox jumps the lazyo dog")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "inwordsentence", "")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "numbersofers", "")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "nusmbscience some has brsentwProtencehess ofers", "has brsentwProtencehess ofers")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "doctorover", "")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "sat", "sat")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "aaaaapeppeatestersaaaaaaaakeepsatwPeteroapaquipriisiimofinekekA", "")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "quicniscienthe quick brown fox jumps over the lazy dogce some has inbrsentencehesek", "quick brown fox jumps the dogce has inbrsentencehesek")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "the quicik bazy dog", "the dog")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "quicniscienthe quick brown fox jutmps over the lazy doegce some has inbrsentencehesek", "quick brown fox the has inbrsentencehesek")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "abcdefghijklmnopqrstuvwxyza", "")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "ofce", "")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "bnusmbers", "")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "zYwjhBCYS", "")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "dog", "dog")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "oveorpceck", "")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "woodaynce", "")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "bazyover", "")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "pkweeps", "pkweeps")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abdefghijklmnopqrstuvwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "quicniscience", "quicniscience")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "oveAn apple a day keeplpZlaIbZZs the doctor awayr", "oveAn apple day the awayr")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "aaaaaaaaaaaakeepsatwPaeteroapaA", "aaaaaaaaaaaakeepsatwPaeteroapaA")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "ttukickesomeowodog", "")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "Ther quick brown fox jumps over the lazydog", "quick brown fox jumps the lazydog")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "qnuicniscience", "")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "the quick bazdy dog", "the quick bazdy dog")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "aonePiper", "")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "thia tesnappleime numbers in words within a sentenceaoe", "numbers in words sentenceaoe")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "niaonepplquicniscwoodaynceiencawayreee", "")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "oveAn", "oveAn")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "eZnNaonepplThe quick brown fox jumps over the lazy dogscPeterience some has branches ofe", "quick brown fox jumps the has ofe")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "scPeterience", "")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "ofoveAn apple a day keepsrek", "ofoveAn apple day")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "numbeonwithins", "")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "ofcfe", "ofcfe")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "wodayabcdefghijpklmnopqrstuvwxfivec", "")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "this is a atoverest for priquikme numbers in woodaynce", "is for numbers in")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "Th", "Th")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "owodayabcdefghijklmnopqrstuyz", "owodayabcdefghijklmnopqrstuyz")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "threThe quick brown fobranchesx jumps over the lazy doge", "threThe quick brown fobranchesx jumps the")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "doge", "")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "tesAnnumbe", "")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "twPaaaaaaaaaaaakeepsaaaaaaaaapaAfero", "")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "TTh", "TTh")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "awayr", "awayr")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "away", "")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "twodogatswords", "")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "i", "")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "oe", "oe")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "one two ht nine", "one two ht")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "wWFWJaa aaaa aaaaaaaa aA", "wWFWJaa aA")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "quicniscienthe quick brown fox jutmps over the lazy doegcem some has inbrsentencehesek", "quick brown fox the doegcem has inbrsentencehesek")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "twPrroo", "twPrroo")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "this is for primeu numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce", "is for numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "nusmbeaonePiperrs", "nusmbeaonePiperrs")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "aonple", "")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "twPPtettero", "twPPtettero")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "Pkled", "Pkled")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "quicnik", "quicnik")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "thpriquikmee quick brown fox jumps over the lazy twodog", "quick brown fox jumps the")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "wWFpeppeatestersWJpaA", "")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "quicnibathis is a tesninet for prime numbers in words within a sentencezynwordscienceek", "is for prime numbers in words")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "abcdefghijklmnopqrstuvwxyz abc defghquicniinekijklmnopqrstuvyz", "abc defghquicniinekijklmnopqrstuvyz")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "twPPtetteroaaa", "")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "ofe", "ofe")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvzwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "day", "day")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "wodayatbcdefghijpklmnopqrstuvwxfivec", "")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "pr", "pr")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "brseentenncehesPiper", "")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "lpZltwProaIlbbZZZ", "lpZltwProaIlbbZZZ")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "inwoovekwnusmbscienceeepbrsentencehesteriencerrdseintence", "")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "foxin", "foxin")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "numbbeonrs", "")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "pecck", "pecck")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "thdoctor", "")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "thinuquaoneppleekin wooinbrsentencehesekdaynce", "thinuquaoneppleekin")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "awaye", "awaye")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "this is for prime rnumbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce", "is for prime in")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "The cat in the hat squicniscience some has inbrsentencehes ofinekat on the mat", "The cat in the hat has on the mat")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "nin", "nin")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "oveAn appTher quick brown fox jumps over the lazy dogle a day keeplpZlaIbZZs the tor awayr", "oveAn appTher quick brown fox jumps the dogle day the tor awayr")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "uithis is for prime numbersofers ian wodayncekthdoctor", "is for prime ian wodayncekthdoctor")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "keeThekps", "")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "overThAn apple a dator awaye cat in the ehat sat on the mat", "apple dator awaye cat in the sat on the mat")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "thhtree", "thhtree")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "numbeonbcrsentencehess", "")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "Ther quick brown fox jumps opriimever the lazy do g", "quick brown fox jumps the do")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "eZnNadefghquicniinekijklmnopqrstuvyzple", "")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "tpeppeersuickesome", "")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "tukicokesome", "")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "ovrlazuicky", "ovrlazuicky")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "Peter Piper pickernumbersd a peck of pickled peppers", "Peter Piper of pickled peppers")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf", "aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "twto", "")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "wodaynek", "")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "fobranchesx", "fobranchesx")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "numbeonfoxbcrsentencehess", "")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "wodayne", "wodayne")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "quipriistestiimofinekek", "quipriistestiimofinekek")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "oveeorpceck", "oveeorpceck")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "owhatordsce", "owhatordsce")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "Ther quieightx jumps over the lazydog", "jumps the lazydog")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "oifinek", "oifinek")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "this is aa atest for prime numbers in woodaynce", "is aa atest for prime numbers in")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "quicinbrsentencehesekniinek", "")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "quicniscienthe", "")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "eiginbrsentencehesht", "")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "tneesnumbeonrrs", "")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "ovrlazcuicky", "")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "ovrpceck", "")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "quiicniscwodaynceience", "")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "sciequipriisiimofinekeknce", "")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "brseentenncehesPipwWFWJaa aaaa aaaaaaaa aAer", "")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "ffaaaaaaa", "")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "peecc", "peecc")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA", "wWFWJaa aaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "ofinekat", "")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "quicniscienthee has inbrsentencehesek", "has inbrsentencehesek")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "twwo", "")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "primme", "")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "thia tes nappleime numbers in words within a sentenceaoe", "tes numbers in words sentenceaoe")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "An apple abcdefghijklmnopqrstuvwmxyza day keeps thdoctor away", "An apple day keeps")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "nusmnbscience", "nusmnbscience")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "Peter Pkled nusmbsciencepeppers", "Peter Pkled nusmbsciencepeppers")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "numbeonfoxbcrsseentencehess", "")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "owodayabcdefghijklthe quick bazdy dogz", "quick bazdy")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "ofnineece", "")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "thi test for prime numbers in twodogatswords within a sentence", "thi for prime numbers in")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "awthpriquikqmeeayrek", "")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "thpriquikmee quick brown fox jumhe lazy twodog", "quick brown fox jumhe")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "aoneoverpplee", "aoneoverpplee")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "aaaaapeppeatestersaaaaaaaaPeteroapaquipriisiimofinekekA", "")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "The qence some has branches of", "The qence has of")
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "wtowo", "wtowo")
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "thhreescience", "thhreescience")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "Ther quick brown fox jumps mover the lazydog", "quick brown fox jumps mover the lazydog")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "qquik", "qquik")
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "brseentenncwWFWJaaehesPipwWFWJaa", "")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "wodayncekthdoctor", "wodayncekthdoctor")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "owodayabcdefghiijklmnopqrstuyz", "")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "aaaa", "")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "nummrbbeonrs", "")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "pcpeck", "")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "foxina", "")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "wordthinuquaoneppleekincats", "")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "thpriquikmee", "")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "this is a test for prime numbers in twodogatswocrds within athis senthreesquicnisciencetence", "is for prime numbers in athis")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "owodayabcdefghijklthe", "")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "qone two three four five six seven eight nineuicnibaczynek", "two three six seven eight nineuicnibaczynek")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "odogAn apple a day keeps the doctor away", "apple day keeps the")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "science threeshas brsentencniaonepplquicniscwoodaynceiencawayreeeehes of", "science of")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "quiicniscwoidaynceience", "quiicniscwoidaynceience")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "priimme", "priimme")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "neZnNBxOHH", "")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "wordwodayabcdefghijpklmnopqrstuvwxfivec", "")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "fVLkz", "fVLkz")
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "qf", "qf")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "quicnisciencethree some has inbrsentencehes ofinek", "has")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "Thhe", "")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "abcdefghijklmnopqrstuvbrseenteenncwWFWJaaehesPipwWFWJaawxyza", "")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "aaaaquicnissixcience", "")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "ofinekpr", "")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "aoonpple", "")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "science some has branhacses of", "science has of")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "science thrseesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of", "science has has of")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "ThAn apple a day keeps the doctor awaye cat inh the hat sat on the mat", "apple day keeps the awaye cat inh the hat sat on the mat")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "thhreescience sbrsentennceheses of", "thhreescience sbrsentennceheses of")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "bcrsethe quick bazy dogntebrseentenncehesnceheafThees", "quick")
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "wordors", "wordors")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaatpeppeersuickesomeaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "ThAn apple a day kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat", "apple day the awaye cat hasin the hat sat on the")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "ovrlazuy", "")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "kekepsrek", "")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "ht", "ht")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "woodayndce", "")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "ovrlazuthia tesnappleime numbers in words within a sentenceaoofcfeeicky", "ovrlazuthia numbers in words")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "ovrlazuthia", "ovrlazuthia")
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "qq", "qq")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "thpriquikmeeg", "thpriquikmeeg")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "oveeAn", "")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "wsords", "")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "science threesome has brsscience some has branhacses ofentencehes of", "science has has of")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "athis", "athis")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "wsds", "")
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "this is a atest for prisme numbers in woodaynce", "is atest for numbers in")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "wWFW", "")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "quicniscie some haswodaynek inbrsentencehes ofinbrseentenncehesPipwWFWJaaek", "haswodaynek ofinbrseentenncehesPipwWFWJaaek")
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "Peetquiker", "")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "quicniscienthe qui dogce some has inbrsentencehesek", "qui dogce has inbrsentencehesek")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "keepsrek", "")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "ThAn apple a dayovrlazy kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat", "apple the awaye cat hasin the hat sat on the")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "ovrlazuthian", "")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "Pquicniscienthe quick brown fox jumps over the lazy dogce squicninekas inbrsentencehesekeeter", "quick brown fox jumps the dogce")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "ofineat", "ofineat")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "An apple a lazyoday keeps the doctor away", "An apple keeps the")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "oveAn apple a day keeps the dooctor awayr", "oveAn apple day keeps the dooctor awayr")
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "gthhtree", "")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "aonePiper two three fou r five six seven eight ngine", "two three fou six seven eight ngine")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "wcordcats", "")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "nusmbscience some has bProtencehess ofers", "has bProtencehess ofers")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "owodayabcdefghiijklmnoptwodogatswordsqrstuyz", "")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "daywodayabcdefghijklmnopqrstuvwxyz", "")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "nusmnbscienquicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinekce", "hasthis is for prirs in")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "tesAnnumbonrs", "tesAnnumbonrs")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "ineZnNaoneppleo", "")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "thia tes nappleime numbers in words within a sentedogenceaoe", "tes numbers in words")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "threeshowodayabcdefghijklmnopqrstuyza", "threeshowodayabcdefghijklmnopqrstuyza")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "afThe Ther quick brown fox jumps over the lazy doe mataa", "afThe quick brown fox jumps the doe mataa")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "jumhewPro", "")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "aone tnwo three fou r five six seven eight nine", "three fou six seven eight")
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "priisiiomofinTheke", "")
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "fobrancheovrlazuthiansx", "fobrancheovrlazuthiansx")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "wodayatbcdepfghijpklmnopqrstuvwxfivec", "wodayatbcdepfghijpklmnopqrstuvwxfivec")
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "cdTOCiFqP", "")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "uithis ittukickesomeowodogs for prime numbersofers ian wodayncek", "for prime ian")
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "pe", "pe")
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "bcrsentenncehes", "")
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "eofcfe", "")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "aa aaaaa aaaaaa aaaaaaaa bcrsentebrseentenncehesnceheafThesaaaaaaaa", "aa aaaaa")
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "thinuquaoneppleekin", "thinuquaoneppleekin")
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "qnumbbeonrs", "qnumbbeonrs")
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "doegcem", "doegcem")
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "aopneppnle", "")
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "aaaaaaaaaaaakeepsaaaaaaaaptwPaaaaaaaaaaaakeepsaaaaaaaaapaAferoaA", "")
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "one two three quicniscie some has inbrsentencehes ofinekfour five six seven eight nine", "one two three has six seven eight")
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "mat", "mat")
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "thhreescience sbrsentenncethreeheses of", "thhreescience of")
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "aaaaapeppeatestersaaaaaaaaPeteroapaqauipriisiimofinekekA", "")
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, "aoonlpple", "")
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
}
