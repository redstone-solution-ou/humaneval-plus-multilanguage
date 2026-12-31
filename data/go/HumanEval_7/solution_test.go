package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, strs []string, substring string, expected []string) {
	t.Helper()
	result := FilterBySubstring(strs, substring)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{}, "john", []string{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"}, "xxx", []string{"xxx", "xxxAAA", "xxx"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx"}, "xx", []string{"xxx", "aaaxxy", "xxxAAA", "xxx"})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"grunt", "trumpet", "prune", "gruesome"}, "run", []string{"grunt", "prune"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"banana", "apple", "kiwi", "peach"}, "a", []string{"banana", "apple", "peach"})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"hello", "world", "python", "numpy", "pandas"}, "py", []string{"python", "numpy"})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{}, "", []string{})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"abc", "bcd", "cbd", "dbc", "cda"}, "bc", []string{"abc", "bcd", "dbc"})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"a", "ab", "abc", "abcd", "abcde", "bcde", "cde"}, "cd", []string{"abcd", "abcde", "bcde", "cde"})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"123", "456", "789", "101112"}, "12", []string{"123", "101112"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"cat", "dog", "elephant", "rhinoceros", "seagull"}, "e", []string{"elephant", "rhinoceros", "seagull"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"moon", "stars", "sun", "planets"}, "s", []string{"stars", "sun", "planets"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"earth", "mars", "jupiter", "saturn", "uranus"}, "s", []string{"mars", "saturn", "uranus"})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"hello", "world", "python", "numpy", "pandas", "numpy"}, "py", []string{"python", "numpy", "numpy"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"hello", "world", "python", "numpy", "pandas"}, "antidisestablishmentarianismpy", []string{})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, "ili12", []string{})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"supercalifragilisticexpialidocious", "sun", "floccinaucinihilipilificatioearthn"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilificatioearthn"})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"123", "456", "789", "101112"}, "122", []string{})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification"})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda"}, "bc", []string{"abc", "bcd", "dbc"})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"earth", "mars", "jupiter", "saturn", "uranus"}, "numpuranusys", []string{})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"hello", "world", "python", "numpy", "pandas"}, "antidisestablishmentariasaturnnismpy", []string{})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"}, "ili", []string{"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, "floccinaucinihilipilificatioearthn", []string{})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"hello", "world", "python", "numpy", "s"}, "antidisestablishmentariasaturnnismpy", []string{})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"hello", "world", "python", "numpy"}, "antidisestablishmentarianismpy", []string{})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, "ili", []string{"floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"hello", "world", "python", "numpy", "pandas", "numpy"}, "antidisestablishmentarianismpy", []string{})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd"}, "bbc", []string{})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd", "cfloaccinaucinihilipilificatilinionda"}, "bbc", []string{})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"123", "456", "789", "101112", "456"}, "12", []string{"123", "101112"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "an", []string{"San Francisco"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "ox", []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs"})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"}, "fish", []string{"One fish two fish", "Red fish blue fish"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"}, "he", []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "equal.", []string{"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"abcdefg"}, "", []string{"abcdefg"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"abc(d)e", "ba%cd", "cde", "array", "12345"}, "(d)", []string{"abc(d)e"})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"wsrefgtrh", "zxyvtru", "asxwaqzx", "kjbncxz"}, "tr", []string{"wsrefgtrh", "zxyvtru"})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, " ", []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "}, " ", []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "an", []string{"San Francisco"})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "York", []string{"New York City"})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstitutionx", []string{})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "created", []string{})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "creeated", []string{})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"abcdefg"}, "universally", []string{})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "creataed", []string{})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, "equal.", []string{"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "ordain", []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"abcdefg", "abcdefg"}, "universally", []string{})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nan", []string{})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nan", []string{})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"Washington", "The cat in the hat", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nation,", []string{})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"abcdeits"}, "universally", []string{})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "equ", []string{"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"abcdefg", "abcdefg"}, "upromoteniversally", []string{})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"}, "ffis", []string{})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"abcdefg", "abcdefg", "abcdefg"}, "universally", []string{})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstituti", []string{})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"Washington", "New York Ciity", "The cat in the hat", "New York City", "Boston", "Los Angeles", "Miami", "Washington"}, "nation,", []string{})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "created", []string{})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "want", []string{})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "ox", []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"The q uick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstitutionx", []string{})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstitutionx", []string{})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{}, "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", []string{})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "forth", "Jackdaws love my big sphinx of quartz"}, "ox", []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"Washington", "New York City", "Los Angeles", "San Francisco", "zebras", "Washington"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, "eaqual.", []string{})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{}, "universally", []string{})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"}, "want", []string{})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "New York Citywant", []string{})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{}, "Star", []string{})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "universally"}, "he", []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"Washington", "cRedemptionread", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nation,", []string{})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"}, "universally", []string{})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "New York Citywan", []string{})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"Washington", "New York City", "nWashington", "Los Angeles", "San Francisco", "zebras", "Washington"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"abcdeits"}, "fortune,", []string{})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"B\"Weoston", "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "York", []string{"New York City"})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"}, "box", []string{})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"peoplbige", "abcdefg", "abcdefg"}, "universally", []string{})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "for", []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Jackdaws love my big sphinx of quartz"}, "createdd", []string{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "Citywan", []string{})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, "nation", []string{})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"Washington", "DC", "New York City", "ton", "Boston", "Los Angeles", "San Francisco", "Miami"}, "York", []string{"New York City"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "tthese", []string{})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstitStar Warsutionx", []string{})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nab(((The Dark Knightdthese)cc(d)e", []string{})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"Washington", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, "nabc(d)e", []string{})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"an", "abcdeits"}, "universally", []string{})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, " l.", []string{})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "City", []string{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"th"}, "(((The Dark Knightdtmeaninghese)", []string{})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"abcdefg", "abcdefg", "abcdefg"}, "univerhavely", []string{})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, "Star Wars", []string{})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"daft", "UEZ", "(((The Dark Knightdthese)", "of", "New York Ciitypcerfefct"}, "RRed fish blue fish", []string{})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "The quick b over the lazy dog", []string{})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"}, "oxx", []string{})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "To be or not to be, that is the question."}, "ordain", []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"}, "daft", []string{})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Redemption"}, "created", []string{})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, "nann", []string{})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Pack my box with five dozen liquor jugs"}, "createt", []string{})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, "nabc)e", []string{})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"The Shawshank Redemption", "The Godfather", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"}, "he", []string{"The Shawshank Redemption", "The Godfather", "The Lord of the Rings"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "quiickox", []string{})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, "propmtr", []string{})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "oConstittutionx", []string{})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"Thee quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"}, "oxxNew York Citywan", []string{})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{}, "abc", []string{})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{}, "substring", []string{})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"", "", ""}, "substring", []string{})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"substring", "substring", "substring"}, "substring", []string{"substring", "substring", "substring"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"string", "bingo", "frost", "parka"}, "substring", []string{})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"", "", ""}, "", []string{"", "", ""})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"", "a", "", "b"}, "", []string{"", "a", "", "b"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{""}, "", []string{""})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"abc", "bcd", "cde", "def"}, "a", []string{"abc"})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"}, "he", []string{"The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"abcdefg"}, "form", []string{})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{}, "Green", []string{})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, "tranquility,ox", []string{})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"abcdefg"}, "fom", []string{})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "liberty", []string{})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, "h", []string{"The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"abcdefg", "abcdefg"}, "m", []string{})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"fom", "abcdefg"}, "fom", []string{"fom"})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "eqal.", []string{})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"abcdbefg"}, "form", []string{})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"abbcdefg", "fom", "abcdefg"}, "fom", []string{"fom"})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"}, "he", []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight"})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "libertequal.y", []string{})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, "Angeles", []string{})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, "an", []string{"San Francisco"})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"}, "h", []string{"The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"Washington", "DC", "New York City", "Boston", "San Francisco", "Miami"}, "libertequal.y", []string{})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"abcdefg"}, "fofm", []string{})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, "aan", []string{})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"}, "hhe", []string{})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"abbcdefg", "fom", "abcdefg", "abbcdefg"}, "fom", []string{"fom"})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"abcdefg", "abcdefg"}, "To be or not to be, that is the question.", []string{})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"}, "h", []string{"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"osafortune,cknowlledged,p", "abcdefg", "abcdefg"}, "fom", []string{})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, "he", []string{"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"abc(d)e", "ba%cd", "cde", "array", "12345"}, "dozen", []string{})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"The Godfather", "The Dark Knight", "DCt", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, "h", []string{"The Godfather", "The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"osafortune,cknowlledged,p", "abcdefg"}, "fom", []string{})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"wsrefgtrh", "zxyvtru", "asxwaqzx", "zxyvtConstitutionru", "kjbncxz"}, "tr", []string{"wsrefgtrh", "zxyvtru"})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"kQEHdzw", "for", "asxwaqzx", "  The Lord of the Rings   ", "Mi", "its", "kZWuN"}, "Green", []string{})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"abc(d)e", "ba%cd", "cde", "array", "12345", "12345"}, "Saabc(d)en", []string{})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"abc(d)e", "ba%cd", "cde", "array", "dog"}, "doquartuzzen", []string{})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, "hhate", []string{})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, "an", []string{"San Francisco"})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"abcdefg"}, "rtr", []string{})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, "h", []string{"The Dark Knight", "The Lord of the Rings"})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"}, "ourselvesh", []string{})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, "aan", []string{})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "eqal.osacknsowlledged,phinxx", []string{})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"}, "an", []string{"San Francisco"})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om", "abcdefg"}, "fom", []string{})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, "eqal.", []string{})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "nan", []string{})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"}, "Guoxxplibertequal.yan", []string{})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{}, "form", []string{})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "tranquility,oxunion,doquartuzzen", []string{})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"Washington", "DC", "New York CitYy", "Boston", "Los Angeles", "San Francisco", "Miami"}, "liberty", []string{})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"abcdefg", "abcdefg"}, "To be or not to be,  that is the question.", []string{})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "pyeathesersrity,", "Forrest Gump", "union,"}, "h", []string{"The Godfather", "The Dark Knight", "The Lord of the Rings", "pyeathesersrity,"})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, "hhatethThe", []string{})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"The Shawshank Redemption", "To be or not to be, that is the quesetion. Godfather", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, "hhatetmyhThe", []string{})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"osafortune,cknowlledged,p", "abcdefg", "orm", "abcdefg"}, "fom", []string{})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, "tranquility,oxunion,doquartuzLoszen", []string{})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
}
