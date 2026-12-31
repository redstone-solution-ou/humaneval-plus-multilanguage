package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

// The float literals of some cases need math (negative zero, for example).
var _ = math.Copysign

func check(t *testing.T, c int, values []any, expected []int) {
	t.Helper()
	result := FilterIntegers(values)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []any{}, []int{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []any{int(4), map[string]any{}, []any{}, float64(23.2), int(9), "adasd"}, []int{4, 9})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []any{int(3), "c", int(3), int(3), "a", "b"}, []int{3, 3, 3})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []any{int(1), int(2), int(3), int(4), int(5)}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []any{float64(2.5), float64(4.6), float64(7.8), "abc", map[string]any{}, []any{}}, []int{})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []any{true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{}, float64(3.14)}, []int{0, -10})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []any{int(1), "2", "3", int(4), int(-5)}, []int{1, 4, -5})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []any{int(1000000), int(-1000000), float64(1.32), "-1", "-2", []any{int(1), int(2), "three"}}, []int{1000000, -1000000})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []any{"apple", float64(2.71828), nil, false, "watermelon", int(42)}, []int{42})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []any{int(1), int(-1), int(0), int(999)}, []int{1, -1, 0, 999})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(6), int(7), int(8), int(9)}, []int{0, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []any{float64(1.5), float64(2.7), float64(3.0), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []any{"hello", "world", "how", "are", "you"}, []int{})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []any{true, false, nil, int(0), float64(3.253739830287621), int(-10), "test", []any{}, map[string]any{}, float64(3.14)}, []int{0, -10})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []any{"arare", "world", "how", "are", "you"}, []int{})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []any{"hello", "worldd", "how", "are", "you", "hellhelloo", "how"}, []int{})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []any{float64(1.5), float64(2.7), float64(3.0), float64(-4.6), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []any{float64(1.5), float64(2.7), float64(3.0), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []any{float64(4.6), float64(7.8), "aapplebc", map[string]any{}, []any{}, float64(2.5)}, []int{})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []any{"apple", float64(2.71828), nil, false, "watermelon", int(42), float64(2.71828)}, []int{42})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []any{float64(1.5), float64(2.7), float64(3.0), float64(-4.6), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []any{float64(2.7), float64(3.0), float64(-4.6), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []any{"hello", "how", "world", "how", "test", "you"}, []int{})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []any{true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello"}, float64(3.14)}, []int{0, -10})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []any{map[string]any{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello", "4.6": "watermelon"}, true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello", "4.6": "watermelon"}, float64(3.14)}, []int{0, -10})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []any{float64(1.5), float64(2.7), float64(3.0), float64(-51.08332919278058), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []any{float64(78.61928819331277), float64(-6.77509560458482), float64(-16.107923403329096), float64(-80.34678514569492)}, []int{})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []any{float64(1.5), float64(2.7), float64(3.0), float64(1.5), float64(2.7)}, []int{})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []any{"hello", "how", "world", "how", "", "ho-2w", "worldhow", "test", "you"}, []int{})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []any{float64(2.7), float64(3.0), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []any{true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{}, float64(3.14), "test"}, []int{0, -10})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []any{float64(4.6), float64(7.8), "aapplebc", map[string]any{}, []any{}, float64(2.5), []any{}}, []int{})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []any{float64(2.5), float64(4.178596277327428), float64(7.8), "abc", map[string]any{}, []any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []any{int(8), int(1), int(2), int(3), int(4), int(5), int(5), int(1)}, []int{8, 1, 2, 3, 4, 5, 5, 1})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []any{"apple", "appaapplebcle", float64(2.71828), nil, false, "watermelon", int(42), float64(2.71828), "apple"}, []int{42})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []any{float64(2.5), float64(4.6), float64(7.8), "abc", map[string]any{}, []any{}, float64(7.8)}, []int{})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []any{float64(1.5), float64(2.7), float64(3.0), float64(-16.107923403329096), float64(-4.6), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []any{float64(2.7), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []any{float64(1.5), float64(1.32), float64(3.0), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []any{"hello", "worldd", "how", "are", "you", "hellhelloo", "howatermelonw"}, []int{})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []any{float64(2.5), float64(4.6), float64(7.8), "abc", "cabc", map[string]any{}, []any{}}, []int{})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []any{true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{}, float64(3.14), nil}, []int{0, -10})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []any{true, false, nil, int(0), int(-10), "test", []any{int(8)}, map[string]any{}, float64(3.14), nil}, []int{0, -10})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []any{"hello", "worldd", "how", "heho-2wllhelloo", "are", "you", "hellhelloo", "how"}, []int{})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []any{float64(2.7), float64(1.32), float64(3.0), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []any{"hello", "worldd", "how", "-2", "you", "htestlHECIzOixTonw", "hellhelloo", "howatermelHECIzOixTonw"}, []int{})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []any{float64(2.7), float64(1.5), float64(2.8509645275834243), float64(2.212995480233853), float64(2.8509645275834243)}, []int{})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []any{int(1), int(-1), int(0), int(999), int(1)}, []int{1, -1, 0, 999, 1})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []any{"hello", "worldd", "-22", "how", "-2", "you", "htestlHECIzOixTonw", "hellhelloo", "howatermelHECIzOixTonw"}, []int{})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []any{float64(3.0), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []any{true, false, nil, int(0), int(-10), "watermelon", []any{}, map[string]any{}, float64(3.14), "test"}, []int{0, -10})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []any{float64(2.5), float64(4.6), float64(7.8), "abc", map[string]any{}, []any{}, float64(7.8), float64(4.6)}, []int{})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []any{float64(2.7), float64(3.0), float64(1.5), float64(1.5), float64(3.0)}, []int{})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []any{"hello", "worldd", "-22", "htestlHECoIzOixTonw", "how", "-2", "you", "htestlHECIzOixTonw", "hellhelloo", "howatermelHECIzOixTonw"}, []int{})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []any{float64(4.6), float64(7.8), float64(3.14), "aapplebc", map[string]any{}, float64(5.274713462957015), []any{}, float64(2.5), float64(7.8)}, []int{})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []any{float64(2.7), float64(1.5), float64(2.8509645275834243), float64(2.212995480233853), float64(2.5072599122885295), float64(2.8509645275834243), float64(2.7)}, []int{})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []any{int(0), int(1), int(42), int(3), int(4), int(5), int(6), int(7), int(8), int(9)}, []int{0, 1, 42, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []any{"hello", "how", "world", "habcow", "te"}, []int{})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []any{float64(2.5), float64(4.750003778215635), float64(7.8), "abc", map[string]any{}, []any{}, float64(7.8)}, []int{})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []any{float64(1.5), float64(2.7), float64(3.0), float64(-16.107923403329096), float64(-4.6), float64(-4.6), float64(-16.107923403329096)}, []int{})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []any{"hello", "how", "world", "", "ho-2w", "worldhow", "test", "you"}, []int{})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []any{"hello", "world", "hhow", "how", "are"}, []int{})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []any{float64(2.5), float64(4.6), float64(7.8), "abc", "cabc", map[string]any{}, []any{}, "cabc"}, []int{})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []any{float64(2.5), float64(4.6), float64(8.693163028136272), "abc", map[string]any{}, []any{}}, []int{})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []any{float64(2.5), float64(8.693163028136272), "abc", float64(2.5)}, []int{})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []any{float64(78.61928819331277), float64(2.8509645275834243), float64(2.71828), float64(-80.34678514569492)}, []int{})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []any{"apple", float64(2.71828), nil, false, "watermelon", int(42), float64(2.71828), "watermelon"}, []int{42})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []any{float64(2.5), float64(7.554464521917485), float64(4.6), float64(-80.34678514569492), "abc", float64(1.5283152591294504), map[string]any{}, []any{}, float64(7.8), float64(4.6)}, []int{})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []any{"hello", "how", "world", "", "ho-2w", "worldhow", "test", "you", "test"}, []int{})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []any{"apple", float64(2.71828), nil, false, "wahellhellootermelon", int(42)}, []int{42})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []any{float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []any{"hello", "how", "world", "how", "", "ho-2w", "worldhowhow", "test", "you"}, []int{})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []any{float64(78.61928819331277), float64(2.8509645275834243), float64(2.71828), float64(-80.34678514569492), float64(-80.34678514569492)}, []int{})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []any{float64(2.5), float64(4.6), float64(7.8), "abc", map[string]any{}, "abchaFbcowF", []any{}}, []int{})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []any{int(1), "2", "3", int(4), int(-5), "2"}, []int{1, 4, -5})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []any{float64(2.7), float64(3.0), float64(1.8262900227722207), float64(-4.6), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []any{"hello", "how", "world", "how", "", "ho-2w", "worldhowhowworldhow", "test", "you"}, []int{})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []any{int(1), "2", "3", int(4), int(-5), int(1)}, []int{1, 4, -5, 1})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []any{float64(1.5), float64(3.0), float64(1.5), float64(3.0)}, []int{})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []any{float64(2.5), float64(4.750003778215635), float64(7.8), "abc", map[string]any{}, []any{}, float64(8.164599210590822)}, []int{})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []any{"apple", float64(2.71828), nil, "-2", false, "wahellhellootermelon", int(42)}, []int{42})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []any{float64(1.5), float64(3.253739830287621), float64(3.0), float64(-4.6), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []any{float64(7.8), "aapplebc", map[string]any{}, []any{}, float64(2.5), []any{}}, []int{})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []any{float64(2.7), float64(3.0), float64(1.9007953338604962), float64(1.8262900227722207), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []any{int(1), int(-1), int(0), int(999), int(999), int(1)}, []int{1, -1, 0, 999, 999, 1})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []any{float64(4.6), float64(7.8), float64(3.14), "aapplebc", []any{int(39)}, map[string]any{}, float64(5.274713462957015), []any{}, float64(2.5), float64(7.8)}, []int{})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []any{"hello", "how", "world", "", "ho-2w", "worldhow", "test", "you", "how"}, []int{})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []any{float64(1.5), float64(3.0), float64(1.5), float64(61.76736727274371)}, []int{})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []any{float64(2.5), float64(3.2332014890113814), float64(4.6), float64(7.8), "abc", map[string]any{}}, []int{})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []any{true, false, nil, int(0), int(-10), "test", []any{}, map[string]any{}, float64(3.14), float64(3.14)}, []int{0, -10})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []any{"hello", "worldd", "how", "are", "you", "hellhelloo"}, []int{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []any{int(1), int(-1), int(0), int(999), int(5), int(998), int(1), int(1)}, []int{1, -1, 0, 999, 5, 998, 1, 1})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []any{float64(2.7), float64(3.0), float64(-16.107923403329096), float64(-4.6), float64(2.7), float64(-4.6), float64(-4.6)}, []int{})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []any{float64(4.178596277327428), float64(7.8), "abc", map[string]any{}, []any{}, float64(4.6), map[string]any{}}, []int{})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []any{float64(2.5), float64(3.9551271039754745), float64(7.8), float64(5.274713462957015), "abc", "cabc", map[string]any{}, []any{}, "cabc"}, []int{})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []any{float64(2.7), float64(1.5), float64(2.5072599122885295), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []any{int(8), int(1), int(2), int(3), int(4), int(5), int(5), int(1), int(1)}, []int{8, 1, 2, 3, 4, 5, 5, 1, 1})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []any{true, nil, int(0), int(-10), "watermelon", []any{}, map[string]any{}, float64(3.14), "test"}, []int{0, -10})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []any{float64(1.5), float64(1.32), float64(3.0), float64(1.5), float64(1.5)}, []int{})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []any{"apple", float64(7.554464521917485), nil, "-2", int(42)}, []int{42})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []any{"hello", "worldd", "how", "heho-2wllhelloo", "are", "you", "hellhelloo", "how", "you"}, []int{})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []any{float64(2.7), float64(3.0), float64(8.164599210590822), float64(1.5), float64(3.0)}, []int{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []any{int(1), "2", map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(7)}, []int{1, 7})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"abc", "def"}}, []int{})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false}, []int{1, 2, 4})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9"}, []int{1, 4})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []any{false, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(7), []any{int(2), "3"}}, []int{1, 7})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []any{int(1), []any{}, []any{}, []any{int(5)}, []any{int(7), int(8)}, int(9), int(9)}, []int{1, 9, 9})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, []any{int(4)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9", []any{int(5), int(6)}}, []int{1, 4})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []any{int(1), []any{int(2), "3"}, []any{int(8)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{}, []any{int(7), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []any{int(1), false, int(2), int(3), "four", int(3), float64(5.5), int(6), "seven", "8", float64(9.0), "8"}, []int{1, 2, 3, 3, 6})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []any{int(1), int(2), int(4), "four", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{1, 2, 4, 6})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(9), []any{int(4)}}, []int{1, 9})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []any{true, false, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []any{int(1), int(10), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(2)}, []any{int(7), int(2)}, int(9)}, []int{1, 10, 9})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"abc", "def"}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}, []any{int(4), "5"}}, []any{float64(3.2561962704756695), float64(5.6), float64(9.0), float64(78.78537654009631), float64(5.5), float64(9.0), float64(-64.85350532834121)}, []any{"3", []any{int(4), "5"}, []any{int(4), "5"}}, []any{}, []any{"abc", "def"}}, []int{})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []any{false, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, "b"}, []int{5, -7, 0})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(7), []any{int(2), "3"}, int(1)}, []int{1, 7, 1})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(8)}, []int{1, 8})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []any{int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []any{int(1), []any{int(2), "3"}, []any{int(5), "5", int(6)}, "4", []any{int(5), "5", int(6)}, int(7), []any{int(2), "3"}}, []int{1, 7})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(7), []any{int(5)}}, []int{1, 7})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(6), int(6)}, []any{int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []any{[]any{int(2), "3"}, []any{"5", int(6)}, int(7)}, []int{7})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5)}}, []int{9, 9})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}, int(9)}, []int{1, 8, 9, 9, 9})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []any{int(1), []any{int(2), "3"}, []any{int(8)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "3"}}, []int{1, 9})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{float64(78.78537654009631)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, nil, []any{int(3), int(4)}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, int(8), []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}}, []int{10, 8, 9, 9, 9})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []any{int(2), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []any{int(1), int(2), int(4), "four", float64(5.5), int(7), "seven", "8", float64(9.0)}, []int{1, 2, 4, 7})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, int(8), []any{int(5)}, []any{int(9)}, int(9), int(9), int(6), []any{}, []any{int(9)}, int(9), []any{int(9)}}, []int{10, 8, 9, 9, 6, 9})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9"}, []int{1, 4})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []any{[]any{}, []any{}, []any{int(6)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), []any{int(6)}}, []int{9})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []any{int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(6), int(6)}, []any{int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{0, 9, 1})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []any{int(2), false, int(2), int(3), "four", int(3), float64(5.5), int(6), "seven", "8", float64(9.0), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []any{int(2), int(1), "one", []any{int(1), int(3)}, map[string]any{"six": int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []any{[]any{int(1), "2"}, []any{"3", "33", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}}, []int{9, 9})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1)}, []int{2, 0, 1})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []any{[]any{"5", int(6)}, int(7), []any{int(2), "3"}}, []int{7})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(7), int(7)}, []int{1, 7, 7})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []any{int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []any{[]any{int(5), int(8), int(1), int(6)}, int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1)}, []int{0, 1})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []any{[]any{int(4)}, []any{int(5)}, int(8)}, []int{8})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []any{[]any{int(5), int(8), int(1), int(6)}, int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(4)}}, []int{0, 1})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []any{int(1), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []any{int(1), []any{int(2), "3"}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(4)}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []any{int(1), int(2), int(3), float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []any{int(1), []any{int(2), "3", int(2)}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []any{[]any{"2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"2"}, []any{"abc", "def"}}, []int{})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5)}, []any{int(5)}}, []int{9, 9})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []any{[]any{int(5)}, int(8)}, []int{8})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, int(9), []any{int(5)}}, []int{1, 9})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", "9", map[string]any{}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []any{int(1), int(2), int(4), "four", float64(5.5), int(6), "33", "seven", "8"}, []int{1, 2, 4, 6})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{"sixx", int(5), "six"}, []any{}, []any{"sixx", int(5), "six"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}}, []int{10, 9, 9, 9})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, int(8)}, []int{1, 8})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, int(1)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []any{[]any{"5"}, []any{"5"}, int(7), []any{int(2), "3"}}, []int{7})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []any{int(1), []any{int(91), int(-6), int(-34), int(-7), int(1), int(-62), int(8), int(3)}, []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{}, []any{int(7), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []any{int(1), []any{}, []any{}, []any{int(7), int(8)}, int(7), []any{}}, []int{1, 7})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), int(1)}, []int{1, 9, 1, 1})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []any{[]any{int(6), int(5)}, int(8), []any{int(6), int(5)}}, []int{8})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "KGNzr", "9", "9", map[string]any{}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []any{[]any{}, []any{}, []any{int(6)}, []any{false, true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), []any{int(6)}}, []int{9})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []any{[]any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(9), []any{int(4)}, []any{int(4)}, []any{int(7), int(8)}}, []int{9})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []any{int(0), int(2), int(3), "four", float64(-64.85350532834121), float64(5.5), int(6), "seven", "8", float64(9.0), int(2)}, []int{0, 2, 3, 6, 2})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8), int(7), int(8)}, []any{int(8), int(7), int(8)}, int(9), int(9), []any{}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{float64(-77.73982610929997), float64(38.97150492748381), float64(5.5), float64(-60.70727279859112)}, float64(2.160209422392441), []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, int(-8), []any{int(3), int(4)}, []any{int(5), "7"}, int(5)}, []int{5, -7, 0, -8, 5})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []any{int(-6), []any{int(5), int(8), int(1), int(6)}, int(2), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1)}, []int{-6, 2, 0, 1})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []any{[]any{}, []any{}, int(8), int(8)}, []int{8, 8})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, int(1), []any{int(7), "8"}, map[string]any{}, "9"}, []int{1, 4, 1})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []any{int(2), []any{int(2), "3"}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{2, 9, 1})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []any{int(1), []any{}, []any{}, int(8), []any{}, []any{int(7), int(8)}, int(9), int(9), []any{}, []any{}, []any{int(7), int(8)}, []any{}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"abc", "def"}, []any{"abc", "def"}}, []int{})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}}, []int{2, 0, 1})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []any{int(1), int(2), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(1)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []any{int(1), []any{int(4)}, []any{int(5)}, int(9), []any{int(5)}}, []int{1, 9})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []any{int(1), int(2), int(3), "8", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9)}, []int{10, 9, 9, 9, 9})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", map[string]any{}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []any{[]any{int(2), "8", "3"}, []any{int(8)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "8", "3"}}, []int{9})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []any{int(0), int(2), int(3), "foneour", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(5), int(8), int(1), int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []any{int(1), int(2), "3", int(4), float64(5.6), map[string]any{}, true, false, "3"}, []int{1, 2, 4})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []any{[]any{}, []any{}, []any{int(6)}, []any{int(7), int(8)}, int(9), []any{int(6)}}, []int{9})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(3), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(3), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{float64(-77.73982610929997), float64(38.97150492748381), float64(5.5), float64(-60.70727279859112)}, float64(2.160209422392441), map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, int(-8), []any{int(3), int(4)}, []any{int(5), "7"}, int(5), []any{int(5), "7"}}, []int{5, -7, 0, -8, 5})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []any{int(6), []any{int(7), int(8), int(8)}, int(1), []any{}, []any{}, []any{int(7), int(8), int(8)}, int(7), []any{}}, []int{6, 1, 7})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []any{[]any{int(1), "2"}, []any{"3", "fe", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), int(-1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}}, []int{2, -1, 1})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []any{[]any{}, int(1), []any{int(8), int(4)}, []any{}, []any{int(8), int(4)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []any{[]any{int(4)}, int(8), []any{int(4)}}, []int{8})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, int(91), []any{}, []any{int(7), "8"}, "9", map[string]any{}, int(1)}, []int{1, 4, 91, 1})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []any{int(1), []any{int(2), int(4), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", "9", map[string]any{}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []any{int(1), []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []any{[]any{"3", "33", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []any{[]any{"3", "fe", int(-8), int(4)}, []any{int(1), "2"}, []any{"3", "fe", int(-8), int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(5), "six"}, []any{int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []any{int(2), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(2), map[string]any{"six": int(6)}}, []int{2, 1, 2})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []any{int(10), []any{int(91), int(31), int(89), int(1), int(-8), int(-1)}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9)}, []int{10, 9, 9, 9, 9})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []any{int(1), int(2), int(4), "four", int(6), "KmDGrOFc", float64(9.0)}, []int{1, 2, 4, 6})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, []any{int(7), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false, []any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false, []any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}}, int(9), []any{int(9)}}, []int{10, 9, 9, 9})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}}, []any{"abc", "def"}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []any{int(1), []any{}, []any{}, int(8), []any{int(8), int(3), int(8)}, []any{int(5)}, []any{int(8), int(3), int(8)}, int(9), int(9), []any{"", false}, []any{int(8), int(3), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []any{[]any{int(1), "2"}, []any{"3", "33", int(4)}, []any{}, []any{"seven", "8"}, []any{}, []any{}}, []int{})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, int(9), []any{int(5)}, int(9)}, []int{1, 9, 9})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}, int(9), int(91), int(9)}, []int{1, 8, 9, 9, 9, 91, 9})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []any{true, false, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []any{[]any{"3", "fe", int(-8), int(4)}, []any{int(1), "2"}, []any{"3", "fe", int(-8), int(4)}, []any{"six"}, []any{}, []any{"seven", "8"}, []any{"six"}, []any{"six"}, []any{"six"}}, []int{})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), []any{int(5)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []any{[]any{int(5), int(8), int(1), int(9), int(6)}, []any{int(5), int(8), int(1), int(9), int(6)}, int(-34), int(2), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(9), int(6)}, []any{int(5), int(8), int(1), int(9), int(6)}, []any{int(7), int(8)}, int(1)}, []int{-34, 2, 0, 1})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, int(4), []any{int(7), "8"}, "9", map[string]any{}, int(1)}, []int{1, 4, 4, 1})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []any{int(6), []any{int(2), "3"}}, []int{6})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []any{[]any{int(1), "2"}, []any{int(5), "six", int(5), "six"}, []any{"3", int(4)}, []any{int(5), "six", int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}}, []int{10, 9, 9, 9})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []any{int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), int(2)}, []int{0, 2, 3, 6, 2})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"mA": false, "8": "five", "": nil, "two": []any{int(1), int(0), int(3), int(98), int(9)}, "oZAXtkfeOn": "AFlfnbQj", "gxqoouhnE": []any{true, true, true, true, true, true, false, true}, "rHiG": float64(-64.18845567266615), "Xd": false, "rjpWKmrF": false}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []any{int(1), []any{int(2), "3"}, []any{int(8)}, []any{int(-8), int(5), int(6)}, []any{int(7), int(8)}, []any{int(-8), int(5), int(6)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []any{int(1), "2", map[string]any{"six": int(-1)}, map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, "rjpWKmrF", []any{int(4), int(5), int(4)}, map[string]any{"six": int(-1)}}, []int{1})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, int(8), int(1)}, []int{1, 8, 1})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []any{int(89), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}}, []int{89, 1})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []any{true, false, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, false}, []int{5, -7, 1})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []any{int(1), []any{int(2), int(4), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8", int(7)}, "9", "9", map[string]any{}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []any{[]any{}, []any{}, int(8), []any{int(5)}, []any{int(8), int(7), int(8)}, []any{int(8), int(7), int(8)}, int(9), int(9), []any{}}, []int{8, 9, 9})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []any{[]any{int(1), "2"}, []any{int(5), "six", int(5), "six"}, []any{"3", int(4)}, []any{int(5), "six", int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(5), "six", int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []any{[]any{int(2), "3"}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{9, 1})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []any{int(1), int(10), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(2)}, int(8)}, []int{1, 10, 8})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []any{[]any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{9})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []any{[]any{}, []any{}, []any{int(6)}, []any{int(7), int(8)}, int(9), []any{int(6)}, []any{int(7), int(8)}, int(9)}, []int{9, 9})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), int(1), int(9)}, []int{1, 9, 1, 1, 9})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, int(1), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9"}, []int{1, 4, 1})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []any{int(1), []any{int(91), int(-6), int(-34), int(-7), int(1), int(-62), int(8), int(3)}, []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8), int(7)}, int(9), int(9), []any{}, []any{int(7), int(8), int(7)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []any{[]any{true, true, false, false}, int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, int(1)}, []int{1, 8, 9, 9, 1})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []any{int(1), int(2), int(3), "8", float64(5.5), int(6), "seven", "8", float64(9.0), float64(5.5)}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []any{[]any{int(1), "2", "2"}, []any{int(5), "six", int(5), "six"}, []any{int(1), "2", "2"}, []any{"3", int(4)}, []any{int(5), "six", int(5), "six"}, []any{}, []any{int(1), "2", "2"}, []any{"seven", "8"}, []any{int(5), "six", int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []any{int(1), []any{int(2), "3", int(2)}, []any{int(8)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "3", int(2)}}, []int{1, 9})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(8), int(-34)}, []any{int(5)}, []any{}, int(1), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9"}, []int{1, 4, 1})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []any{int(6), int(2), int(1), "one", []any{int(1), int(3)}, map[string]any{"six": int(6)}}, []int{6, 2, 1})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []any{[]any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{9})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []any{int(1), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(1), int(4)}, []int{1, 4, 1, 4})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []any{int(1), map[string]any{"three": int(3)}, []any{int(4), int(5), int(5)}, []any{int(1), int(31), int(2), int(3)}, []any{int(1), int(31), int(2), int(3)}, []any{int(4), int(5), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5)}, []any{int(5)}, []any{int(5)}, []any{}}, []int{9})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []any{[]any{int(1), "2"}, []any{"abc", "def"}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, int(8), []any{float64(-12.150421779464011), float64(26.154702412083537), float64(5.6)}, []any{int(5)}, []any{int(9)}, int(9), int(9), int(6), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9)}, []int{10, 8, 9, 9, 6, 9, 9})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []any{[]any{int(5), int(8), int(1), int(6), int(6)}, int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6), int(6)}, []any{int(5), int(8), int(1), int(6), int(6)}, []any{int(5), int(8), int(1), int(6), int(6)}, []any{int(7), int(8)}, int(1)}, []int{0, 1})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []any{[]any{"3", "33", int(4)}, []any{int(5), "six"}, []any{}, []any{"8", "seven", "8"}, []any{"8", "seven", "8"}}, []int{})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []any{false, false, nil, float64(1.3), int(4), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}}, []int{4, -7, 0})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []any{int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "four"}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []any{int(1), []any{int(4)}, []any{int(5)}, int(10), int(9), []any{int(5)}}, []int{1, 10, 9})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []any{int(1), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(1), int(4), int(4)}, []int{1, 4, 1, 4, 4})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []any{int(1), int(-8), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, "9"}, []int{1, -8, 4})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []any{"8seven", int(2), false, int(2), int(3), "four", int(3), float64(5.5), int(6), "seven", "8", float64(9.0), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []any{int(1), "33", []any{int(2), "3"}, []any{int(5), "5", int(6)}, "4", []any{int(5), "5", int(6)}, int(7), []any{int(2), "3"}}, []int{1, 7})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []any{int(7), []any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}}, []int{7, 9, 9})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []any{map[string]any{"three": int(3)}, int(1), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(3)}, []int{1, 3})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []any{[]any{int(5), int(8), int(1), int(6)}, int(-1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}}, []int{-1, 1})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{float64(78.78537654009631)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, nil, []any{int(3), int(4)}, []any{float64(78.78537654009631)}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []any{int(1), []any{int(2), "3"}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []any{int(2), int(3), "foneour", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{2, 3, 6})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []any{int(1), int(-8), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, int(0), "9"}, []int{1, -8, 4, 0})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []any{int(1), int(2), int(3), "8", float64(5.5), int(6), int(-8), "seven", "8", float64(9.0)}, []int{1, 2, 3, 6, -8})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []any{int(1), []any{}, int(8), []any{}, []any{int(5)}, []any{int(7), int(8)}, int(9), int(9)}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []any{int(1), []any{int(2), "3"}, []any{int(5)}, []any{int(5), int(8), int(6), int(6)}, []any{int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{int(51), int(10)}, []any{}, []any{int(9)}, []any{int(9)}}, []int{10, 9, 9})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []any{[]any{int(1)}, []any{"3", []any{int(4), "5"}}, []any{"abc", "def"}, []any{int(1)}}, []int{})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []any{int(1), int(10), []any{int(2), "3"}, []any{int(-82), int(4)}, []any{int(5), int(6)}, []any{int(7), int(2)}, []any{int(7), int(2)}, int(9)}, []int{1, 10, 9})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []any{int(1), int(10), []any{int(3)}, []any{int(2), "3"}, []any{int(3)}, []any{int(5), int(6)}, []any{int(7), int(2)}, int(8)}, []int{1, 10, 8})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), []any{}, []any{int(9)}, []any{false, false, false, true, true, true, false}, int(9), []any{int(9)}}, []int{10, 9, 9})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", int(6), "8", float64(9.0)}, []int{1, 2, 3, 6, 6})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []any{int(1), []any{int(4)}, []any{false}, []any{int(7), int(8)}, []any{false}, int(7), []any{false}}, []int{1, 7})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []any{int(2), false, int(2), int(3), "four", "sevefour", int(3), float64(5.5), int(6), "seven", "8", float64(9.0), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []any{int(1), int(-8), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, int(31), int(0), "9"}, []int{1, -8, 4, 31, 0})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []any{int(1), "2", map[string]any{"six": int(-1)}, map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, "8seven", []any{int(4), int(5), int(4)}, map[string]any{"six": int(-1)}, map[string]any{"six": int(-1)}}, []int{1})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{false, false, false, false, false, false, false, true}, int(4), []any{int(7), "8"}, "9", map[string]any{}, int(1)}, []int{1, 4, 4, 1})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), []any{}, []any{int(9)}, []any{false, false, false, true, true, true, false}, int(10), []any{int(9)}, []any{int(9)}}, []int{10, 9, 10})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []any{int(1), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(8), int(4)}, []int{1, 4, 8, 4})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []any{int(1), int(2), "3", int(4), float64(4.38335732992138), []any{}, map[string]any{}, int(1)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []any{int(0), int(2), int(3), "four", float64(-64.85350532834121), float64(5.5), int(6), "r7", "8", float64(9.0)}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []any{int(1), []any{}, int(8), []any{}, []any{int(7), int(8)}, int(9), int(9), []any{}, []any{}, []any{int(7), int(8)}, []any{}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []any{int(6), []any{int(7), int(8), int(8)}, []any{}, []any{}, []any{int(7), int(8), int(8)}, int(7), []any{}}, []int{6, 7})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6), int(5)}, []any{int(7), int(8)}}, []int{1})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5)}, []any{int(33)}, []any{int(5)}, []any{int(5)}, []any{}, []any{int(7), int(8)}}, []int{9})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []any{[]any{int(6), int(5), int(5), int(5)}, int(8), []any{int(6), int(5), int(5), int(5)}, []any{int(6), int(5), int(5), int(5)}, []any{int(6), int(5), int(5), int(5)}}, []int{8})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []any{int(1), int(2), "3", int(4), float64(5.6), map[string]any{}, int(1), float64(5.6)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []any{[]any{int(33), int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(33), int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{9})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(-6), int(6), int(5), int(6)}, []any{int(5), int(8), int(-6), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []any{[]any{int(1), "2"}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []any{int(2), int(4), "foneour", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{2, 4, 6})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), []any{}, []any{int(9)}, []any{false, true, false, true, true, true, false}, int(9), []any{int(9)}}, []int{10, 9, 9})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []any{int(1), []any{int(4)}, []any{int(5)}, int(9), int(9)}, []int{1, 9, 9})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []any{int(1), []any{int(3), int(2), "3"}, []any{int(4)}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(3), int(2), "3"}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []any{[]any{}, []any{}, []any{int(6)}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}, int(9)}, []int{9, 9})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), []any{true, false, false, float64(2.160209422392441), "OCEUXUKZO", false, int(49), true}, []any{int(9)}, []any{false, false, false, true, true, true, false}, int(10), []any{int(9)}, []any{int(9)}}, []int{10, 9, 10})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []any{[]any{int(5), int(8), int(-62), int(6)}, int(2), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(-62), int(6)}, []any{int(5), int(8), int(-62), int(6)}, []any{int(7), int(8)}, int(1), []any{int(5), int(8), int(-62), int(6)}, []any{int(5), int(8), int(-62), int(6)}, []any{int(5), int(8), int(-62), int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []any{[]any{int(4)}, int(8)}, []int{8})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []any{int(1), "2", map[string]any{"six": int(-1)}, map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, "8seven", []any{int(4), int(5), int(4)}, "n8seven", map[string]any{"six": int(-1)}, map[string]any{"six": int(-1)}}, []int{1})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []any{int(1), []any{int(2), "3"}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(6), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []any{[]any{}, int(1), []any{int(3), int(8), int(4)}, []any{int(3), int(8), int(4)}, []any{}, []any{int(3), int(8), int(4)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []any{int(1), []any{int(2), "3"}, []any{int(8)}, []any{int(-8), int(5), int(6), int(-8)}, []any{int(7), int(8)}, []any{int(-8), int(5), int(6), int(-8)}, int(9), int(9)}, []int{1, 9, 9})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []any{int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "four8"}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, []any{int(4)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []any{true, false, nil, float64(1.3), int(5), nil, int(-7), int(0), "a", "b", []any{}, []any{float64(78.78537654009631)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, nil, []any{int(3), int(4)}, []any{float64(78.78537654009631)}, false, "a"}, []int{5, -7, 0})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []any{false, false, nil, float64(1.3), int(4), []any{"7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{"7"}}, []int{4, -7, 0})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []any{[]any{int(1), "2"}, []any{"3", "33", int(4)}, []any{int(5)}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(-85), int(8), int(8)}, int(9), []any{int(7), int(-85), int(8), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []any{int(6), []any{int(7), int(8), int(8)}, []any{}, []any{}, []any{int(7), int(8), int(8)}, int(7), []any{}, []any{}}, []int{6, 7})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9", int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []any{[]any{int(33), int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(33), int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{9})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []any{false, false, nil, float64(1.3), int(-7), int(0), "b", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{-7, 0})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []any{[]any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{9, 1})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "four"}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []any{false, true, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []any{int(1), int(-8), int(4), []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, int(31), int(0), "9"}, []int{1, -8, 4, 31, 0})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []any{[]any{int(2), "3"}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{9, 1})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []any{[]any{}, []any{}, int(8), []any{int(5)}, []any{int(8), int(7), int(8)}, []any{int(8), int(7), int(8)}, int(31), int(9), []any{}}, []int{8, 31, 9})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []any{int(1), []any{int(4)}, []any{int(33)}, []any{int(-34), int(7), int(8)}, int(7), []any{int(33)}}, []int{1, 7})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []any{int(1), int(33), []any{int(2), int(4), int(3)}, int(4), []any{}, []any{int(7), "8"}, "9", "9", map[string]any{}, int(1)}, []int{1, 33, 4, 1})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []any{int(1), map[string]any{"three": int(3)}, []any{int(4), int(5), int(5)}, []any{int(1), int(31), int(2), int(3), int(1)}, []any{int(1), int(31), int(2), int(3), int(1)}, []any{int(4), int(5), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), int(1), int(5), int(5)}, []int{1, 9, 1, 1, 5, 5})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []any{int(98), int(1), int(2), int(4), "four", float64(5.5), int(6), "33", "8"}, []int{98, 1, 2, 4, 6})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []any{[]any{int(7), int(-1), int(2)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(-1), int(2)}, []any{int(7), int(-1), int(2)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9", []any{int(5), int(6)}, []any{}}, []int{1, 4})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []any{int(1), "33", float64(5.6), []any{}, map[string]any{}, int(1), int(4), int(1)}, []int{1, 1, 4, 1})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []any{int(4), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9"}, []int{4, 4})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(7), []any{int(2), "3"}, "4", []any{int(2), "3"}}, []int{1, 7})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []any{"33", float64(5.6), []any{}, map[string]any{}, int(1), int(4), int(4)}, []int{1, 4, 4})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []any{[]any{"5", int(6)}, int(7), []any{int(2), "3"}, []any{int(2), "3"}}, []int{7})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []any{int(1), []any{int(2), "3", int(2)}, []any{int(7), int(8), int(7)}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8), int(7)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, "bb", []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []any{[]any{int(5), int(8), int(1), int(6)}, int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(4)}}, []int{0, 1})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5)}, []int{5, -7, 0, 5})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []any{int(1), int(10), []any{int(2), "3"}, []any{int(-82), int(6)}, []any{int(5), int(6)}, []any{int(-82), int(6)}, []any{int(7), int(2)}, []any{int(7), int(2)}, int(9)}, []int{1, 10, 9})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []any{int(1), []any{"3"}, []any{int(4)}, []any{int(7), int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(7), int(5), int(6)}, []any{int(7), int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []any{int(3), int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", float64(9.0), "four", int(3)}, []int{3, 0, 2, 3, 6, 3})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []any{int(1), []any{}, int(8), []any{}, []any{int(7), int(8)}, int(9), int(10), []any{}, []any{}, []any{int(7), int(8)}, []any{}}, []int{1, 8, 9, 10})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []any{int(1), int(2), int(4), float64(5.6), []any{}, map[string]any{"64": true, "-39": false, "-34": false, "7": true, "-75": false, "10": true, "-46": true}, int(1)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []any{int(1), int(2), int(4), "four", float64(5.5), int(6), "b", float64(9.0)}, []int{1, 2, 4, 6})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8), int(8)}, int(9), int(9), []any{int(5)}, []any{int(7), int(8), int(8)}, []any{int(5)}, []any{}}, []int{9, 9})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []any{int(1), []any{int(2), "3", int(2)}, []any{int(88), int(89)}, []any{int(5), int(6)}, []any{int(7), int(8)}, []any{int(88), int(89)}, []any{int(88), int(89)}, int(9), []any{int(2), "3", int(2)}}, []int{1, 9})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []any{[]any{}, []any{}, int(8), []any{int(5)}, []any{int(8), int(7), int(8)}, []any{int(8), int(7), int(8)}, int(-1), []any{}}, []int{8, -1})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, []any{int(4)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(4)}, []any{int(5), int(6), "7"}, []any{int(4)}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []any{int(1), []any{int(4)}, []any{int(5)}, int(10), int(9), []any{int(5)}, int(10)}, []int{1, 10, 9, 10})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []any{int(0), int(2), int(3), float64(5.5), int(6), "seven", "8", float64(9.0), "four"}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []any{[]any{}, []any{}, []any{int(5), int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5), int(5)}, []any{int(5), int(5)}, []any{int(5), int(5)}, []any{int(5), int(5)}, []any{}}, []int{9})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []any{[]any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(9), []any{int(4)}, []any{int(4)}, []any{int(7), int(8)}, []any{int(4)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(6), int(8), int(6), int(4), int(6)}, []any{int(6), int(8), int(6), int(4), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, []any{int(4)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2), "2": int(-85)}, []any{int(4)}, []any{int(5), int(6), "7"}, []any{int(4)}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []any{int(0), int(2), int(3), "foneour", float64(5.5), int(6), "seven", float64(10.26739187055086), "8", float64(9.0)}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []any{[]any{true, true, false, false}, int(1), []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, int(1), []any{}}, []int{1, 8, 9, 9, 1})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []any{[]any{int(6), int(5)}}, []int{})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, "bb", []any{int(5), int(6), "7"}, int(-7)}, []int{5, -7, 0, -7})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []any{int(1), []any{int(2), "3"}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "3"}}, []int{1, 9})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []any{[]any{int(2), "3"}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(4), int(4)}, []any{int(8), int(5), int(8), int(7), int(6), int(6)}, int(91), []any{int(8), int(5), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(8), int(5), int(8), int(7), int(6), int(6)}}, []int{91, 9, 1})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []any{int(1), int(-8), int(4), []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, int(31), int(0), "9", []any{int(7), "8r"}}, []int{1, -8, 4, 31, 0})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false, []any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}}, []any{}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false, []any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}}, int(9), []any{int(9)}}, []int{10, 9, 9, 9})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []any{[]any{}, int(8), int(8)}, []int{8, 8})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []any{int(2), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(5), map[string]any{"six": int(6)}}, []int{2, 1, 5})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []any{int(1), map[string]any{"three": int(3)}, []any{int(4), int(5), int(5)}, []any{int(1), int(31), int(2), int(3), int(1)}, []any{int(1), int(31), int(2), int(3), int(1)}, []any{int(4), int(5), int(5)}, map[string]any{}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []any{[]any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(8)}, []int{8})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []any{int(1), []any{}, []any{}, int(8), int(8), []any{int(5)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, []any{int(7), int(8)}}, []int{1, 8, 8, 9, 9})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []any{int(1), []any{int(2), int(3)}, int(4), []any{}, []any{false, false, false, false, false, false, false, true}, int(4), []any{int(7), "8"}, "", map[string]any{}, int(1)}, []int{1, 4, 4, 1})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []any{int(6), int(1), []any{}, []any{}, []any{int(7), int(8), int(6), int(8)}, []any{int(7), int(8), int(6), int(8)}, int(7), []any{}, int(7)}, []int{6, 1, 7, 7})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []any{int(1), []any{}, []any{}, int(8), int(8), int(49), int(9), []any{"", false}, []any{int(7), int(8)}, []any{int(7), int(8)}}, []int{1, 8, 8, 49, 9})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []any{false, false, nil, float64(1.3), int(5), int(-7), int(0), nil, "a", "b", []any{}, []any{}, map[string]any{}, int(-46), map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0, -46})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, int(9), int(1), int(9)}, []int{1, 9, 1, 9})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []any{int(10), []any{}, []any{int(5)}, []any{int(1), int(9)}, []any{true, false, false, float64(2.160209422392441), "OCEUXUKZO", false, int(49), true}, []any{int(1), int(9)}, []any{false, false, false, true, true, true, false}, int(10), []any{int(1), int(9)}, []any{int(1), int(9)}}, []int{10, 10})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []any{int(1), int(2), int(10), int(4), float64(5.5), int(6), "b", float64(9.0)}, []int{1, 2, 10, 4, 6})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []any{true, false, nil, float64(1.3), int(5), int(-34), int(1), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, false}, []int{5, -34, 1})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, "bb", []any{int(5), int(6), "7"}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []any{[]any{}, int(1), []any{int(3), int(8), int(4)}, []any{int(3), int(8), int(4)}, []any{}, []any{int(3), int(8), int(4)}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []any{true, false, nil, float64(1.3), int(5), nil, int(-7), int(0), int(6), "a", "b", []any{}, []any{float64(78.78537654009631)}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4), int(4)}, []any{int(5), int(6), "7"}, nil, []any{int(3), int(4), int(4)}, []any{float64(78.78537654009631)}, false, "a"}, []int{5, -7, 0, 6})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []any{int(2), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(5), map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}}, []int{2, 1, 5})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(7), int(5), int(6), int(6)}, []any{int(7), int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), int(1), int(9), []any{int(7), int(5), int(6), int(6)}}, []int{1, 9, 1, 1, 9})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []any{[]any{int(2), "8", "3"}, []any{int(8)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "8", "3"}, []any{int(2), "8", "3"}}, []int{9})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []any{int(1), int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9", []any{int(5), int(6)}, []any{}}, []int{1, 4})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []any{[]any{int(33), int(4), int(4)}, []any{int(8), int(5), int(33), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(33), int(8), int(7), int(6), int(6)}, []any{int(8), int(5), int(33), int(8), int(7), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(33), int(4), int(4)}, []any{int(8), int(5), int(33), int(8), int(7), int(6), int(6)}}, []int{9})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []any{int(1), []any{int(2), "3"}, []any{int(5)}, []any{int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []any{[]any{int(2), "3", int(2)}}, []int{})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []any{int(4), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9", []any{}}, []int{4, 4})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []any{"8seven", int(2), false, int(2), int(3), "four", int(3), float64(5.5), int(6), "seven", "8", float64(5.6), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []any{true, false, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, []any{int(3), int(4)}, nil, []any{int(5), int(6), "7"}, []any{}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []any{[]any{}, int(88), []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(8), int(8)}, int(9), int(9), []any{int(5)}, []any{int(8), int(8)}, []any{int(8), int(8)}, []any{int(5)}, []any{}}, []int{88, 9, 9})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []any{int(2), false, int(2), int(3), "four", "sevefour", int(3), float64(5.5), int(6), false, "seven", "8", float64(9.0), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []any{int(1), []any{int(4)}, []any{int(5), int(5)}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false, []any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9)}, []int{10, 9, 9, 9, 9})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(-6), int(1), int(1), int(9)}, []int{1, 9, -6, 1, 1, 9})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(7), int(8)}, int(9), []any{int(5)}, []any{int(7), int(7), int(8)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []any{[]any{int(4)}, int(5), int(8), []any{int(4)}}, []int{5, 8})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, []any{int(7), int(8)}, []any{}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8), int(8), int(8)}, int(9), int(1), int(9), []any{}, []any{int(8), int(8), int(8)}, int(9)}, []int{1, 8, 9, 1, 9, 9})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []any{[]any{int(2), "3"}, []any{int(5)}, []any{int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(2), "3"}, []any{int(5), int(8), int(6), int(6)}}, []int{9, 1})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []any{"8seven", int(2), false, int(2), int(3), "four", int(3), float64(5.5), int(6), "seve", "8", float64(5.6), "8"}, []int{2, 2, 3, 3, 6})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []any{int(1), int(2), "3", int(4), float64(4.38335732992138), []any{}, map[string]any{}, int(1), float64(4.38335732992138)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []any{false, false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5)}, []int{5, -7, 0, 5})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []any{int(2), int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(5), map[string]any{"six": int(6)}, "one"}, []int{2, 1, 5})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []any{int(1), int(2), int(10), int(4), "b", float64(9.0)}, []int{1, 2, 10, 4})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "8", int(2)}, []int{1, 2, 3, 6, 2})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []any{[]any{"5", "5"}, []any{"5", "5"}, []any{"5", "5"}, int(7), []any{int(2), "3"}}, []int{7})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []any{int(-85), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{-85})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []any{int(1), int(10), []any{int(2), "33", "3"}, []any{int(-82), int(4)}, []any{int(5), int(6)}, []any{int(7), int(2)}, []any{int(7), int(2)}, int(9)}, []int{1, 10, 9})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []any{[]any{}, []any{}, []any{int(5)}, []any{float64(-14.291974746911734), float64(78.78537654009631), float64(-64.85350532834121), float64(9.0), float64(2.1936660852041427), float64(4.38335732992138), float64(10.26739187055086), float64(46.39190795333232), float64(-64.85350532834121)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5)}, []any{int(5)}, []any{int(5)}, []any{}}, []int{9})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []any{[]any{int(1)}, []any{"abc", "def"}, []any{int(1)}}, []int{})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []any{int(1), []any{int(5), int(5)}, int(10), int(9), []any{int(5), int(5)}}, []int{1, 10, 9})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []any{int(1), []any{int(4)}, int(0), []any{int(5)}, []any{int(7), int(8), int(7)}, []any{int(7), int(8), int(7)}, int(8)}, []int{1, 0, 8})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []any{[]any{int(1), "2"}, []any{"3", "33", int(4)}, []any{int(5)}, []any{}, []any{"seven", "8"}, []any{int(5)}}, []int{})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []any{[]any{int(2), "gxqoouhnE3"}, int(6), []any{int(2), "gxqoouhnE3"}}, []int{6})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []any{true, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []any{[]any{}, []any{}, []any{int(5), int(5)}, []any{float64(-14.291974746911734), float64(78.78537654009631), float64(-64.85350532834121), float64(9.0), float64(2.1936660852041427), float64(4.38335732992138), float64(10.26739187055086), float64(46.39190795333232), float64(-64.85350532834121)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5), int(5)}, []any{int(5), int(5)}, []any{int(5), int(5)}, []any{}, []any{int(3), int(-82), int(4), int(-7), int(-85)}}, []int{9})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []any{true, false, true, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, false}, []int{5, -7, 1})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(1), int(1), int(5), int(5)}, []int{1, 1, 1, 5, 5})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []any{int(2), "foneour", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{2, 6})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []any{int(10), []any{}, []any{int(5)}, []any{int(9)}, int(9), int(9), []any{}, []any{int(9)}, int(9), []any{int(9)}, []any{}}, []int{10, 9, 9, 9})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []any{int(2), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(2), map[string]any{"six": int(6)}}, []int{2, 2})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []any{int(1), []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5)}, []any{int(5)}, []any{int(5)}, []any{}, []any{}}, []int{9})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []any{int(1), "one", []any{int(1), int(2), int(3)}, map[string]any{"six": int(6)}, int(5), map[string]any{"six": int(6)}, "one", []any{int(1), int(2), int(3)}}, []int{1, 5})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []any{int(1), int(2), int(4), "four", float64(5.5), int(6), "seven", float64(5.47111118517439), "8", float64(9.0), float64(9.0)}, []int{1, 2, 4, 6})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5)}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}}, []int{9, 9})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []any{int(1), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(1), int(4), int(4), int(4), int(4), int(4)}, []int{1, 4, 1, 4, 4, 4, 4, 4})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []any{[]any{int(8)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(8)}}, []int{1})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5)}, []int{5, 0, 5})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []any{int(1), map[string]any{"three": int(3)}, []any{int(5), int(4), int(5), int(5)}, []any{int(32), int(1), int(31), int(2), int(3), int(1)}, []any{int(5), int(4), int(5), int(5)}, []any{int(32), int(1), int(31), int(2), int(3), int(1)}, []any{int(5), int(4), int(5), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []any{int(1), []any{int(2), "3", int(2)}, []any{int(88), int(89)}, []any{int(5), int(7), int(6)}, []any{int(7), int(88), int(8)}, []any{int(88), int(89)}, []any{int(88), int(89)}, []any{int(5), int(7), int(6)}, []any{int(2), "3", int(2)}}, []int{1})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []any{int(1), int(2), "3", int(4), int(0), []any{}, map[string]any{}, int(1)}, []int{1, 2, 4, 0, 1})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", map[string]any{}, int(1), int(4)}, []int{1, 4, 1, 4})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []any{[]any{int(1), "2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(2), "b": int(2), "aa": int(3)}, []any{int(3), int(4)}, []any{int(5), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, int(8), []any{float64(-12.150421779464011), float64(26.154702412083537), float64(5.6)}, []any{int(5)}, []any{int(9)}, int(9), int(9), int(51), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9)}, []int{10, 8, 9, 9, 51, 9, 9})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []any{int(1), []any{int(2), int(4), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8", int(7)}, "9", int(7), "9", map[string]any{}, int(1)}, []int{1, 4, 7, 1})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []any{int(1), int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, "9", int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "four", float64(9.0), int(3)}, []int{1, 2, 3, 6, 3})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []any{[]any{}, []any{}, []any{int(6)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, []any{int(6)}, int(9), []any{int(6)}, []any{int(6)}, []any{int(6)}, []any{}}, []int{9})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []any{true, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, "bb", []any{int(5), int(6), "7"}, []any{int(5), int(6), "7"}, []any{}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []any{int(1), []any{int(2), int(4), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", "9", map[string]any{"5.992347830691955": "cLcCOaRd"}, int(1)}, []int{1, 4, 1})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []any{[]any{int(5), int(8), int(1), int(6), int(8)}, int(2), int(-1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6), int(8)}, []any{int(5), int(8), int(1), int(6), int(8)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}}, []int{2, -1, 1})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []any{[]any{"3", "33", int(4)}, []any{int(5), "six"}, []any{"8", "seven", "8"}, []any{"8", "seven", "8"}}, []int{})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []any{int(1), []any{int(4)}, []any{int(5)}}, []int{1})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []any{int(1), int(2), int(4), float64(5.6), []any{}, map[string]any{"64": true, "-39": false, "-34": false, "7": true, "-75": false, "10": true, "-46": true}, int(1), int(4)}, []int{1, 2, 4, 1, 4})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []any{int(1), []any{int(2)}, int(10), []any{int(2), "3"}, []any{int(-82), int(6)}, []any{int(-82), int(6)}, []any{int(2)}, []any{int(2)}, int(9)}, []int{1, 10, 9})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []any{[]any{}, []any{}, []any{int(5), int(5)}, []any{float64(-14.291974746911734), float64(78.78537654009631), float64(-64.85350532834121), float64(9.0), float64(2.1936660852041427), float64(4.38335732992138), float64(10.26739187055086), float64(46.39190795333232), float64(-64.85350532834121)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(5), int(5)}, []any{int(5), int(5)}, []any{int(5), int(5)}, []any{}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(5), int(5)}}, []int{9})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []any{int(1), int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, "9", int(-82), int(1)}, []int{1, 4, -82, 1})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []any{int(1), []any{int(5), int(5)}, int(10), int(9), []any{int(5), int(5)}, int(9)}, []int{1, 10, 9, 9})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []any{[]any{int(5), int(6)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []any{[]any{int(1), "2"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, int(1), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9", []any{int(5)}}, []int{1, 4, 1})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []any{int(1), []any{int(2), "cLcCOaRd"}, []any{int(8), int(5), int(-82), int(6), int(6)}, []any{int(4)}, []any{int(8), int(5), int(-82), int(6), int(6)}, []any{int(8), int(5), int(-82), int(6), int(6)}, []any{int(7), int(8)}, int(9), []any{int(2), "cLcCOaRd"}, int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(5), int(6)}, []any{int(5), int(6)}, []any{int(5), int(6)}, int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []any{int(10), []any{}, []any{int(5)}, []any{int(9), int(9)}, int(9), []any{}, []any{int(9), int(9)}, []any{false, false, false, true, true, true, false}, int(9), []any{int(9), int(9)}}, []int{10, 9, 9})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []any{int(10), []any{int(2), "33sixx", "3"}, int(10), []any{int(2), "33sixx", "3"}, []any{int(-82), int(4)}, []any{int(5), int(6)}, []any{int(7), int(2)}, []any{int(7), int(2)}, int(9), int(10)}, []int{10, 10, 9, 10})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []any{[]any{"5"}, []any{"5"}, int(7), []any{int(2), "3"}, int(7)}, []int{7, 7})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []any{[]any{}, []any{}, []any{true, true, true, true, false, true, true, true, true, true}, []any{int(6)}, []any{true, true, true, true, false, true, true, true, true, true}, []any{int(7), int(8)}, int(9), []any{int(6)}, []any{true, true, true, true, false, true, true, true, true, true}}, []int{9})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []any{int(1), []any{int(5), int(5), int(5)}, map[string]any{"three": int(3)}, []any{int(5), int(5), int(5)}, map[string]any{"-87.67350452877344": false, "26.154702412083537": true, "10.26739187055086": false}, []any{int(32), int(1), int(31), int(2), int(3), int(1)}, []any{int(5), int(5), int(5)}, []any{int(32), int(1), int(31), int(2), int(3), int(1)}, []any{int(5), int(5), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []any{[]any{true, true, false, false}, int(1), []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, int(1)}, []int{1, 8, 9, 9, 1})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []any{int(1), int(1), "3", int(4), float64(4.38335732992138), []any{}, map[string]any{}, int(1), float64(4.38335732992138)}, []int{1, 1, 4, 1})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []any{[]any{int(7), int(8), int(7), int(8)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(7), int(8), int(7), int(8)}, int(9), []any{int(7), int(8), int(7), int(8)}, []any{int(5), int(6)}, []any{int(2), "3"}}, []int{1, 9})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{"82": "JEXjp", "89": "33sixx", "52": "rHiG", "37": "seven", "81": "a", "-17": "yPnTiQSee", "9": "EM", "46": "gxqoouhnE", "-8": "AFlfnbQj", "58": ""}, map[string]any{}, map[string]any{"a": int(2), "b": int(2), "aa": int(3)}, []any{int(3), int(4)}, []any{int(5), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []any{int(1), []any{int(2), "3"}, "44", []any{"5", int(6)}, int(7), int(7)}, []int{1, 7, 7})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []any{[]any{"3", int(4)}, []any{"sixx", int(5), "six"}, []any{}, []any{"sixx", int(5), "six"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []any{"oe", int(2), int(1), "one", []any{int(1), int(3)}, map[string]any{"six": int(6)}}, []int{2, 1})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(10), []any{int(5), int(6)}}, []int{1, 10})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []any{int(1), []any{int(2), "3"}, []any{int(46)}, []any{int(5), int(6), int(5)}, []any{int(7), int(8)}}, []int{1})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []any{int(0), int(2), int(3), "four", float64(-56.438301600649005), float64(5.5), int(6), "8", float64(9.0)}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []any{true, false, nil, float64(1.3), int(5), int(-7), false, int(1), "33", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []any{[]any{int(4)}, []any{int(5), int(5)}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}}, []int{9})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []any{[]any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(5), int(8), int(6), int(5), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(7), int(8)}}, []int{9, 1})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []any{int(1), []any{int(2), "3", int(2)}, []any{int(88), int(-46)}, []any{int(5), int(6)}, []any{int(7), int(8)}, []any{int(88), int(-46)}, []any{int(88), int(-46)}, int(9), []any{int(2), "3", int(2)}}, []int{1, 9})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []any{int(1), []any{int(2), int(4), int(3), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", "9", map[string]any{"5.992347830691955": "cLcCOaRd", "-12.150421779464011": "cLRcCOaRd"}, int(1), []any{}}, []int{1, 4, 1})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []any{int(10), []any{}, []any{[]any{"gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"}, false, true, float64(9.0), false}, int(8), []any{float64(-12.150421779464011), float64(26.154702412083537), float64(5.6)}, []any{int(5)}, []any{int(9)}, int(9), int(9), int(6), []any{}, []any{int(9)}, int(9), []any{int(9)}, int(9), []any{float64(-12.150421779464011), float64(26.154702412083537), float64(5.6)}}, []int{10, 8, 9, 9, 6, 9, 9})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []any{true, false, nil, float64(1.3), nil, int(-7), int(0), int(6), "a", "b", []any{}, []any{float64(78.78537654009631)}, []any{"AfNJ", "N", "VAsp", "XpdkWQlEq", "yPnTiQSeeb", "T", "voJZE", "a", "yPnTiQSeeb", "chs"}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4), int(4)}, []any{int(5), int(6), "7"}, nil, []any{float64(78.78537654009631)}, false, "a"}, []int{-7, 0, 6})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []any{[]any{}, []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(7), int(8)}, int(9), []any{int(5)}, []any{int(7), int(7), int(8)}, []any{int(5)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []any{[]any{int(5), int(8), int(1), int(6)}, int(-75), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(0), int(1), int(1), []any{int(5), int(8), int(1), int(6)}}, []int{-75, 0, 0, 1, 1})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []any{false, false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5), int(-7)}, []int{5, -7, 0, 5, -7})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []any{[]any{"3", "33", int(4)}, []any{int(5)}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []any{[]any{"2"}, []any{"abc", "def"}, []any{"2"}}, []int{})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []any{[]any{int(2), "3"}, int(7), []any{int(2), "3"}, int(7)}, []int{7, 7})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []any{int(2), int(3), float64(5.5), int(6), "seven", float64(9.0), "four"}, []int{2, 3, 6})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(8), int(-34)}, []any{int(5)}, []any{}, int(-17), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9"}, []int{1, 4, -17})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []any{true, false, true, true, true, false, false}, []int{})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []any{[]any{"5", "5"}, []any{"5", "5"}, []any{"5", "5"}, int(7), []any{int(2), "3", "3"}}, []int{7})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []any{[]any{"3", int(4)}, []any{"XpdkWQlEq", int(5), "six"}, []any{}, []any{"XpdkWQlEq", int(5), "six"}, []any{"XpdkWQlEq", int(5), "six"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []any{int(1), []any{"33", int(2), "3"}, "4", []any{"33", int(2), "3"}, "five", []any{"5", int(6)}, []any{"33", int(2), "3"}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []any{int(1), []any{}, []any{}, int(8), []any{int(5), int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []any{"33", int(4), float64(5.6), []any{}, map[string]any{}, "yPnTiQSee", int(8), int(4)}, []int{4, 8, 4})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []any{int(3), int(0), int(2), int(3), "four", float64(5.5), int(6), "seven", "four", int(3), int(6)}, []int{3, 0, 2, 3, 6, 3, 6})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []any{int(2), int(1), []any{int(2), int(3)}, int(4), []any{int(-17), int(5)}, int(1), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9", []any{int(-17), int(5)}}, []int{2, 1, 4, 1})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []any{int(1), []any{int(2), "3"}, []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, int(1), int(9)}, []int{1, 1, 9})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []any{int(1), []any{int(4), int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(-6), int(1), int(88), int(9)}, []int{1, -6, 1, 88, 9})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []any{[]any{"2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"2"}, []any{"eightabc", "def"}}, []int{})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []any{[]any{}, []any{}, []any{int(5), int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, int(9), int(9), []any{int(5), int(5)}, []any{int(5), int(5)}, []any{int(5), int(5)}}, []int{9, 9})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []any{int(1), []any{int(2), "3"}, "4", []any{"5", int(6)}, int(64), []any{int(2), "3"}, int(7)}, []int{1, 64, 7})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []any{int(-85), []any{int(7), int(8), int(8)}, int(1), []any{}, []any{}, []any{int(7), int(8), int(8)}, int(7), []any{}}, []int{-85, 1, 7})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []any{int(1), "33", int(4), float64(5.6), []any{}, map[string]any{}, int(1), int(4), int(4), int(4), int(4), int(4), []any{}}, []int{1, 4, 1, 4, 4, 4, 4, 4})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []any{[]any{}, int(8), []any{}, []any{int(7), int(8)}, int(9), int(10), []any{}, []any{}, []any{}}, []int{8, 9, 10})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []any{int(1), []any{}, []any{int(4)}, []any{int(7), int(5), int(6)}, []any{}, []any{int(7), int(8)}, int(9), []any{int(7), int(5), int(6)}, []any{int(7), int(5), int(6)}}, []int{1, 9})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []any{int(1), []any{"3"}, []any{int(4)}, []any{int(7), int(5), int(6)}, []any{int(7), int(8)}, int(-34), []any{int(7), int(5), int(6)}, []any{int(7), int(5), int(6)}}, []int{1, -34})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []any{"foneour", float64(5.5), int(6), "seven", "8", float64(9.0), float64(9.0)}, []int{6})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []any{[]any{}, []any{"abc", "def"}, []any{}}, []int{})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []any{[]any{int(4)}, []any{int(5)}, int(9), []any{int(4)}, []any{int(4)}, []any{int(7), int(8)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []any{[]any{int(7), int(8), int(7), int(8)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(7), int(8), int(7), int(8)}, int(9), []any{int(7), int(8), int(7), int(8)}, []any{int(5), int(6)}, []any{int(2), "3"}, []any{int(7), int(8), int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []any{int(1), []any{int(4)}, int(9), []any{}, int(9), []any{}, int(9)}, []int{1, 9, 9, 9})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []any{int(1), []any{int(2), "3"}, []any{int(8)}, int(2), []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 2, 9})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []any{[]any{int(5), int(8), int(1), int(6)}, int(2), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}, []any{int(2), "3"}}, []int{2, 0, 1})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []any{int(1), int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, int(0), []any{}, int(1), []any{int(7), "8"}, map[string]any{}, "9rHiG", "9"}, []int{1, 1, 4, 0, 1})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []any{int(1), int(3), int(3), "8", float64(5.5), "seven", "8", float64(9.0), float64(5.5), float64(9.0)}, []int{1, 3, 3})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []any{[]any{int(5), int(8), int(1), int(6)}, int(-75), int(0), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6)}, []any{int(5), int(8), int(1), int(6)}, []any{int(7), int(8)}, int(0), int(1), int(1), int(1), []any{int(5), int(8), int(1), int(6)}}, []int{-75, 0, 0, 1, 1, 1})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []any{[]any{int(4), int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(9), []any{int(4), int(4)}, []any{int(4), int(4)}, []any{int(7), int(8)}, []any{int(4), int(4)}, []any{int(5)}}, []int{9})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []any{int(1), []any{int(4)}, []any{int(5)}, []any{int(7), int(8), int(8)}, []any{int(5)}}, []int{1})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{"-70.36440522028158": "4", "5.5": "JGIGeY"}, int(1)}, []int{1, 2, 4, 1})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []any{int(1), []any{int(2), "3"}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(6), int(8), int(6), int(5), int(6), int(5)}, []any{int(7), int(8)}, int(9), int(1)}, []int{1, 9, 1})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []any{[]any{}, int(88), []any{}, []any{int(5)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(8), int(8)}, int(9), int(9), []any{int(5)}, []any{int(8), int(8)}, []any{int(8), int(8)}, []any{int(5)}, []any{}, int(9)}, []int{88, 9, 9, 9})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []any{int(1), []any{int(2), "3"}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(4)}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(8), int(5), int(8), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(2), "3"}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []any{int(1), int(2), "88KGNzr", int(4), int(0), []any{}, map[string]any{}, int(1)}, []int{1, 2, 4, 0, 1})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []any{[]any{"2"}, []any{"3", []any{int(4), "5"}}, []any{"2"}, []any{"abc", "de", "def"}}, []int{})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []any{[]any{int(4), int(4)}, int(1), []any{int(4), int(4)}, []any{int(5)}, int(10), int(9), int(1), []any{int(5)}, int(10)}, []int{1, 10, 9, 1, 10})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []any{[]any{}, []any{}, []any{false, true, true, true, false, true, true, true, true}, []any{int(7), int(8)}, []any{false, true, true, true, false, true, true, true, true}, int(9), []any{int(6)}, []any{false, true, true, true, false, true, true, true, true}}, []int{9})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []any{int(1), []any{int(4)}, []any{int(7), int(8), int(8)}, int(8), int(1)}, []int{1, 8, 1})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []any{int(1), int(-8), []any{int(7), int(88), "8r"}, int(4), []any{int(7), int(88), "8r"}, []any{}, []any{int(7), int(88), "8r"}, map[string]any{}, int(31), int(0), "9"}, []int{1, -8, 4, 31, 0})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []any{[]any{int(5), int(8), int(1), int(6), int(5)}, int(98), int(2), []any{int(4)}, []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(8), int(1), int(6), int(5)}, []any{int(5), int(8), int(1), int(6), int(5)}, []any{int(7), int(8)}, int(1), []any{int(5), int(8), int(1), int(6), int(5)}}, []int{98, 2, 1})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []any{[]any{int(4), "six", int(5), "six"}, []any{int(1), "2"}, []any{int(4), "six", int(5), "six"}, []any{}, []any{"3", int(4)}, []any{int(4), "six", int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(4), "six", int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []any{int(1), []any{int(4)}, []any{int(7), int(8), int(8)}, int(8), int(1), []any{int(4)}, []any{int(4)}}, []int{1, 8, 1})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []any{int(1), int(2), int(3), float64(5.5), int(6), "seven", "8", float64(9.0), int(1)}, []int{1, 2, 3, 6, 1})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []any{int(1), []any{int(4)}, []any{int(5), int(5)}, []any{int(7), int(8)}, int(-1), []any{int(7), int(8)}}, []int{1, -1})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(7), "ilLfRiWjv8", "8"}, []any{int(8), int(-34)}, []any{int(5)}, []any{}, int(-17), []any{int(7), "ilLfRiWjv8", "8"}, map[string]any{}, "9rHiG", "9"}, []int{1, 4, -17})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []any{false, false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", int(51), []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, map[string]any{"twPZYf": int(78), "oe": int(-17), "VAsp": int(43), "bb": int(54), "BuNS": int(0), "PjdhPI": int(-34), "p": int(-91), "Zineqra": int(7)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5), int(-7)}, []int{5, -7, 0, 51, 5, -7})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []any{int(1), []any{int(2), "3", int(2)}, []any{int(88), int(89)}, []any{int(5), int(6)}, []any{int(7), int(8)}, []any{int(88), int(89)}, []any{int(88), int(89)}, int(9), []any{int(2), "3", int(2)}, []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []any{[]any{"2"}, []any{"2"}, []any{"3", []any{int(4), "5"}}, []any{}, []any{"abc", "def"}, []any{"2"}}, []int{})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []any{int(1), []any{int(2), int(4), int(3), int(3)}, int(4), []any{int(5)}, []any{}, []any{int(7), "8"}, "9", map[string]any{"5.992347830691955": "cLcCOaRd", "-12.150421779464011": "cLRcCOaRd"}, int(1), []any{}, []any{int(2), int(4), int(3), int(3)}}, []int{1, 4, 1})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []any{int(1), int(-8), []any{int(2), int(3)}, int(37), int(4), []any{int(5)}, []any{int(7), "8r"}, []any{}, []any{int(7), "8r"}, map[string]any{}, int(0), "9"}, []int{1, -8, 37, 4, 0})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []any{int(1), "2", map[string]any{"six": int(-1)}, map[string]any{"78.78537654009631": false, "56.1614380073037": false, "-56.438301600649005": false}, []any{int(1), int(2), int(3)}, "rjpWKmrF", []any{int(4), int(5), int(4)}, map[string]any{"six": int(-1)}, map[string]any{"six": int(-1)}}, []int{1})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []any{int(1), []any{}, []any{}, int(8), int(8), int(49), int(9), []any{"", false}, []any{int(8)}, []any{int(8)}, []any{int(8)}}, []int{1, 8, 8, 49, 9})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []any{int(-46), int(2), int(1), "one", map[string]any{"six": int(6)}}, []int{-46, 2, 1})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []any{int(1), map[string]any{"three": int(3)}, []any{int(4), int(5), int(5)}, []any{int(1), int(31), int(2), int(3)}, []any{int(4), int(5), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", "b", []any{float64(-77.73982610929997), float64(38.97150492748381), float64(5.5), float64(-60.70727279859112)}, float64(2.160209422392441), []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(3)}, int(-8), []any{int(3), int(4)}, []any{int(5), "7"}, int(5)}, []int{5, -7, 0, -8, 5})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []any{[]any{int(8), int(1), int(6)}, int(2), int(-1), []any{int(2), "3"}, []any{int(4)}, []any{int(8), int(1), int(6)}, []any{int(8), int(1), int(6)}, []any{int(7), int(8)}, int(1), []any{int(7), int(8)}}, []int{2, -1, 1})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []any{int(0), int(2), int(3), float64(5.5), int(6), "seven", "sveven", "88", "four"}, []int{0, 2, 3, 6})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []any{[]any{int(4)}, []any{int(7), int(8), int(8)}, int(8), int(1)}, []int{8, 1})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []any{[]any{int(5), int(6), int(5), int(5), int(5)}, int(8), []any{int(5), int(6), int(5), int(5), int(5)}, []any{int(5), int(6), int(5), int(5), int(5)}, []any{int(5), int(6), int(5), int(5), int(5)}}, []int{8})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []any{false, false, nil, float64(1.3), map[string]any{"-8": int(-33), "31": int(2), "2": int(-85)}, int(5), []any{int(5), "7"}, int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5)}, []int{5, 0, 5})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []any{[]any{int(4)}, []any{int(5)}, []any{int(7), int(8)}, int(8), int(8)}, []int{8, 8})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []any{int(1), []any{}, int(8), []any{}, []any{int(7), int(8)}, int(9), int(9), []any{}, []any{}, []any{int(7), int(8)}, int(10), []any{}}, []int{1, 8, 9, 9, 10})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []any{[]any{}, []any{}, []any{int(4)}, []any{float64(-14.291974746911734), float64(78.78537654009631), float64(-64.85350532834121), float64(9.0), float64(2.1936660852041427), float64(4.38335732992138), float64(10.26739187055086), float64(46.39190795333232), float64(-64.85350532834121)}, []any{true, true, true, true, false, true, true, true, true}, []any{int(3), int(-82), int(4), int(-7), int(-85)}, []any{int(7), int(8)}, int(9), []any{int(4)}, []any{int(4)}, []any{int(4)}, []any{}, []any{}}, []int{9})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []any{int(1), int(-8), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{int(7), "8r"}, map[string]any{}, int(0), "9"}, []int{1, -8, 4, 0})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []any{int(1), []any{}, []any{}, int(8), []any{int(5)}, []any{int(8)}, int(9), int(9), []any{}, []any{int(8)}, []any{int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []any{[]any{}, int(1), []any{int(3), int(8), int(4)}, []any{int(3), int(8), int(4)}, []any{}, []any{int(3), int(8), int(4)}, []any{int(7)}, int(9), []any{int(7)}}, []int{1, 9})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []any{false, false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), true, "a", "b", []any{}, []any{}, map[string]any{"82": "JEXjp", "89": "33sixx", "52": "rHiG", "37": "seven", "81": "a", "-17": "yPnTiQSee", "9": "EM", "46": "gxqoouhnE", "-8": "AFlfnbQj", "58": ""}, map[string]any{}, map[string]any{"a": int(2), "b": int(2), "aa": int(3)}, []any{int(3), int(4)}, []any{int(5), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []any{int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(5), int(6), int(6)}, []any{int(7), int(8)}, int(9), int(1), []any{int(4)}, []any{int(7), int(8)}}, []int{1, 9, 1})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []any{[]any{int(1), "2"}, []any{"3", "JGIGeY3", "33", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []any{[]any{}, int(1), []any{int(3), int(8), int(4)}, []any{}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []any{int(1), int(-8), int(4), []any{int(7)}, []any{int(7)}, []any{}, []any{int(7)}, int(31), int(0), "9", []any{int(7)}, int(4)}, []int{1, -8, 4, 31, 0, 4})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []any{true, false, nil, float64(1.3), int(5), int(-7), int(1), "a", "b", []any{int(10), map[string]any{}, false, int(6), int(-86), float64(2.1936660852041427), true, "six", "gRH"}, []any{}, map[string]any{}, []any{int(3), int(4)}, nil, []any{int(5), int(6), "7"}, []any{}, []any{}}, []int{5, -7, 1})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []any{int(6), int(2), []any{int(33), int(1), int(3)}, int(1), "one", []any{int(33), int(1), int(3)}, map[string]any{"six": int(6)}, "one"}, []int{6, 2, 1})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []any{int(1), []any{int(2), int(3)}, int(4), []any{int(5)}, []any{}, int(4), []any{int(7), "8"}, "two", map[string]any{}, int(1)}, []int{1, 4, 4, 1})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []any{int(1), int(2), int(4), "four", float64(5.5), int(7), "8", float64(9.0)}, []int{1, 2, 4, 7})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []any{[]any{int(8)}, int(1), []any{int(2), "3"}, []any{int(4)}, []any{int(8)}, []any{int(8)}}, []int{1})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []any{int(1), int(-8), int(4), []any{int(7)}, []any{[]any{int(-96), float64(-56.012823445328074), "kWifGJ", []any{true, false, false, true}}, "ZAzrtCG", float64(10.705168450500778)}, []any{int(7)}, []any{}, []any{int(7)}, int(31), int(0), "9", []any{int(7)}, int(4)}, []int{1, -8, 4, 31, 0, 4})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []any{int(2), []any{int(2), "3", int(2)}, []any{int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{2, 9})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []any{int(1), []any{}, int(8), []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{"", false}, []any{int(7), int(8)}, []any{int(7), int(8)}}, []int{1, 8, 9, 9})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []any{int(0), int(89), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), int(2), int(2)}, []int{0, 89, 2, 3, 6, 2, 2})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "four", float64(9.0), int(3), int(2)}, []int{1, 2, 3, 6, 3, 2})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []any{int(1), []any{int(2), int(2), "3"}, []any{"5", int(6)}, int(7), []any{int(2), int(2), "3"}, int(1)}, []int{1, 7, 1})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []any{false, false, int(-6), false, nil, float64(1.3), int(5), []any{int(5), "7"}, int(-7), int(0), "a", int(51), []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, map[string]any{"twPZYf": int(78), "oe": int(-17), "VAsp": int(43), "bb": int(54), "BuNS": int(0), "PjdhPI": int(-34), "p": int(-91), "Zineqra": int(7)}, []any{int(5), "7"}, []any{int(5), "7"}, int(5), int(-7)}, []int{-6, 5, -7, 0, 51, 5, -7})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []any{true, false, int(1), float64(1.0), "1", []any{int(1)}, map[string]any{"1": int(1)}, nil}, []int{1})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []any{nil}, []int{})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []any{int(1), int(2), int(3), true, false}, []int{1, 2, 3})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []any{int(0), float64(0.0), "0", false}, []int{0})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []any{int(3), int(3), int(3), int(3), int(3), int(3), int(3), int(3), int(3), int(3)}, []int{3, 3, 3, 3, 3, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []any{int(1), int(2), int(3), nil, int(4), int(5), nil, int(6)}, []int{1, 2, 3, 4, 5, 6})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []any{map[string]any{}, []any{}, ""}, []int{})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []any{nil, true, false, "", map[string]any{}, []any{}, "", []any{}}, []int{})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []any{float64(1.23), "1", int(18), int(15), int(83)}, []int{18, 15, 83})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 601, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{}}, []int{})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, []any{}}, []int{1, 2, 4})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []any{int(1), []any{int(2), "3"}, []any{int(9), int(4)}, []any{int(9), int(4)}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{1})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0)}, []int{2, 3, 5})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0), "four"}, []int{2, 3, 5})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []any{int(1), "2", map[string]any{}, map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{1})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6", "e": int(4)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []any{int(61), []any{int(1), "3"}, "4", []any{"5", int(6)}, int(7)}, []int{61, 7})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []any{true, false, nil, float64(0.7145384384689315), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []any{int(61), []any{"3"}, []any{"3"}, "4", []any{int(6)}, int(7)}, []int{61, 7})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []any{int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, map[string]any{}, "9"}, []int{15, 4})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []any{true, false, true, true, false, true, true, false, true, false}, []int{})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", float64(9.0)}, []int{1, 2, 3, 6})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []any{int(1), map[string]any{}, map[string]any{"": int(8), "HGqT": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []any{map[string]any{"one": int(1), "two": "2", "2": int(6)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(6), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}, "2"}, []int{1})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []any{true, false, true, true, true, false, true, true, false, true, false}, []int{})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"three": []any{int(3), int(1), "ffour"}, "5": []any{int(3), int(1), "ffour"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{0})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"two": "2"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5)}, map[string]any{"five": int(5)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []any{int(1), map[string]any{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}, []any{int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []any{[]any{int(1), int(3)}, "2", map[string]any{}, []any{int(4), int(5)}}, []int{})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, float64(5.6)}, []int{1, 2, 4})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []any{int(1), []any{int(2), "3"}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, false}, []int{5, -7, 0})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 650, []any{int(1), []any{int(2), "3"}, []any{int(9), int(4)}, []any{int(9), int(4)}, []any{int(5)}, []any{int(5)}, []any{int(7), int(8)}, int(9)}, []int{1, 9})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 651, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4, 61})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, true, []any{}}, []int{1, 2, 4})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, map[string]any{"5.6": float64(37.306238284726476), "35.50077440707028": float64(0.7145384384689315), "9.0": float64(77.33841772040307)}, nil}, []int{5, -7, 0})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []any{true, false, true, true, false, true, true, false, true, false, false}, []int{})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []any{true, true, false, true, true, false, true, true, false, true, false}, []int{})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []any{true, false, nil, float64(0.7145384384689315), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(6), "7"}, []any{int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []any{map[string]any{"three": []any{int(3)}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []any{int(2), int(3), "four", float64(5.5), float64(8.103551238465293), int(5), "seven", "8", float64(9.0), float64(9.0), "four"}, []int{2, 3, 5})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, map[string]any{}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"three": []any{int(3), int(1), "ffour"}, "5": []any{int(3), int(1), "ffour"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []any{[]any{"3"}, int(1), []any{"3"}, "cusZwMFvpu", []any{"5", int(6)}, int(7)}, []int{1, 7})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []any{map[string]any{"EWGKODI": true, "3": false, "fd": false, "cwhDbmHbxo": false, "pZrsjm": false, "bdef": true}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(5)}, []int{2, 3, 5, 5})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []any{int(2), int(3), "four", float64(5.5), int(3), "seven", "8", float64(9.0), float64(9.0)}, []int{2, 3, 3})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []any{int(1), map[string]any{}, map[string]any{"": int(8), "HGqT": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88)}, []any{int(1), int(2), int(3)}, []any{int(5)}, map[string]any{"six": int(6)}, []any{int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{"-43": int(81), "20": int(9), "2": int(-45), "-87": true}, "2"}, []int{1})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []any{false, nil, float64(1.3), int(5), int(-7), int(0), float64(1.050449309718769), "a", "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{"-58": "three"}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4, 61})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []any{int(1), int(2), int(3), "four", float64(5.5), "seven", float64(9.0), "four"}, []int{1, 2, 3})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}}, []int{1})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{"-58": "three"}, true, false, map[string]any{"-58": "three"}}, []int{0, 2, 4, 61})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "62"}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "62"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}}, []int{0})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}}, []int{})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{}, map[string]any{"five": int(5), "six": "7"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []any{int(1), int(2), "3", int(4), float64(5.6), int(-77), []any{}, map[string]any{}, true, false, float64(5.6)}, []int{1, 2, 4, -77})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []any{int(2), int(3), "four", float64(5.5), float64(8.103551238465293), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(2)}, []int{2, 3, 5, 2})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}, map[string]any{"five": "66", "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []any{int(1), "2", map[string]any{"35.50077440707028": false, "-15.842422215662566": true, "35.28128866609691": false, "48.26663824348839": false, "37.306238284726476": false, "8.103551238465293": false, "71.56718429097134": false, "5.6": false}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}}, []int{1})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []any{int(1), map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6), "sthree": int(6)}, map[string]any{"six": int(6), "sthree": int(6)}, map[string]any{"-43": int(81), "20": int(9), "2": int(-45), "-87": true}, "2"}, []int{1})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{1, 29})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []any{int(0), "2", map[string]any{}, map[string]any{"5": false}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{0})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []any{true, false, true, true, false, true, true, false, true, false, true}, []int{})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []any{map[string]any{"one": int(1)}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"seven": "7", "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}, "2"}, []int{0})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", float64(9.0), float64(9.0), "four", int(5), float64(5.5), int(5)}, []int{2, 3, 5, 5, 5})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(-84), int(49), int(4)}, []any{}}, []int{})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []any{map[string]any{"one": int(1), "two": "22"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5)}, map[string]any{"five": int(5)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(49), int(4)}, []any{}}, []int{})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []any{int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, "9", []any{}, []any{}}, []int{15, 4})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(4), int(5)}}, []int{1, 29})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []any{int(61), []any{int(1), "3"}, "4", []any{"5", int(6)}, int(6)}, []int{61, 6})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "2", "9": "ZFWxOITt"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "2", "9": "ZFWxOITt"}}, []int{})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 700, []any{int(1), []any{int(2), "3"}, []any{int(9), int(4)}, []any{int(9), int(4)}, []any{int(5)}, []any{int(5)}, []any{int(7), int(8)}, int(9), int(9), []any{int(9), int(4)}}, []int{1, 9, 9})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 701, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []any{"2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "wsYK", int(0)}, []int{0})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []any{int(61), int(62), []any{"3"}, []any{"3"}, "4", []any{int(6)}, int(7)}, []int{61, 62, 7})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}}, []int{1, 29})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3)}}, []int{0})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []any{int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{int(7), "8"}, "9", []any{}, []any{}, []any{}}, []int{15, 4})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []any{int(2), int(3), "four", float64(8.103551238465293), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(2)}, []int{2, 3, 5, 2})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}, "2", "2", []any{int(1), int(2), int(3)}}, []int{1})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "77"}, int(0)}, []int{5, -7, 0, 0})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []any{true, false, true, true, true, false, true, false, true, true}, []int{})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{}, int(29), true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4, 61, 29})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []any{int(1), int(2), int(3), int(88), "four", float64(5.5), int(6), "seven", "8", float64(9.0)}, []int{1, 2, 3, 88, 6})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(5.6), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{"cgvOtL": int(94), "NK": int(38), "": int(93), "gRqSI": int(4)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []any{[]any{int(2), "3"}, int(7), "KrbucqKYo", []any{"5", int(6)}, int(7)}, []int{7, 7})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []any{[]any{int(2), "3"}, int(7), "KrbucqKYo", []any{"5", int(6)}, int(7), int(7)}, []int{7, 7, 7})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []any{int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{}, []any{"8"}, "9", []any{}, []any{int(-52), int(39), int(-77), int(-85), int(-31), int(-73), int(-27)}, []any{}}, []int{15, 4})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(-84), int(49), int(4)}, []any{}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []any{int(20), int(1), []any{int(2), "3"}, []any{int(9), int(4)}, []any{int(9), int(4)}, []any{}, []any{}, []any{int(7), int(8)}, int(9), int(9), []any{int(7), int(8)}}, []int{20, 1, 9, 9})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []any{true, false, true, true, false, true, false, true, false, false, true}, []int{})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4, 61})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []any{true, false, true, true, true, false, true, false, true, false, true}, []int{})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []any{int(0), false, "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 4, 61})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}}, []int{})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}}, []int{0})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"two": "2"}, map[string]any{"five": int(5)}, map[string]any{}, map[string]any{"five": int(5)}}, []int{})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5", "3": "VcusZwMFvpuf"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(15), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []any{false, nil, int(5), int(-6), int(0), "a", "b", map[string]any{}, map[string]any{"b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, map[string]any{"5.6": float64(37.306238284726476), "35.50077440707028": float64(0.7145384384689315), "9.0": float64(77.33841772040307)}, nil}, []int{5, -6, 0})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []any{int(1), []any{int(5), int(6)}, []any{}, map[string]any{}, "9"}, []int{1})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5)}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": int(5)}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []any{[]any{int(1), "2"}, []any{int(5), "six"}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(49), int(4)}, []any{}}, []int{})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []any{int(61), []any{int(1), "3"}, "4", []any{"5", int(6)}, int(7), []any{"5", int(6)}}, []int{61, 7})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []any{"2", map[string]any{}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []any{int(1), []any{int(2), "3"}, []any{int(5), int(6)}, []any{int(7), int(8)}, int(9), []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []any{map[string]any{}, map[string]any{"five": int(5), "six": "7"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(32), int(4)}, []any{int(3), int(32), int(4)}, []any{int(5), int(6), "7"}, map[string]any{"5.6": float64(37.306238284726476), "35.50077440707028": float64(0.7145384384689315), "9.0": float64(77.33841772040307)}, nil}, []int{5, -7, 0})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []any{int(2), int(3), "four", float64(5.5), float64(8.103551238465293), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(2), "four"}, []int{2, 3, 5, 2})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []any{true, false, nil, int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"two": "2"}, map[string]any{"five": int(5)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "77"}, int(0)}, []int{5, -7, 0, 0})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, []any{[]any{int(2), "3"}, int(7), "cgvOtL", []any{"5", int(6)}, int(7)}, []int{7, 7})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 751, []any{map[string]any{}, int(1), map[string]any{}, map[string]any{"": int(8), "HGqT": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []any{false, false, nil, float64(0.7145384384689315), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(6), "7"}, []any{int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(64), int(31), int(-57), int(6), int(20)}, []any{int(15), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []any{int(1), []any{float64(5.6), float64(-91.64995486742458), float64(36.87380586293398), float64(-39.73466216049497), float64(-97.4543891854423), float64(-34.863898336778206), float64(77.9888126831583), float64(1.3)}, int(2), "3", float64(5.6), []any{}, map[string]any{}, true, true, []any{float64(-63.32672563437423), "one"}, []any{}, []any{}}, []int{1, 2})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []any{map[string]any{"9": []any{int(3)}}, map[string]any{"one": int(1)}, map[string]any{"9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"seven": "7", "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []any{int(-1), "2", map[string]any{}, map[string]any{"a": int(20)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{-1})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []any{false, nil, int(5), int(-6), int(0), "a", "b", map[string]any{"59.31892072989703": "vbiLqOQgc", "0.7145384384689315": "cDHYdLb", "18.49102083179814": "VcusZwMFvpuf", "-63.32672563437423": "9"}, map[string]any{"b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, map[string]any{"5.6": float64(37.306238284726476), "35.50077440707028": float64(0.7145384384689315), "9.0": float64(77.33841772040307)}, nil}, []int{5, -6, 0})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []any{true, false, true, true, false, true, true, false, true, false, true, true}, []int{})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), int(3)}, []int{1, 2, 3, 6, 3})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []any{int(1), "2", map[string]any{}, map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"two": "2"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []any{true, true, true, false, true, true, false, true, false, true, true}, []int{})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}}, []int{})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{}, "2"}, []int{1})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []any{int(1), map[string]any{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}, []any{int(2), int(3)}, map[string]any{"six": int(1)}, map[string]any{"six": int(1)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []any{map[string]any{"three": []any{int(3)}}, map[string]any{}, map[string]any{"five": int(5), "six": "6", "ffoursix": false}, map[string]any{"five": int(5), "six": "6", "ffoursix": false}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []any{[]any{int(1), "2"}, []any{"3", int(4), int(4)}, []any{int(5), "six"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []any{int(1), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, float64(5.6)}, []int{1, 4})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []any{int(2), int(3), "four", float64(5.5), float64(8.103551238465293), int(4), "seven", "8", float64(9.0), "four"}, []int{2, 3, 4})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []any{int(-1), "2", map[string]any{}, map[string]any{"a": int(20)}, int(-57), []any{int(1), int(2), int(3)}, []any{int(4), int(5)}}, []int{-1, -57})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(-77), int(-77)}, []any{int(4), int(-77), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(49), int(4)}, []any{}, []any{int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{"3", int(4)}, []any{int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []any{int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, int(29), true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, false}, []int{2, 4, 29})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []any{int(1), "five", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{"-43": int(81), "20": int(9), "2": int(-45), "-87": true}, "2"}, []int{1})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []any{int(0), "2", "22", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(-77), int(-77)}, []any{int(4), int(-77), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []any{[]any{int(1), int(3)}, "M2", map[string]any{}, []any{int(4), int(5)}}, []int{})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []any{int(15), int(4), []any{}, []any{int(7), "8"}, map[string]any{}, "9"}, []int{15, 4})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []any{int(1), int(2), "3", int(4), float64(5.6), int(-77), []any{}, map[string]any{}, true, false, float64(5.6), int(4)}, []int{1, 2, 4, -77, 4})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []any{"2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "wsYK"}, []int{})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}}, []int{1})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "62"}, map[string]any{"83.22791903415117": float64(-63.32672563437423), "86.22528389061216": []any{float64(-26.363205548902727)}, "18.49102083179814": []any{}, "-51.84107482467499": false, "12.372679952362972": int(49)}}, []int{})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", int(6)}, int(7), []any{"5", int(6)}}, []int{1, 7})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []any{true, false, true, true, false, true, false, true, false, false, true, false}, []int{})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []any{int(1), "2", map[string]any{}, map[string]any{"six": int(6)}, map[string]any{}, "2"}, []int{1})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", int(6), "5"}, []any{"5", int(6), "5"}, int(7), []any{"5", int(6), "5"}}, []int{1, 7})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "77", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "77", "eight": int(8)}, map[string]any{"seven": "77", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []any{[]any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{int(-84), int(-31), int(49), int(4)}, []any{}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "KrbucqKYo2", map[string]any{}, "2"}, []int{1})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []any{int(1), []any{float64(5.6), float64(-91.64995486742458), float64(36.87380586293398), float64(-39.73466216049497), float64(-97.4543891854423), float64(-34.863898336778206), float64(77.9888126831583), float64(1.3)}, int(2), "3", float64(5.6), []any{}, map[string]any{}, true, true, []any{float64(-63.32672563437423), "one"}, []any{}}, []int{1, 2})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"five": int(5), "six": ""}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(2), "four"}, "thrree": []any{int(2), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"three": []any{int(2), "four"}, "thrree": []any{int(2), "four"}}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"three": []any{int(3), int(1), "ffour"}, "5": []any{int(3), int(1), "ffour"}}, map[string]any{"eighEWGKODIt": int(62), "UgeMtOIu": int(84), "H": int(2), "yuCTQ": int(-52), "KXZN": int(62), "vbiLqOQgc": int(6), "SIPe": int(73), "a": int(21), "7": int(17)}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 801, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "77", "eight": int(-27)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "77", "eight": int(-27)}, map[string]any{"seven": "77", "eight": int(-27)}}, []int{})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", float64(9.0), "four", int(5), float64(5.5), int(5)}, []int{2, 3, 5, 5, 5})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(7)}, map[string]any{}, map[string]any{"five": "66", "six": "6"}, map[string]any{"seven": "7", "eight": int(7)}, map[string]any{"seven": "7", "eight": int(7)}, map[string]any{"seven": "7", "eight": int(7)}}, []int{})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []any{int(1), "2", map[string]any{"abc": float64(-27.569606066450092)}, map[string]any{"six": int(6)}, int(2), "2"}, []int{1, 2})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []any{int(1), int(2), int(3), int(88), "four", float64(5.5), int(6), "seven", "8", float64(9.0), "seven"}, []int{1, 2, 3, 88, 6})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []any{false, true, false, true, true, false, true, true, false, true, false, true}, []int{})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}, map[string]any{"five": int(5), "six": "6", "9": int(-7), "2": int(-31)}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []any{int(2), int(3), "four", float64(9.88644526278784), int(5), "seven", "8", float64(9.0), float64(9.0), "four"}, []int{2, 3, 5})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []any{true, true, true, false, true, true, false, true, false, true, true, true}, []int{})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []any{float64(5.6), int(2), int(3), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(5), int(3)}, []int{2, 3, 5, 5, 3})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []any{"2", map[string]any{}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "22", map[string]any{"six": int(6)}, int(1)}, []int{1, 29, 1})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []any{int(1), []any{int(2), int(3)}, "2", map[string]any{}, map[string]any{}, []any{int(2), int(3)}, []any{int(4), int(5)}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []any{"a", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{"-43": int(81), "20": int(9), "2": int(-45), "-87": true}, "2", map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []any{map[string]any{"one": int(1)}, map[string]any{"one": int(1)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "62"}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []any{int(0), "2", "22", map[string]any{}, []any{int(1), int(2), int(2), int(3)}, []any{int(1), int(2), int(2), int(3)}, []any{int(4), int(-77), int(-77)}, []any{int(4), int(-77), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{int(-84), int(-84), int(49), int(4)}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(-84), int(49), int(4)}, []any{}}, []int{})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []any{int(1), []any{int(2), "3"}, []any{int(5), int(6)}, int(9), []any{int(7), int(8)}}, []int{1, 9})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}, map[string]any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(15), int(81), false}}, []int{})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []any{[]any{int(1), int(3)}, "three", map[string]any{}, []any{int(4), int(5)}}, []int{})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []any{true, false, nil, float64(0.7145384384689315), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []any{[]any{false, "3", int(9), int(6), true, true, float64(-15.842422215662566), int(79)}, []any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{int(-84), int(-84), int(49), int(4)}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(-84), int(49), int(4)}, []any{}}, []int{})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []any{int(-1), "2", map[string]any{}, map[string]any{"a": int(20)}, int(-57), []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"a": int(20)}}, []int{-1, -57})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []any{int(20), int(1), []any{int(2), "3"}, []any{int(9), int(3)}, []any{int(9), int(3)}, []any{int(9), int(3)}, []any{}, []any{}, []any{int(7), int(8), int(7)}, int(9), int(9), []any{int(7), int(8), int(7)}}, []int{20, 1, 9, 9})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []any{float64(75.4577532294401)}, []int{})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []any{int(1), []any{int(2), "3"}, []any{int(5), int(6)}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []any{false, nil, float64(1.3), int(5), int(-7), int(0), "b", map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, map[string]any{}, []any{}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}, map[string]any{"three": int(3)}}, []int{1, 29})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(1), "2"}}, []int{})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []any{int(2), "eighEWGKODIt", int(3), "four", float64(5.5), int(5), float64(35.50077440707028), "seven", "8", float64(9.0), float64(9.0), "four", int(5)}, []int{2, 3, 5, 5})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []any{int(0), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{"-58": "three"}, true, false, map[string]any{"-58": "three"}}, []int{0, 4, 61})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []any{int(1), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{}, "2", map[string]any{}, "2", []any{int(4), int(5)}}, []int{1})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{}, map[string]any{"five": int(5), "six": "7"}, map[string]any{"anNy": false, "L": true, "GNjA": false, "six": true, "one": false, "bBHMqFdc": true}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []any{int(1), []any{int(2), int(3)}, map[string]any{}, map[string]any{}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []any{int(61), []any{int(1), "3"}, "4", []any{"5", int(6), "5"}, int(7), []any{"5", int(6), "5"}}, []int{61, 7})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []any{true, false, nil, float64(0.7145384384689315), int(5), float64(0.643208239507049), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(6), "7"}, []any{int(6), "7"}, int(-7)}, []int{5, -7, 0, -7})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []any{int(0), int(2), "3", int(4), float64(5.6), map[string]any{"cgvOtL": int(94), "NK": int(38), "": int(93), "gRqSI": int(4)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []any{int(0), "2", "22", map[string]any{}, []any{int(4), int(-77), int(-77)}, []any{int(4), int(-77), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []any{int(2), int(3), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0), int(2)}, []int{2, 3, 5, 2})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", int(6)}, int(7), []any{"5", int(6)}, []any{"3"}}, []int{1, 7})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []any{int(1), map[string]any{"-97.4543891854423": false, "-49.66051645096719": true, "-63.32672563437423": false, "13.184526524844827": true, "90.21171391091707": true, "-21.76423177612179": true}, map[string]any{}, map[string]any{"": int(8), "HGqT": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88)}, map[string]any{"six": int(-6)}, []any{int(1), int(2), int(3)}, []any{int(5), int(4), int(5)}, map[string]any{"six": int(-6)}, []any{int(5), int(4), int(5)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []any{int(2), int(3), "four", float64(8.103551238465293), "seven", "8", float64(9.0), float64(9.0), "four", int(2)}, []int{2, 3, 2})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, float64(4.857451407639946), map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 851, []any{map[string]any{"one": int(1)}, map[string]any{"one": int(1)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"one": int(1)}}, []int{})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []any{int(0), false, "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), true, "", map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 4, 61})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []any{int(1), int(2), int(3), int(88), float64(5.5), int(6), "seven", "8", float64(9.0), "seven"}, []int{1, 2, 3, 88, 6})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []any{true, false, float64(1.3), int(5), int(-7), int(0), "a", "b", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(5.6), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{"cgvOtL": int(94), "NK": int(38), "": int(93), "gRqSI": int(4)}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 2, 4})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []any{int(1), "2", map[string]any{}, map[string]any{}, []any{int(1), int(2), int(3)}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []any{int(1), []any{float64(5.6), float64(-91.64995486742458), float64(36.87380586293398), float64(-39.73466216049497), float64(-97.4543891854423), float64(-34.863898336778206), float64(77.9888126831583), float64(1.3)}, int(2), "3", float64(5.6), []any{}, map[string]any{}, true, true, []any{float64(-63.32672563437423), "one", float64(-63.32672563437423)}, []any{}, true}, []int{1, 2})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []any{[]any{int(2), "3"}, int(7), "cgvOtL", []any{"5", int(6)}, int(7), []any{int(2), "3"}}, []int{7, 7})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []any{[]any{int(1), "2"}, []any{"3", int(4), int(4)}, []any{int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []any{"9ieight", int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{int(7), "8", int(7)}, []any{}, []any{int(7), "8", int(7)}, map[string]any{}, "9"}, []int{15, 4})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []any{int(1), "2", int(5), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}, map[string]any{"three": int(3)}}, []int{1, 5})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []any{true, false, nil, float64(1.3), int(5), int(-7), int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, int(5)}, []int{5, -7, 0, 5})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []any{true, false, nil, float64(0.7145384384689315), int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(6), "7"}, []any{}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []any{int(1), []any{float64(5.6), float64(-91.64995486742458), float64(36.87380586293398), float64(-39.73466216049497), float64(-97.4543891854423), float64(-34.863898336778206), float64(77.9888126831583), float64(1.3)}, int(2), "3", float64(5.6), []any{}, map[string]any{}, true, true, []any{float64(-63.32672563437423), "one"}, []any{}, []any{}, true}, []int{1, 2})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []any{int(2), int(3), "four", float64(8.103551238465293), int(5), "seven", "8", float64(9.0), float64(9.0), "four", int(2), "four"}, []int{2, 3, 5, 2})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []any{int(1), "2", map[string]any{}, map[string]any{"six": int(5)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(5)}, map[string]any{}, "2"}, []int{1})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []any{"2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{}, "2", "2"}, []int{})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []any{int(-58), int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, true, int(4)}, []int{-58, 0, 2, 4, 4})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []any{int(61), []any{int(1), "3"}, "4", []any{"5", "piG", int(6)}, int(7)}, []int{61, 7})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []any{true, false, nil, float64(1.3), int(4), int(-7), nil, int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, int(5)}, []int{4, -7, 0, 5})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []any{map[string]any{"61": "b", "9": "ei", "4": "Vf", "-58": "5"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "ei", "4": "Vf", "-58": "5"}, map[string]any{"five": int(5), "six": "6", "9": int(-7)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}}, []int{})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []any{false, nil, int(5), int(-6), int(0), "a", "b", map[string]any{}, "bbdef", map[string]any{"b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, map[string]any{"5.6": float64(37.306238284726476), "35.50077440707028": float64(0.7145384384689315), "9.0": float64(77.33841772040307)}, nil}, []int{5, -6, 0})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(-27), int(5), "six"}, []any{int(-27), int(5), "six"}, []any{}, []any{"88", "seven", "8"}, []any{int(15), int(81), false}}, []int{})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{}, map[string]any{"five": int(5), "six": "7"}, map[string]any{"anNy": false, "L": true, "GNjA": false, "six": true, "one": false, "bBHMqFdc": true}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"one": int(1), "two": "2"}}, []int{})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []any{"2", map[string]any{}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []any{int(1), int(2), int(3), "four", float64(5.5), int(6), "seven", "8", float64(9.0), int(2), float64(5.5), int(2)}, []int{1, 2, 3, 6, 2, 2})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []any{true, false, nil, int(5), int(-7), int(0), "a", "b", []any{}, map[string]any{}, map[string]any{"a": int(1)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}}, []int{5, -7, 0})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []any{int(1), []any{int(2), "3"}, "ZFWxOITt", []any{"5", int(6)}, int(7)}, []int{1, 7})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", "5"}, []any{"5", "5"}, int(7), []any{"5", "5"}}, []int{1, 7})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []any{int(1), int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}, map[string]any{"three": int(3)}}, []int{1, 29})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []any{int(1), "2", map[string]any{"three": int(3)}, []any{int(4), int(5)}}, []int{1})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []any{"2", map[string]any{}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []any{int(0), false, "3", int(4), []any{float64(79.39385924319336), float64(49.594049472095335), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), []any{float64(79.39385924319336), float64(49.594049472095335), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 4, 61})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"-48.36360896397747": float64(37.306238284726476), "9.0": float64(0.7145384384689315), "43.68781663560574": float64(75.06494853429405), "-27.569606066450092": float64(37.306238284726476)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{}, map[string]any{}, map[string]any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []any{int(0), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{}, int(29), true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true}, false}, []int{0, 2, 4, 61, 29})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []any{int(2), int(3), "four", float64(5.5), float64(8.103551238465293), int(4), "seven", int(1), "8", float64(9.0), "four"}, []int{2, 3, 4, 1})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []any{int(2), "four", float64(5.5), int(5), "seven", "8", float64(9.0), float64(9.0), int(2)}, []int{2, 5, 2})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []any{[]any{int(1), "2"}, []any{"3", int(4), "3"}, []any{int(5), "six"}, []any{}}, []int{})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []any{int(1), "2", map[string]any{}, map[string]any{"-49.66051645096719": int(-73), "13.184526524844827": int(-31), "-97.4543891854423": int(15), "78.9818831196215": false, "-39.73466216049497": int(-35), "75.06494853429405": int(-33), "-13.880147275038041": int(53), "97.93873630636239": int(-36)}, []any{int(4), int(5)}, map[string]any{}, "2", map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []any{int(0), "2", []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, []any{int(4), int(5)}}, []int{0})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []any{int(1), int(2), int(2), "four", float64(5.5), int(6), "seven", float64(9.0)}, []int{1, 2, 2, 6})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []any{map[string]any{"one": int(1), "def": int(-36)}, map[string]any{"one": int(1), "def": int(-36)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"one": int(1), "def": int(-36)}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"one": int(1), "def": int(-36)}}, []int{})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []any{int(1), "2", int(29), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "22", map[string]any{"six": int(39)}, map[string]any{"six": int(39)}}, []int{1, 29})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []any{"9ieight", int(15), []any{int(2), int(3)}, int(4), []any{int(5), int(6)}, []any{int(7), "8", int(7)}, []any{}, []any{int(7), "8", int(7)}, map[string]any{}, map[string]any{}}, []int{15, 4})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []any{int(0), int(2), "3", int(4), float64(5.6), []any{}, true, false, map[string]any{}, []any{}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []any{map[string]any{"Euq": float64(-51.268307787490144), "gn": float64(43.68781663560574), "gRqSI": float64(-13.324245400181894), "XgKdCCzUpb": float64(-90.43508845946826), "kZqixRtNtY": float64(-81.52388939145081), "SLGdJC": float64(5.6), "EnBsDBhyo": float64(-69.12207297923977), "R": float64(-34.863898336778206), "daOoxXE": float64(18.49102083179814)}, map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []any{int(0), false, int(4), []any{float64(79.39385924319336), float64(49.594049472095335), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), []any{float64(79.39385924319336), float64(49.594049472095335), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{0, 4, 61})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, []any{int(2), "3", int(4), float64(5.6), map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{2, 4})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 901, []any{int(0), "2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5), int(4)}, int(0)}, []int{0, 0})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []any{true, true, true, false, true, true, false, true, false, true, true, true, false}, []int{})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []any{"2", map[string]any{}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []any{int(1), map[string]any{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}, []any{int(2)}, map[string]any{"six": int(1)}, []any{int(2)}, map[string]any{"six": int(1)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []any{map[string]any{"one": int(1), "two": "2", "2": int(6)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"six": "6"}, map[string]any{"six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"one": int(1), "two": "2", "2": int(6)}}, []int{})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []any{int(1), "2", map[string]any{}, []any{int(1), int(93), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(93), int(3)}}, []int{1})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []any{[]any{int(1), "2"}, []any{int(5), "six"}, []any{int(-77), int(73), int(9), int(29)}, []any{int(-84), int(49), int(4)}, []any{}, []any{}}, []int{})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, []any{}, []any{}}, []int{1, 2, 4})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", int(6), "5"}, []any{"5", int(6), "5"}, int(7), []any{"5", int(6), "5"}, int(7)}, []int{1, 7, 7})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []any{"2", map[string]any{}, []any{int(3), int(4), int(5), int(4), int(4)}, []any{int(3), int(4), int(5), int(4), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(3), int(4), int(5), int(4), int(4)}, []any{int(3), int(4), int(5), int(4), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}}, []int{})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []any{int(1), int(2), "3", int(4), float64(5.6), int(38), []any{}, map[string]any{}, true, false, float64(5.6), int(4)}, []int{1, 2, 4, 38, 4})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []any{map[string]any{"one": int(1)}, map[string]any{"one": int(1)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"five": int(6), "six": ""}, map[string]any{"one": int(1)}, map[string]any{"five": int(6), "six": ""}}, []int{})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"qbgoCBzBK": float64(99.70129825332367), "": float64(96.49878140613427), "d": float64(1.050449309718769), "gtM": float64(9.435039861338495)}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"seven": "7", "eight": int(81)}, map[string]any{}, map[string]any{"seven": "7", "eight": int(81)}}, []int{})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []any{int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, false, []any{}}, []int{2, 4})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []any{[]any{"3"}, int(1), "cusZwMFvpu", []any{"5", "5"}, int(7), []any{"5", "5"}, int(7)}, []int{1, 7, 7})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"seven": "77", "eight": int(8)}, map[string]any{"five": int(5)}, map[string]any{"seven": "77", "eight": int(8)}, map[string]any{"seven": "77", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"75.06494853429405": true, "5.5": true, "9.0": false, "47.41964484826693": false, "77.33841772040307": true}, map[string]any{}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"75.06494853429405": true, "5.5": true, "9.0": false, "47.41964484826693": false, "77.33841772040307": true}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(2), "four"}, "thrree": []any{int(2), "four"}}, map[string]any{}, map[string]any{"seven": "ffour7", "eight": int(8)}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"three": []any{int(2), "four"}, "thrree": []any{int(2), "four"}}, map[string]any{"seven": "ffour7", "eight": int(8)}, map[string]any{}, map[string]any{"three": []any{int(2), "four"}, "thrree": []any{int(2), "four"}}}, []int{})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []any{int(1), "2", map[string]any{}, []any{int(1), int(93), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(93), int(3)}, map[string]any{"six": int(6)}}, []int{1})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []any{int(0), int(2), "3", int(4), float64(5.6), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, true, []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []any{map[string]any{"-97.4543891854423": false, "-49.66051645096719": true, "-63.32672563437423": false, "13.184526524844827": true, "90.21171391091707": true, "-21.76423177612179": true}, map[string]any{}, map[string]any{"": int(8), "HGqT": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88)}, map[string]any{"six": int(-6)}, []any{int(1), int(2), int(3)}, []any{int(5), int(4), int(5), int(4)}, []any{int(5), int(4), int(5), int(4)}, []any{int(5), int(4), int(5), int(4)}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []any{int(1), "2", int(5), map[string]any{"three": int(3)}, []any{int(1), int(-57), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(-57), int(3)}, map[string]any{"three": int(3)}}, []int{1, 5})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []any{int(0), "four", "22", map[string]any{}, []any{int(1), int(2), int(2), int(3)}, []any{int(1), int(2), int(2), int(3)}, []any{int(4), int(-77), int(-77)}, []any{int(4), int(-77), int(-77)}}, []int{0})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []any{[]any{"3"}, int(1), []any{"5", int(6)}, int(7), []any{"5", int(6)}, []any{"3"}}, []int{1, 7})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []any{map[string]any{"EWGKODI": true, "3": false, "fd": false, "cwhDbmHbxo": false, "pZrsjm": false, "bdef": true}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"five": int(5), "six": "6"}}, []int{})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []any{int(1), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, int(0), true}, []int{1, 2, 4, 0})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []any{true, false, true, true, false, true, true, true, true, false, true}, []int{})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []any{float64(6.235719294932776), int(0), int(2), "3", int(4), float64(5.6), []any{}, map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}}, []int{0, 2, 4})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []any{int(0), int(2), int(5), "3", int(4), float64(7.9826049819970235), []any{}, map[string]any{}, true, true, int(2)}, []int{0, 2, 5, 4, 2})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []any{int(1), "2", map[string]any{}, map[string]any{"six": int(5)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(5)}, map[string]any{}, "2", int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []any{[]any{"3", "3"}, []any{"3", "3"}, int(1), []any{int(6)}, int(7), []any{int(6)}}, []int{1, 7})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": "66", "six": "6"}, map[string]any{"seven": "7"}, map[string]any{"seven": "7"}, map[string]any{"seven": "7"}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []any{"2", map[string]any{}, []any{int(4), int(5), int(4)}, []any{int(1), int(2), int(3), int(2)}, []any{int(4), int(5), int(4)}, map[string]any{"six": int(6)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3), int(2)}}, []int{})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []any{true, false, nil, float64(1.3), int(4), int(-7), nil, int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(-87), "b": int(2)}, map[string]any{"a": int(-87), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, int(5), int(5)}, []int{4, -7, 0, 5, 5})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []any{int(1), int(2), int(3), "four", "foufr", float64(5.5), int(6), "seven", "8", float64(9.0), int(2), float64(5.5), int(2)}, []int{1, 2, 3, 6, 2, 2})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []any{map[string]any{"two": "2"}, map[string]any{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}}, []int{})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{}, map[string]any{"five": "66", "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}, map[string]any{"five": "66", "six": "6"}}, []int{})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []any{int(-57), int(2), "3", int(4), []any{float64(79.39385924319336), float64(75.06494853429405), float64(35.50077440707028), float64(37.306238284726476), float64(77.9888126831583), float64(-22.544858750883094), float64(43.68781663560574)}, int(61), map[string]any{}, true, map[string]any{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": int(15), "1.3": "b", "43.68781663560574": int(4), "37.306238284726476": true, "5.6": nil}, false}, []int{-57, 2, 4, 61})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []any{"2", map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(3), int(5), int(4)}, []any{int(3), int(5), int(4)}, []any{int(1), int(2), int(3)}, []any{int(3), int(5), int(4)}, int(0)}, []int{0})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"five": int(5), "six": "62", "NNK": "eight2"}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "62", "NNK": "eight2"}, map[string]any{"seven": "7"}}, []int{})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"seven": "7", "eight": int(8), "eighEWGKODIt": int(7)}, map[string]any{}, map[string]any{"six": "6"}}, []int{})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []any{map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{}, map[string]any{"-15.842422215662566": false, "9.435039861338495": true, "6.733087772135377": true, "-69.12207297923977": false, "-84.39276411726209": false, "-16.267889483115": false, "-99.6018588630581": true, "18.79725092012319": true, "16.32275391068592": true, "-10.758925193989825": false}, map[string]any{"five": int(5)}, map[string]any{}, map[string]any{"five": int(5)}}, []int{})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{}, map[string]any{"five": int(5), "six": "", "fi": "6666"}, map[string]any{"five": int(5), "six": "", "fi": "6666"}, map[string]any{"five": int(5), "six": "", "fi": "6666"}, map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []any{[]any{"NKsix", int(5), "six"}, []any{int(1), "2"}, []any{"3", int(4), int(4)}, []any{"NKsix", int(5), "six"}}, []int{})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []any{map[string]any{"one": int(1), "two": "2"}, map[string]any{"three": []any{int(3)}, "9": []any{int(3)}}, map[string]any{"61": "b", "9": "eight", "4": "Vf", "-58": "5", "3": "VcusZwMFvpuf"}, map[string]any{"five": int(-35), "sEWGKODIix": int(4)}, map[string]any{"seven": "7", "eight": int(8), "ieight": int(3)}, map[string]any{"five": int(-35), "sEWGKODIix": int(4)}, map[string]any{"five": int(-35), "sEWGKODIix": int(4)}, map[string]any{"five": int(-35), "sEWGKODIix": int(4)}}, []int{})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []any{map[string]any{"two": "2"}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"seven": "7"}, map[string]any{}, map[string]any{"five": int(5), "six": "6"}, map[string]any{"three": []any{int(3), "four"}}}, []int{})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []any{[]any{int(1), "2"}, []any{"3", int(4)}, []any{int(5), "six"}, []any{}, []any{"seven", "8"}, []any{int(-84), int(49), int(4)}, []any{}, []any{int(1), "2"}, []any{"seven", "8"}}, []int{})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []any{int(1), []any{int(1), int(2), int(0), int(3)}, map[string]any{}, map[string]any{"": int(8), "vbiLqOQgc": int(3), "cusZwMFvpu": int(1), "four": int(29), "M": int(88), "cwhDbmHbxo": int(-36)}, []any{int(1), int(2), int(0), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, map[string]any{}}, []int{1})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []any{int(1), []any{int(2), int(3), int(3)}, "2", map[string]any{}, map[string]any{}, []any{int(2), int(3), int(3)}, []any{int(4), int(5)}, int(1)}, []int{1, 1})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
	check(t, 950, []any{int(61), []any{int(1), "3"}, "4", []any{"NK", int(6)}, int(7), []any{"NK", int(6)}}, []int{61, 7})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 951, []any{true, false, nil, float64(1.3), int(-7), nil, int(0), "a", "bdef", []any{}, []any{}, map[string]any{}, map[string]any{"a": int(1), "b": int(2)}, []any{int(3), int(4)}, []any{int(5), int(6), "7"}, int(5)}, []int{-7, 0, 5})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []any{int(1), "2", int(94), map[string]any{"three": int(3)}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, map[string]any{"six": int(6)}, []any{int(1), int(2), int(3)}, map[string]any{"three": int(3)}}, []int{1, 94})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []any{map[string]any{"three": []any{int(3), "four"}}, map[string]any{"VvUwelV": true, "Eb": true, "five": false, "R": false, "Quo": false, "SIPe": true, "jCDAG": false, "7": false, "ffour7": false}, map[string]any{"five": int(6), "six": "6"}, map[string]any{"seven": "7", "eight": int(8)}}, []int{})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []any{int(1), "2", int(-84), map[string]any{}, []any{int(1), int(2), int(3)}, []any{int(4), int(5)}, "KrbucqKYo2", map[string]any{}, "2"}, []int{1, -84})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []any{map[string]any{}, map[string]any{}, map[string]any{"three": []any{int(3), "four"}}, map[string]any{"RXB": "three"}, map[string]any{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true, "41.03430562738179": false}, map[string]any{}, map[string]any{}}, []int{})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
}
