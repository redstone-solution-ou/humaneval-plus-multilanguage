package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, lst [][]int, x int, expected []Coord) {
	t.Helper()
	got := GetRow(lst, x)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, [][]int{{1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 1, 6}, {1, 2, 3, 4, 5, 1}}, 1, []Coord{{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, [][]int{{1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}}, 2, []Coord{{0, 1}, {1, 1}, {2, 1}, {3, 1}, {4, 1}, {5, 1}})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, [][]int{{1, 2, 3, 4, 5, 6}, {1, 2, 3, 4, 5, 6}, {1, 1, 3, 4, 5, 6}, {1, 2, 1, 4, 5, 6}, {1, 2, 3, 1, 5, 6}, {1, 2, 3, 4, 1, 6}, {1, 2, 3, 4, 5, 1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 1}, {2, 0}, {3, 2}, {3, 0}, {4, 3}, {4, 0}, {5, 4}, {5, 0}, {6, 5}, {6, 0}})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, [][]int{}, 1, []Coord{})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, [][]int{{1}}, 2, []Coord{})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, [][]int{{}, {1}, {1, 2, 3}}, 3, []Coord{{2, 2}})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, [][]int{{}, {}, {}, {}}, 10, []Coord{})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, [][]int{{1, 2, 3}, {4, 5, 6}}, 5, []Coord{{1, 1}})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, [][]int{{1, 1}, {1, 2, 3}, {4, 5, 6, 7}}, 1, []Coord{{0, 1}, {0, 0}, {1, 0}})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, [][]int{{1, 0, 4}, {4, 8, -1, 1}, {0}, {5, 5, 5, -3}}, 0, []Coord{{0, 1}, {2, 0}})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {}, {0, 0, 0}}, 0, []Coord{{0, 4}, {0, 3}, {0, 2}, {0, 1}, {0, 0}, {1, 0}, {2, 0}, {4, 2}, {4, 1}, {4, 0}})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, [][]int{{1, 2, 3}, {4, 5, 6}, {7, 8}}, 3, []Coord{{0, 2}})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, [][]int{}, 5, []Coord{})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, [][]int{{}, {}, {}}, 1, []Coord{})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, [][]int{{1, 2}, {2, 3, 4}, {4, 5, 6, 7}, {7, 8, 9, 10, 11}}, 4, []Coord{{1, 2}, {2, 0}})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, [][]int{{1, 1, 1, 1}, {2, 2, 2, 2, 2}, {3, 3, 3}, {4, 4}, {5, 5, 5, 5, 5, 5, 5, 5}}, 5, []Coord{{4, 7}, {4, 6}, {4, 5}, {4, 4}, {4, 3}, {4, 2}, {4, 1}, {4, 0}})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, [][]int{{1, 2}, {2, 3, 4}, {4, 5, 6, 6, 7}, {4, 5, 6, 6, 7}, {7, 8, 9, 10, 11}, {2, 3, 4}}, 4, []Coord{{1, 2}, {2, 0}, {3, 0}, {5, 2}})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, [][]int{{}, {}, {}}, 6, []Coord{})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {}, {0, 0, 0}}, -1, []Coord{})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, [][]int{{3, 1, 2, 3}, {4, 5, 6}}, 5, []Coord{{1, 1}})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, [][]int{{1, 1, 1, 1}, {2, 2, 2, 2, 2}, {3, 3, 3}, {4, 4}, {5, 5, 5, 5, 5, 5, 5, 5}, {2, 2, 2, 2, 2}}, 5, []Coord{{4, 7}, {4, 6}, {4, 5}, {4, 4}, {4, 3}, {4, 2}, {4, 1}, {4, 0}})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, [][]int{{}, {}, {}, {}}, 6, []Coord{})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, [][]int{{}, {0, 1, 1}, {}}, 0, []Coord{{1, 0}})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, [][]int{{1, 2}, {2, 3, 4}, {4, 5, 6, 7}, {7, 8, 9, 10, 11}, {7, 8, 9, 10, 11}}, 4, []Coord{{1, 2}, {2, 0}})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 25, [][]int{{}, {0, 1, 1}, {}}, -1, []Coord{})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, [][]int{{1, 2}, {2, 3, 4}, {4, 5, 6, 7}, {7, 8, 9, 10, 11}}, 9, []Coord{{3, 2}})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {}, {-1, 0, 0, 0, 0}}, 3, []Coord{{2, 3}})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, [][]int{{1, 2, 3}, {7, 8, 7}}, 3, []Coord{{0, 2}})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 30, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {0, 0, 0}}, -1, []Coord{})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {0, 0, 0}, {0, 1, 2, 3, 4, 5, 6, 7, 8}}, 0, []Coord{{0, 4}, {0, 3}, {0, 2}, {0, 1}, {0, 0}, {1, 0}, {2, 0}, {3, 2}, {3, 1}, {3, 0}, {4, 0}})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, [][]int{{3, 1, 2, 3}, {4, 5, 6}, {3, 1, 2, 3}}, 5, []Coord{{1, 1}})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, [][]int{{0, 0, 0, 0, 0}, {0, 1, 2}, {0, 1, 2, 3, 4, 5, 6, 7, 8}, {0, 0, 0}, {0, 0, 0, 0, 0}, {0, 0, 0}}, -1, []Coord{})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, [][]int{{}, {}, {-3, 35, 54, 0, -3, -92, 68, 7}, {}, {}}, 0, []Coord{{2, 3}})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, [][]int{{1, 2}, {2, 3, 4}, {4, 5, 6, 7}}, 9, []Coord{})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, [][]int{{3, 1, 2, 3}, {4, 5, 6}}, 8, []Coord{})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, [][]int{{1, 1}, {1, 11, 3}, {1, 11, 3}, {4, 5, 6, 7}}, 1, []Coord{{0, 1}, {0, 0}, {1, 0}, {2, 0}})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, [][]int{{3, 1, 2, 3}, {4, 5, 6}, {3, 1, 2, 3}, {4, 5, 6}}, 5, []Coord{{1, 1}, {3, 1}})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, [][]int{{0}}, 1, []Coord{})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, [][]int{{1}}, 1, []Coord{{0, 0}})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, [][]int{{1, 2}, {2, 1, 3}, {1, 3, 2, 1}, {2, 1, 1}}, 1, []Coord{{0, 0}, {1, 1}, {2, 3}, {2, 0}, {3, 2}, {3, 1}})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 7, []Coord{})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, [][]int{{1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}}, 5, []Coord{{0, 11}, {0, 9}, {0, 7}, {0, 5}, {0, 3}, {0, 1}})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, [][]int{{}, {}, {}, {}, {}}, 1, []Coord{})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, [][]int{{}, {}, {}, {}, {}}, 10, []Coord{})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, [][]int{{1}, {1}, {1}, {1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 0}, {3, 0}})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, [][]int{{1}, {1}, {1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 2, []Coord{{0, 1}, {1, 1}, {2, 1}, {3, 1}, {4, 1}})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, [][]int{{2, 0}}, 1, []Coord{})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
	check(t, 50, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 3, []Coord{{0, 2}, {1, 0}, {2, 2}, {3, 0}, {4, 2}})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, [][]int{{}}, 1, []Coord{})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 52, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 10, []Coord{})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, [][]int{{}, {}}, 0, []Coord{})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 10, []Coord{})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, [][]int{{}}, 0, []Coord{})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 9, 3}, {1, 2, 9, 3}, {3, 2, 1}, {1, 2, 3}}, 3, []Coord{{0, 2}, {1, 0}, {2, 3}, {3, 3}, {4, 0}, {5, 2}})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, [][]int{{}, {}}, -98, []Coord{})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 62, []Coord{})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, [][]int{{0}}, 0, []Coord{{0, 0}})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, [][]int{{}, {}, {}, {}}, 1, []Coord{})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, -27, []Coord{})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, -27, []Coord{})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, [][]int{{}, {}, {}, {}, {}}, 0, []Coord{})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, [][]int{{}, {}, {1}, {1}, {1}}, 0, []Coord{})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, [][]int{{3, 2, 1}, {1, 2, 9, 3}, {1, 2, 9, 3}, {3, 2, 1}, {1, 2, 3}}, 7, []Coord{})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, [][]int{{1, 3, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 62, []Coord{})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, [][]int{{4, 3, 2, 5}, {2, 1, 6}}, -27, []Coord{})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 4, []Coord{})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, [][]int{{1, 2, 7}, {3, 2, 1}, {1, 2, 7}, {1, 2, 3}, {3, 2, 1}, {1, 2}}, 10, []Coord{})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, [][]int{{3, 2, 1}, {1, 2, 9, 3}, {3, 2, 1}, {1, 2, 3}}, 8, []Coord{})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, [][]int{{1}, {1}, {1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 0}})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 8, []Coord{})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, [][]int{{1, 5}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 10, []Coord{})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 9, []Coord{})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, [][]int{{}}, 7, []Coord{})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 49, []Coord{})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1, 6}}, 0, []Coord{})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, [][]int{{1, 0, 0}, {}, {}, {}, {}, {}}, 1, []Coord{{0, 0}})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 5, []Coord{})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1, 6}}, 9, []Coord{})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, [][]int{{0}}, 9, []Coord{})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 1, 3}, {1, 2, 1, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 5, []Coord{})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 34, []Coord{})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, [][]int{}, -89, []Coord{})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, [][]int{{}, {}, {}, {}, {}}, 2, []Coord{})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, [][]int{{1, 2, 3}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 5, []Coord{})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, [][]int{}, 10, []Coord{})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, [][]int{{1, 2}, {2, 1, 3}, {2, 1, 1}}, 1, []Coord{{0, 0}, {1, 1}, {2, 2}, {2, 1}})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, [][]int{{3, 2, 1}, {3, 2, 2}, {1, 2, 9, 3}, {3, 2, 2}, {1, 2, 3}}, 8, []Coord{})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}}, -27, []Coord{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 92, [][]int{{}, {}, {}, {}, {}}, 62, []Coord{})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, [][]int{{}, {}, {}, {}, {}, {}}, -98, []Coord{})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 34, []Coord{})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, [][]int{{}}, 6, []Coord{})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, [][]int{}, 6, []Coord{})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, [][]int{{1, 5, 3, 5, -66, 5, 9, 5, 11, 5, 13, 5}}, 5, []Coord{{0, 11}, {0, 9}, {0, 7}, {0, 5}, {0, 3}, {0, 1}})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}}, 3, []Coord{{0, 2}, {1, 0}, {2, 2}, {3, 0}, {4, 2}, {5, 0}})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, [][]int{{4, 3, 2, 5}}, -27, []Coord{})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
	check(t, 100, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 1, 3}, {1, 2, 1, 3}, {3, 2, 1}, {1, 2, 3}, {1, 2, 3}}, 5, []Coord{})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, [][]int{{1, 0, 0}, {}, {}, {}, {}, {}}, 9, []Coord{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 74, []Coord{})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 103, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {1, 2, 3}}, 4, []Coord{})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}}, 45, []Coord{})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 106, [][]int{{0, 1, 0, 1, 1, 0, 1, 0}, {1, 0, 0}, {}, {}, {}, {}, {}}, 1, []Coord{{0, 6}, {0, 4}, {0, 3}, {0, 1}, {1, 0}})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}}, -26, []Coord{})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, [][]int{{1, 2}, {1, 1}, {2, 1, 3}, {1, 1}}, 1, []Coord{{0, 0}, {1, 1}, {1, 0}, {2, 1}, {3, 1}, {3, 0}})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 4, 5}, {4, 3, 2, 4, 5}, {2, 1, 6}, {2, 1, 6}}, 62, []Coord{})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, [][]int{{-6, -38, 25, 3, 45}}, 0, []Coord{})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, [][]int{{}, {}, {}}, -98, []Coord{})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, [][]int{{}, {}, {}}, 0, []Coord{})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 114, [][]int{{1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {3, 2, 1}, {1, 2, 3}, {1, 2, 3}}, 2, []Coord{{0, 1}, {1, 1}, {2, 1}, {3, 1}, {4, 1}, {5, 1}})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, [][]int{}, -1, []Coord{})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, [][]int{{}, {}}, 13, []Coord{})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, -73, []Coord{})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, [][]int{{}}, 8, []Coord{})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, [][]int{{1, 5}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 44, []Coord{})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, [][]int{{}, {}, {}, {}}, 0, []Coord{})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, [][]int{{}, {}, {}}, -1, []Coord{})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, [][]int{{}, {}, {}, {}}, 4, []Coord{})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, [][]int{{5}}, 5, []Coord{{0, 0}})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, [][]int{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, 0, []Coord{})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, [][]int{{1, 1, 1}, {1, 1, 1}, {1, 1, 1}}, 1, []Coord{{0, 2}, {0, 1}, {0, 0}, {1, 2}, {1, 1}, {1, 0}, {2, 2}, {2, 1}, {2, 0}})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, [][]int{{1, 2, 3, 4}, {1, 2, 3}, {1, 2}, {1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 0}, {3, 0}})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, [][]int{{}, {}, {}}, 5, []Coord{})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, [][]int{{1, 2, 3, 4, 5}}, 3, []Coord{{0, 2}})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, [][]int{{1}, {2}, {3}}, 2, []Coord{{1, 0}})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 131, [][]int{{1, 2}, {2, 1, 3}, {4, 3, 2, 5}, {2, 1, 6}}, 6, []Coord{{3, 2}})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 133, [][]int{{5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}}, 5, []Coord{{0, 10}, {0, 8}, {0, 6}, {0, 4}, {0, 2}, {0, 0}})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, [][]int{{-59, 0}}, 1, []Coord{})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, [][]int{{-59, 0}}, 80, []Coord{})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, [][]int{{2, 1}, {1, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 6, []Coord{{4, 2}})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, [][]int{{1, 0}, {1, 0}}, 80, []Coord{})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 139, [][]int{{1}, {1}, {1}, {1}, {1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 0}, {3, 0}, {4, 0}})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, [][]int{{1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5, 3}}, 0, []Coord{})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, [][]int{{5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}, {5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}}, 4, []Coord{})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, [][]int{}, 0, []Coord{})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, [][]int{{1, 2}, {2, 1, 3}, {1, 3, 2, 1}, {2, 1, 1}, {1, 2}}, -95, []Coord{})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, [][]int{{1}, {1}, {1}, {1}}, 9, []Coord{})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, [][]int{{1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 6, 5, 3}}, 0, []Coord{})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, [][]int{{1}, {1}, {1, 1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, [][]int{{2, 1}, {1, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, [][]int{{1}, {1}, {1}, {1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, [][]int{{1}, {1}, {1}, {1}}, 0, []Coord{})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, [][]int{{2, 1}, {1, 4, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, [][]int{{1}, {1}, {}, {1}}, 0, []Coord{})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, [][]int{{1}, {1}}, 0, []Coord{})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, [][]int{{1}, {1}, {1, 1}, {1, 2}, {1, 1}}, 3, []Coord{})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, [][]int{{1}}, 10, []Coord{})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, [][]int{{2, 1}, {1, 2, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, [][]int{{2, 1}, {1, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 5, []Coord{{3, 3}})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, [][]int{{80, 2, 1}, {80, 2, 1}, {1, 2}, {80, 2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {80, 2, 1}}, 5, []Coord{{4, 3}})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 158, [][]int{{2, 1}, {1, 2, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, [][]int{}, 2, []Coord{})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, [][]int{{1}, {1}, {11, 1}, {1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, [][]int{{2, 1}, {1, 2, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1}}, 8, []Coord{})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, [][]int{{1}, {1}, {1, 1}, {1}}, 7, []Coord{})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, [][]int{{1}, {1}, {2, 1}, {2, 1}, {1}, {2, 1}}, 11, []Coord{})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, [][]int{{2, 0, 1}, {1, 2}, {2, 0, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 0, 1}}, 6, []Coord{{4, 2}})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, [][]int{{1, 2}, {2, 1, 3}, {1, 3, 2, 1}, {2, 1, 1}, {1, 2}}, -96, []Coord{})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, [][]int{{-59, 0}, {-59, 0}}, 80, []Coord{})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, [][]int{{}, {1}, {1}, {1}, {}}, 1, []Coord{{1, 0}, {2, 0}, {3, 0}})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, [][]int{{2, 2}, {1, 2}, {2, 2}, {4, 3, 2, 5}, {2, 1, 6}, {2, 2}, {2, 2}}, 5, []Coord{{3, 3}})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, [][]int{{1}, {1}, {11, 1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, [][]int{{1, 2}, {2, 1, 3}, {1, 3, 2, 1}, {2, 1, 1}, {1, 2}, {1, 2}}, 11, []Coord{})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, [][]int{}, -96, []Coord{})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, [][]int{{1}, {1}, {11, 1}}, 0, []Coord{})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, [][]int{{1}, {1}, {-59, 11, 1}}, 0, []Coord{})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, [][]int{}, -59, []Coord{})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, [][]int{{1, 0}, {1, 0}, {1, 0}}, 81, []Coord{})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, [][]int{{1}, {1}, {-59, 11, 1}}, 1, []Coord{{0, 0}, {1, 0}, {2, 2}})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, [][]int{{1}, {1, 1}, {11, 1}, {1, 1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, [][]int{{2}, {1, 2}, {2}, {4, 3, 2, 5}, {2, 1, 6}, {2}, {2}}, 5, []Coord{{3, 3}})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, [][]int{{2, 1}, {1, 2, 2}, {1, 2, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 181, [][]int{{1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}, {1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}}, 5, []Coord{{0, 11}, {0, 9}, {0, 7}, {0, 5}, {0, 3}, {0, 1}, {1, 11}, {1, 9}, {1, 7}, {1, 5}, {1, 3}, {1, 1}})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, [][]int{{1}, {1}, {-59, 11, 1}}, 81, []Coord{})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, [][]int{{1}, {1}, {1}, {1}, {1}}, 0, []Coord{})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, [][]int{{1}}, 0, []Coord{})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, [][]int{{1}, {1}, {}, {1}}, -28, []Coord{})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, [][]int{{1, 0}, {1, 0}}, -32, []Coord{})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, [][]int{{5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}, {5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5}}, 5, []Coord{{0, 10}, {0, 8}, {0, 6}, {0, 4}, {0, 2}, {0, 0}, {1, 10}, {1, 8}, {1, 6}, {1, 4}, {1, 2}, {1, 0}})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, [][]int{{1, 1}, {1}, {1}, {1}, {1, 1}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, [][]int{{}, {1}, {1}, {1}, {}, {1}}, 1, []Coord{{1, 0}, {2, 0}, {3, 0}, {5, 0}})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, [][]int{{}, {}, {}, {}, {}}, -32, []Coord{})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, [][]int{{2, 1, 1}, {1, 2}, {2, 1, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1, 1}}, 6, []Coord{{4, 2}})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, [][]int{{1}, {1}, {1}}, 9, []Coord{})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, [][]int{}, 79, []Coord{})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, [][]int{{1}, {2, 1, 3}, {1, 3, 2, 1}, {2, 1, 1}, {1}}, -96, []Coord{})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, [][]int{{-59}}, 1, []Coord{})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, [][]int{}, -58, []Coord{})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 198, [][]int{{1}, {1}, {}, {1}}, -1, []Coord{})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, [][]int{{-59, 0}, {-59, 0}, {-59, 0}}, 80, []Coord{})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, [][]int{{2}, {1}, {11, 1}, {1}, {2}}, 2, []Coord{{0, 0}, {4, 0}})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, [][]int{{2, 1}, {4, 3, 3, 2, 5}, {1, 2, 2}, {2, 1}, {4, 3, 3, 2, 5}, {2, 1, 6}, {2, 1}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, [][]int{{1}, {1}, {1, 1}, {1, 2}, {1, 1}}, 2, []Coord{{3, 1}})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, [][]int{{2, 1}, {1, 2, 2}, {2, 1}, {4, 3, 3, 2, 5}, {2, 1, 6}, {4, 3, 3, 2, 5}, {2, 1}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 206, [][]int{{2, 1}, {1, 2, 2, 2}, {2, 1}, {4, 3, 2, 5}, {2, 1, 6}, {2, 1}, {1, 2, 2, 2}, {2, 1}}, 7, []Coord{})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, [][]int{{1}, {0}, {1}, {0}, {1}}, 2, []Coord{})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, [][]int{{1}, {1}, {1, 1}, {79, 2}, {1, 1}}, 3, []Coord{})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, [][]int{{0}, {}, {}, {}, {}}, -32, []Coord{})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, [][]int{{1}, {1}, {1}, {1}}, 81, []Coord{})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, [][]int{{1, 0}, {1, 0}, {1, 0}, {1, 0}}, 81, []Coord{})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
}
