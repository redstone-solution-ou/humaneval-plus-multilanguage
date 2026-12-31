package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

// The float literals of the cases can use math.Copysign (for -0.0).
var _ = math.Copysign

func check(t *testing.T, c int, grades []float64, expected []string) {
	t.Helper()
	// The solution gets a copy, so that the message shows the original input.
	result := NumericalLetterGrade(slices.Clone(grades))
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: NumericalLetterGrade(%v) = %q, expected %q", c, grades, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []float64{4.0, 3.0, 1.7, 2.0, 3.5}, []string{"A+", "B", "C-", "C", "A-"})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []float64{1.2}, []string{"D+"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []float64{0.5}, []string{"D-"})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []float64{0.0}, []string{"E"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []float64{1.0, 0.3, 1.5, 2.8, 3.3}, []string{"D", "D-", "C-", "B", "B+"})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []float64{0.0, 0.7}, []string{"E", "D-"})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{3.8, 2.5, 3.9, 2.2, 1.0}, []string{"A", "B-", "A", "C+", "D"})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []float64{3.1, 2.7, 1.8, 0.9, 0.5, 4.0}, []string{"B+", "B-", "C", "D", "D-", "A+"})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []float64{2.2, 1.0, 0.8, 3.5, 0.9, 1.8}, []string{"C+", "D", "D", "A-", "D", "C"})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []float64{2.7, 1.5, 0.7, 3.3, 3.9}, []string{"B-", "C-", "D-", "B+", "A"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []float64{3.2, 3.1, 3.0, 2.9, 2.8, 2.7}, []string{"B+", "B+", "B", "B", "B", "B-"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []float64{3.3, 2.8, 2.5, 1.9, 1.0}, []string{"B+", "B", "B-", "C", "D"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []float64{4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []float64{1.7, 1.7, 1.7, 1.7}, []string{"C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []float64{2.0, 2.0, 2.0, 2.0}, []string{"C", "C", "C", "C"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []float64{3.8, 3.5, 3.2, 2.5, 1.8}, []string{"A", "A-", "B+", "B-", "C"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []float64{3.3, 2.5, 1.9, 1.0}, []string{"B+", "B-", "C", "D"})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []float64{2.2, 1.0, 3.5, 0.9, 1.8}, []string{"C+", "D", "A-", "D", "C"})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []float64{3.2, 2.5, 3.9, 1.0}, []string{"B+", "B-", "A", "D"})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []float64{2.5, 1.0}, []string{"B-", "D"})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []float64{2.5, 3.9, 2.2, 1.0}, []string{"B-", "A", "C+", "D"})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []float64{3.2, 2.5, 3.9, 1.0, 3.2}, []string{"B+", "B-", "A", "D", "B+"})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []float64{1.7, 2.7, 1.7, 1.7}, []string{"C-", "B-", "C-", "C-"})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []float64{3.709427582366981, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []float64{2.2, 1.0, 3.5, 3.5, 1.8}, []string{"C+", "D", "A-", "A-", "C"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []float64{2.5, 3.9, 1.0}, []string{"B-", "A", "D"})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []float64{1.042839384499805, 2.5, 3.9, 1.0}, []string{"D+", "B-", "A", "D"})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []float64{3.2, 2.5, 3.9, 1.0, 3.2, 1.0}, []string{"B+", "B-", "A", "D", "B+", "D"})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.0}, []string{"B+", "C", "A", "D", "B+", "D"})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []float64{3.1, 2.7, 1.8, 0.9, 0.5, 3.2179011133442392, 4.0}, []string{"B+", "B-", "C", "D", "D-", "B+", "A+"})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []float64{3.1, 1.042839384499805, 1.8, 0.9, 0.5, 4.0}, []string{"B+", "D+", "C", "D", "D-", "A+"})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []float64{2.7, 1.5, 3.3, 3.9}, []string{"B-", "C-", "B+", "A"})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []float64{3.2, 1.805599623539984, 3.9, 2.5, 1.0, 3.2, 1.0}, []string{"B+", "C", "A", "B-", "D", "B+", "D"})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []float64{3.2, 3.0, 2.9, 2.8, 0.8, 2.7}, []string{"B+", "B", "B", "B", "D", "B-"})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []float64{3.709427582366981, 4.0, 4.0, 4.0, 4.0}, []string{"A", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []float64{3.2, 3.0, 2.9, 2.8, 1.805599623539984}, []string{"B+", "B", "B", "B", "C"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []float64{3.3, 2.5, 1.9, 1.0, 3.3}, []string{"B+", "B-", "C", "D", "B+"})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []float64{3.8, 2.5, 3.9, 2.2, 1.0, 3.8}, []string{"A", "B-", "A", "C+", "D", "A"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []float64{2.2, 1.0, 0.8, 3.5, 1.8}, []string{"C+", "D", "D", "A-", "C"})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []float64{3.2, 3.0, 2.9, 3.763604414675102, 2.8, 0.8, 2.7}, []string{"B+", "B", "B", "A", "B", "D", "B-"})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.0, 1.0, 1.0}, []string{"B+", "C", "A", "D", "B+", "D", "D", "D"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []float64{3.9912671479260595, 3.709427582366981, 2.2, 1.395524873610277, 3.5, 1.8}, []string{"A", "A", "C+", "C-", "A-", "C"})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []float64{2.0, 2.0, 2.0, 2.0, 2.0}, []string{"C", "C", "C", "C", "C"})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []float64{3.8, 1.7, 3.2, 3.8, 2.5, 1.8}, []string{"A", "C-", "B+", "A", "B-", "C"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []float64{3.2, 3.9, 1.0, 3.2, 1.4895722008503087, 1.0}, []string{"B+", "A", "D", "B+", "C-", "D"})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []float64{3.215384727410053, 3.9912671479260595, 3.709427582366981, 2.2, 1.395524873610277, 2.7, 3.5, 1.8, 2.2}, []string{"B+", "A", "A", "C+", "C-", "B-", "A-", "C", "C+"})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []float64{3.2, 1.805599623539984, 3.9113959701215952, 2.5, 1.0, 3.2, 1.0}, []string{"B+", "C", "A", "B-", "D", "B+", "D"})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{3.2, 2.5, 3.9, 2.508642056561272, 1.0, 3.2, 1.0, 3.2}, []string{"B+", "B-", "A", "B-", "D", "B+", "D", "B+"})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []float64{3.2, 2.5, 3.9, 1.0, 3.2, 3.2}, []string{"B+", "B-", "A", "D", "B+", "B+"})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []float64{3.3, 1.805599623539984, 2.5, 1.8175526777169158, 1.9, 4.0, 3.3}, []string{"B+", "C", "B-", "C", "C", "A+", "B+"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []float64{2.0, 1.4964639270220252, 2.0, 2.0, 2.0}, []string{"C", "C-", "C", "C", "C"})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []float64{3.2, 1.4369192900023102, 3.9, 1.0, 3.2}, []string{"B+", "C-", "A", "D", "B+"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []float64{2.0, 1.4964639270220252, 2.0, 2.0, 2.0, 2.0}, []string{"C", "C-", "C", "C", "C", "C"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []float64{3.2, 1.9608727800276897, 3.0, 2.9, 2.8, 1.805599623539984, 2.9}, []string{"B+", "C", "B", "B", "B", "C", "B"})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []float64{3.8, 2.5, 3.9, 2.2, 1.0, 3.8, 3.9}, []string{"A", "B-", "A", "C+", "D", "A", "A"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []float64{3.2, 1.805599623539984, 3.9113959701215952, 3.5, 2.5, 1.0, 3.2, 2.1050281908694695, 1.0, 2.1050281908694695}, []string{"B+", "C", "A", "A-", "B-", "D", "B+", "C+", "D", "C+"})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []float64{3.2, 1.805599623539984, 0.3312835169497219, 3.739849311828012, 1.0, 3.2}, []string{"B+", "C", "D-", "A", "D", "B+"})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.0, 1.0, 1.0, 3.2}, []string{"B+", "C", "A", "D", "B+", "D", "D", "D", "B+"})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []float64{3.215384727410053, 3.709427582366981, 2.2, 1.395524873610277, 2.7, 3.5, 1.8}, []string{"B+", "A", "C+", "C-", "B-", "A-", "C"})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []float64{1.7, 2.7, 1.7, 1.9019261670109442}, []string{"C-", "B-", "C-", "C"})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []float64{3.2, 3.0, 2.9, 3.763604414675102, 2.8, 0.8, 2.7, 3.763604414675102}, []string{"B+", "B", "B", "A", "B", "D", "B-", "A"})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []float64{3.2, 1.9608727800276897, 3.0, 2.8, 1.805599623539984, 2.9}, []string{"B+", "C", "B", "B", "C", "B"})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []float64{1.8, 3.2, 3.0, 2.9, 2.8, 1.805599623539984}, []string{"C", "B+", "B", "B", "B", "C"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{3.3, 2.5, 1.9, 1.0, 1.9}, []string{"B+", "B-", "C", "D", "C"})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []float64{3.8, 3.5, 3.2, 2.5, 1.8, 2.5}, []string{"A", "A-", "B+", "B-", "C", "B-"})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []float64{3.2, 1.805599623539984, 1.607214262835292, 2.5, 1.0, 3.2, 1.0}, []string{"B+", "C", "C-", "B-", "D", "B+", "D"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []float64{3.2, 3.9, 1.0, 3.2, 1.4895722008503087, 1.0, 1.4895722008503087}, []string{"B+", "A", "D", "B+", "C-", "D", "C-"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []float64{3.2, 3.9, 2.9, 3.2, 1.0}, []string{"B+", "A", "B", "B+", "D"})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []float64{2.0, 2.3849863566858387, 2.0, 2.0}, []string{"C", "B-", "C", "C"})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []float64{3.2, 0.3312835169497219, 3.9, 1.9, 3.2, 1.0}, []string{"B+", "D-", "A", "C", "B+", "D"})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []float64{1.8, 3.2, 3.0, 2.9, 2.8, 3.763604414675102}, []string{"C", "B+", "B", "B", "B", "A"})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []float64{2.2, 1.0, 0.8, 3.5, 1.9, 1.8}, []string{"C+", "D", "D", "A-", "C", "C"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []float64{2.2, 0.8, 3.5, 0.9, 1.8}, []string{"C+", "D", "A-", "D", "C"})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.0, 1.0}, []string{"B+", "C", "A", "D", "B+", "D", "D"})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []float64{3.8, 3.2, 3.8, 2.5, 1.8}, []string{"A", "B+", "A", "B-", "C"})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []float64{2.5}, []string{"B-"})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []float64{3.2, 1.805599623539984, 3.9113959701215952, 2.5, 1.0, 3.2, 2.3477546845755017, 1.0}, []string{"B+", "C", "A", "B-", "D", "B+", "B-", "D"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []float64{3.8623548805291374, 3.2, 2.5, 3.9, 1.0}, []string{"A", "B+", "B-", "A", "D"})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{3.8, 3.5, 3.2, 2.5, 1.8133352848348985, 3.763604414675102}, []string{"A", "A-", "B+", "B-", "C", "A"})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []float64{3.2, 1.805599623539984, 3.9, 3.2, 1.0}, []string{"B+", "C", "A", "B+", "D"})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []float64{2.5, 0.6908813412299079, 1.0}, []string{"B-", "D-", "D"})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []float64{2.7, 1.5, 3.9}, []string{"B-", "C-", "A"})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []float64{3.8, 3.5, 3.2, 2.5, 1.8133352848348985, 3.763604414675102, 3.8}, []string{"A", "A-", "B+", "B-", "C", "A", "A"})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []float64{3.2, 3.0, 2.9, 2.8, 0.8, 2.7, 0.8}, []string{"B+", "B", "B", "B", "D", "B-", "D"})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.4885808177051267, 1.0, 1.0}, []string{"B+", "C", "A", "D", "B+", "C-", "D", "D"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []float64{2.508642056561272, 3.2, 2.5, 1.4964639270220252, 3.9, 2.508642056561272, 1.0, 3.2, 1.0, 3.2}, []string{"B-", "B+", "B-", "C-", "A", "B-", "D", "B+", "D", "B+"})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []float64{2.2, 0.8, 3.3679104584481987, 0.9, 1.8}, []string{"C+", "D", "A-", "D", "C"})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []float64{3.2, 1.805599623539984, 3.9113959701215952, 2.5, 1.0, 3.2, 2.3477546845755017, 1.0, 1.0}, []string{"B+", "C", "A", "B-", "D", "B+", "B-", "D", "D"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []float64{3.2179011133442392, 3.2, 3.9, 1.0, 3.2, 3.2179011133442392, 3.2}, []string{"B+", "B+", "A", "D", "B+", "B+", "B+"})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []float64{3.8, 2.5, 3.9, 1.0}, []string{"A", "B-", "A", "D"})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []float64{3.394938144630335, 3.709427582366981, 2.2, 1.395524873610277, 2.508642056561272, 3.5, 1.8, 1.395524873610277}, []string{"A-", "A", "C+", "C-", "B-", "A-", "C", "C-"})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []float64{3.2, 3.2, 1.4369192900023102, 3.9, 1.0, 3.2, 3.9}, []string{"B+", "B+", "C-", "A", "D", "B+", "A"})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []float64{3.2, 1.805599623539984, 3.9, 1.0, 3.2, 1.4885808177051267, 1.0}, []string{"B+", "C", "A", "D", "B+", "C-", "D"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []float64{1.805599623539984, 3.9, 2.5, 1.0, 3.2, 1.0}, []string{"C", "A", "B-", "D", "B+", "D"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []float64{3.8, 2.5, 3.9, 2.2, 1.0, 2.2, 3.8}, []string{"A", "B-", "A", "C+", "D", "C+", "A"})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{3.215384727410053, 3.709427582366981, 2.5281471981485772, 2.2, 1.395524873610277, 2.7, 3.5, 1.8}, []string{"B+", "A", "B-", "C+", "C-", "B-", "A-", "C"})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []float64{3.8, 2.5, 3.9, 1.0, 1.0}, []string{"A", "B-", "A", "D", "D"})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []float64{3.8, 3.2, 3.8, 2.5}, []string{"A", "B+", "A", "B-"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []float64{2.2, 1.0, 3.5, 3.5, 2.3663717052423885, 1.8, 1.6143077055865451, 2.2}, []string{"C+", "D", "A-", "A-", "B-", "C", "C-", "C+"})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []float64{3.2, 3.1, 3.0, 1.042839384499805, 3.7622258594833253, 3.1}, []string{"B+", "B+", "B", "D+", "A", "B+"})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []float64{3.2, 3.0, 3.081305199201915, 2.5794486932430405}, []string{"B+", "B", "B+", "B-"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []float64{3.2, 3.8, 3.0, 2.9, 2.8, 3.763604414675102}, []string{"B+", "A", "B", "B", "B", "A"})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []float64{2.7, 1.5, 3.9, 1.5}, []string{"B-", "C-", "A", "C-"})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []float64{3.8, 2.5, 2.5, 3.9, 1.0, 1.0}, []string{"A", "B-", "B-", "A", "D", "D"})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []float64{0.6908813412299079, 1.0}, []string{"D-", "D"})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []float64{3.8, 2.5, 2.2, 3.8, 2.5}, []string{"A", "B-", "C+", "A", "B-"})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []float64{3.0, 3.7, 3.3, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "E", "E"})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []float64{1.0, 1.5, 2.0, 2.5, 3.0}, []string{"D", "C-", "C", "B-", "B"})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-"})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "D-", "D", "D+", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []float64{2.2000284044866794, 3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"C+", "A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 1.2224601670126722, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []float64{1.0, 2.0, 2.5, 3.0}, []string{"D", "C", "B-", "B"})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E", "A"})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []float64{3.7, 3.3, 2.3, 1.7, 1.3, 1.2224601670126722, 0.5}, []string{"A-", "B+", "C+", "C-", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 0.5}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []float64{0.8978243038752357, 2.0, 3.5, 2.5}, []string{"D", "C", "A-", "B-"})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []float64{1.0, 1.5, 2.0, 3.0971006642928387, 3.0}, []string{"D", "C-", "C", "B+", "B"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []float64{4.0, 3.9, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 0.8, 1.99, 1.7, 1.69, 1.3, 3.3462428245777955, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "D", "C", "C-", "C-", "D+", "A-", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []float64{3.0, 3.7, 3.3, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8, 1.0}, []string{"B", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "A-", "B", "D"})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "E", "E", "D"})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 1.7}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "C-"})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.3, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "D+", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "B"})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.2929830834956118, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "B"})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 2.29}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "D+", "C+"})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []float64{3.5, 3.7, 3.3, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3}, []string{"A-", "A-", "B+", "C+", "D+", "D+", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []float64{3.9, 3.8, 3.7, 1.412808394510622, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "C-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []float64{3.9, 3.8, 3.7, 1.412808394510622, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.4482181743363216, 2.993721077381442, 1.69, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "C-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "B-", "B", "C-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B"})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "E", "E", "D", "E"})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []float64{3.5, 3.7, 3.31, 2.3, 1.7, 1.3, 0.5}, []string{"A-", "A-", "A-", "C+", "C-", "D+", "D-"})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.6, 2.5, 2.4, 2.3, 2.189704692581822, 2.1, 2.9960109163522706, 2.1, 2.6}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "B", "C+", "B-"})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []float64{3.0, 3.7, 3.3, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []float64{3.7, 3.3, 2.3, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5}, []string{"A-", "B+", "C+", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 3.0, 0.7, 0.69, 0.0}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "B", "D-", "D-", "E"})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.838695609224668, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "B", "B-", "C+", "C", "C+", "A-", "B"})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.2929830834956118, 1.0, 1.7, 1.3, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "D-", "A+", "D", "A-", "B"})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.6024630952660888, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.29, 3.0, 2.99, 2.7, 2.69, 1.7, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "B+", "B", "B", "B-", "B-", "C-", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []float64{1.0, 1.881049945841771, 2.5, 3.0, 3.0}, []string{"D", "C", "B-", "B", "B"})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 2.29, 2.7490299294737928, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 2.29}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "C+", "B", "C-", "C-", "D+", "D-", "D-", "A+", "C+"})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []float64{1.3182890139016643, 1.0, 1.5, 2.0, 3.0971006642928387, 3.0}, []string{"C-", "D", "C-", "C", "B+", "B"})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.6}, []string{"A-", "C", "B-", "D-", "A", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B-"})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []float64{2.2000284044866794, 3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 2.94732785210108, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"C+", "A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 0.7, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "D-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 2.29}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "C+"})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 2.993721077381442, 2.29}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "B", "C+"})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 1.030006862889675}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "D+"})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "E", "A+"})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 0.2, 1.1, 1.5, 2.8}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B"})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []float64{3.5, 3.31, 2.3, 1.7, 2.414149158442383, 1.3, 0.5}, []string{"A-", "A-", "C+", "C-", "B-", "D+", "D-"})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 4.0, 1.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "A+", "D"})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "E", "A+"})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.838695609224668, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 2.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "B", "B-", "C+", "C", "C+", "A-", "B", "C"})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []float64{1.0, 1.5, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"D", "C-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 3.1, 3.7}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "B+", "A-"})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 1.7, 3.9}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "C-", "A"})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "B"})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.5280954091696397, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 0.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "D-"})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 1.29, 2.2498793154663708, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "D+", "C+", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A"})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.5, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"C-", "D", "B-", "C-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []float64{1.0, 1.881049945841771, 2.5, 3.0}, []string{"D", "C", "B-", "B"})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 0.69}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+", "D-"})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"C-", "D", "B-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []float64{3.9, 3.7, 2.332554814406929, 3.6, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []float64{1.0, 1.5, 2.0, 3.0, 1.5, 1.0}, []string{"D", "C-", "C", "B", "C-", "D"})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "B"})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []float64{1.0, 1.5, 2.0, 1.0713492306275594, 3.0}, []string{"D", "C-", "C", "D+", "B"})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []float64{3.5, 3.31, 2.3, 1.7, 3.0393262031459374, 2.414149158442383, 1.3, 0.5}, []string{"A-", "A-", "C+", "C-", "B+", "B-", "D+", "D-"})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []float64{3.7, 3.3, 1.0713492306275594, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5}, []string{"A-", "B+", "D+", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-"})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []float64{3.5, 3.31, 2.3, 1.7, 3.0393262031459374, 2.414149158442383, 1.3, 0.5, 2.3}, []string{"A-", "A-", "C+", "C-", "B+", "B-", "D+", "D-", "C+"})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.1, 3.3}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+", "B+"})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []float64{1.0, 1.2224601670126722, 2.5, 3.0}, []string{"D", "D+", "B-", "B"})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 2.9264230458450027, 2.9, 2.6, 2.5, 2.4, 2.3, 2.189704692581822, 2.1, 2.9960109163522706, 2.1, 2.6}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "B", "C+", "B-"})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 1.3400768003930403, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C-", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 0.69, 2.69}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+", "D-", "B-"})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"C-", "D", "B-", "C-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []float64{3.5, 3.7, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 2.993721077381442, 2.29}, []string{"A-", "A-", "B", "C+", "C-", "D+", "D+", "B", "C+"})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []float64{3.3, 2.3, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5}, []string{"B+", "C+", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []float64{3.5, 3.7, 2.4, 3.0, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 0.5}, []string{"A-", "A-", "B-", "B", "C-", "D+", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.7}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D+", "C-", "B-"})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "D", "E", "E", "D", "E"})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99, 1.030006862889675, 2.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "B", "D+", "B-"})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 3.2044213220205795, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"C-", "D", "B-", "C-", "B+", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 3.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "A-"})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 3.2, 2.3, 1.0, 1.7, 1.3, 1.0, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B+", "C+", "D", "C-", "D+", "D", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []float64{3.9, 1.5, 2.0, 3.0971006642928387, 3.0}, []string{"A", "C-", "C", "B+", "B"})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 0.7, 2.7490299294737928, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 2.29}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "D-", "B", "C-", "C-", "D+", "D-", "D-", "A+", "C+"})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []float64{3.7, 3.3, 1.0713492306275594, 1.7, 1.2224601670126722, 0.5, 0.5, 1.0713492306275594, 1.0713492306275594, 1.0713492306275594}, []string{"A-", "B+", "D+", "C-", "D+", "D-", "D-", "D+", "D+", "D+"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.6349678796413173, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.6}, []string{"A-", "C", "B-", "D-", "A", "A", "C+", "D+", "D+", "B+", "D-", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B-"})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []float64{3.0, 2.7, 1.2, 2.838695609224668, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.5}, []string{"B", "B-", "D+", "B", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 3.2, 2.3, 1.0, 1.7, 1.3, 0.5280954091696397, 1.0, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 3.7}, []string{"B", "A-", "B+", "B+", "C", "B+", "C+", "D", "C-", "D+", "D-", "D", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "A-"})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D+", "C-"})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.69, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []float64{3.0, 2.7, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.993721077381442, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []float64{1.3182890139016643, 1.0, 1.5, 3.0971006642928387, 3.0}, []string{"C-", "D", "C-", "B+", "B"})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []float64{3.9, 2.9, 3.8, 3.7, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1, 2.0}, []string{"A", "B", "A", "A-", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C-", "C+", "C+", "C"})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []float64{3.5, 3.7, 3.0, 1.7, 1.3, 1.2224601670126722, 2.993721077381442, 2.29}, []string{"A-", "A-", "B", "C-", "D+", "D+", "B", "C+"})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []float64{2.1, 3.0, 2.29, 1.2, 2.5, 3.9, 2.9, 1.4717072828761908, 3.8, 3.8, 2.2, 0.7, 2.6123925604631633, 2.6725566512853307, 3.5, 2.8, 1.1, 1.5}, []string{"C+", "B", "C+", "D+", "B-", "A", "B", "C-", "A", "A", "C+", "D-", "B-", "B-", "A-", "B", "D+", "C-"})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []float64{4.0, 2.4, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 3.047672353247607, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "B-", "A", "A", "A-", "A-", "C+", "B", "B+", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 0.5}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "D-"})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []float64{2.043633551545988, 1.0, 1.881049945841771, 2.5, 3.0, 3.0, 2.5}, []string{"C+", "D", "C", "B-", "B", "B", "B-"})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.4717072828761908, 1.3309410838150897, 2.8, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C-", "C-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 2.3, 3.5}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "B+", "C+", "A-"})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 0.7, 2.7490299294737928, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 2.29, 3.7}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "D-", "B", "C-", "C-", "D+", "D-", "D-", "A+", "C+", "A-"})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "D", "E", "E", "E", "E", "E", "E"})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []float64{4.0, 3.9, 3.8, 3.7, 1.9, 2.2, 3.0, 2.99, 2.69, 2.3, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69}, []string{"A+", "A", "A", "A-", "C", "C+", "B", "B", "B-", "C+", "C", "C-", "C-", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 2.414149158442383, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 0.69, 2.69}, []string{"A+", "A-", "A", "A", "B-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+", "D-", "B-"})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 0.69, 0.0, 3.29, 1.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "D-", "E", "B+", "C-"})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 2.5, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "B-", "C-"})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 1.3400768003930403, 2.2, 0.7, 1.7, 3.5, 0.8303060165253497, 2.8, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C-", "C+", "D-", "C-", "A-", "D", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []float64{3.5, 3.7, 3.3, 2.3, 1.3, 1.2224601670126722, 3.3}, []string{"A-", "A-", "B+", "C+", "D+", "D+", "B+"})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []float64{3.419989154143125, 3.9, 3.8, 3.047672353247607, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "B+", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 0.5}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D-", "A+", "D", "A-", "D-"})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []float64{2.7479657547962595, 3.7, 3.3, 1.0713492306275594, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5, 1.7}, []string{"B", "A-", "B+", "D+", "C-", "D+", "D+", "D-", "D-", "C-"})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0}, []string{"E", "E", "E", "E", "E", "D", "E", "E", "E", "D"})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []float64{3.9, 3.8, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 2.9264230458450027, 2.9, 2.6, 2.5, 2.4, 2.3, 2.1, 2.9960109163522706, 2.1, 2.6}, []string{"A", "A", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "B", "C+", "B-"})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.16537526446513184, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-"})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []float64{3.9, 3.8, 3.047672353247607, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A", "A", "B+", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.838695609224668, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 2.0, 3.2}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "B", "B-", "C+", "C", "C+", "A-", "B", "C", "B+"})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []float64{3.0, 2.838695609224668, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.2929830834956118, 1.0, 3.0393262031459374, 1.7, 1.3, 0.5, 4.0, 3.5, 2.8}, []string{"B", "B", "A-", "B+", "B+", "C", "B-", "C+", "D", "B+", "C-", "D+", "D-", "A+", "A-", "B"})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "D", "E", "E", "D", "E", "E"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 3.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B", "B"})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []float64{1.0, 3.0, 1.0}, []string{"D", "B", "D"})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []float64{2.94732785210108, 1.0, 1.5, 0.6024630952660888, 2.5, 3.0, 1.5}, []string{"B", "D", "C-", "D-", "B-", "B", "C-"})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.6443196954911485, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []float64{1.0, 1.5, 2.0, 2.5}, []string{"D", "C-", "C", "B-"})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.3366068405610493, 4.0, 1.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "B"})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.37420880401780154, 0.7, 2.3158336467557668, 4.0, 2.2000284044866794, 0.1, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "B-", "A+", "C+", "D-", "C-", "A-", "B", "C+", "C-"})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []float64{4.0, 4.0, 4.0, 4.0, 3.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "B", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 1.9024809748427238, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "C", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.5, 0.7538009542820233, 3.5, 0.5}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D-", "D", "A-", "D-"})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.0}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "E"})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []float64{1.0, 1.881049945841771, 3.0, 3.0}, []string{"D", "C", "B", "B"})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 0.69, 3.29, 1.7, 2.998584120230233}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "D-", "B+", "C-", "B"})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.043633551545988}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+"})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []float64{3.7, 3.3, 1.0713492306275594, 1.7, 1.2224601670126722, 0.5, 0.5, 1.0713492306275594, 1.0713492306275594, 1.0713492306275594, 1.0713492306275594}, []string{"A-", "B+", "D+", "C-", "D+", "D-", "D-", "D+", "D+", "D+", "D+"})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 1.2483422075359947, 2.1, 3.5, 3.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "D+", "C+", "A-", "B"})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 1.3}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "D+"})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []float64{2.1, 3.0, 2.7, 3.29, 2.5, 3.9, 2.9, 3.8, 1.3766908365914055, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 2.5, 1.5, 1.7, 2.7}, []string{"C+", "B", "B-", "B+", "B-", "A", "B", "A", "C-", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "B-", "C-", "C-", "B-"})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.5280954091696397, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 0.7}, []string{"B", "A-", "B+", "B+", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "D-"})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.8, 0.7, 0.69, 0.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "C", "D-", "D-", "E"})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.7, 3.5, 3.2, 0.9, 2.6, 0.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D"})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 1.1233080679845426, 2.1, 3.5, 3.0, 3.0, 3.2}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "D+", "C+", "A-", "B", "B", "B+"})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 3.4858244182755054, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "A-", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D+", "C-"})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 3.080798248603921, 2.29}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "D+", "B+", "C+"})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.7, 3.5, 3.2, 0.9, 2.6, 0.9, 3.8}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D", "A"})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.1, 3.5, 3.2, 0.9, 2.6, 0.9, 3.8}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D", "A"})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []float64{3.5, 3.31, 2.3, 2.414149158442383, 1.3, 0.5}, []string{"A-", "A-", "C+", "B-", "D+", "D-"})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 1.9024809748427238, 3.2, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "C", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 3.0, 2.8, 1.7, 2.1, 0.7, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "B", "B", "C-", "C+", "D-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []float64{1.3182890139016643, 1.0, 1.5, 3.0971006642928387, 3.3462428245777955, 2.043633551545988}, []string{"C-", "D", "C-", "B+", "A-", "C+"})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "E", "E", "D", "D", "E"})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.4942934301549318, 2.0, 1.3, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 0.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "D+", "C-", "D+", "D+", "D-", "D-", "E", "B+", "D-"})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []float64{1.0, 1.881049945841771, 3.0, 3.0, 3.0, 3.0}, []string{"D", "C", "B", "B", "B", "B"})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []float64{2.043633551545988, 3.2044213220205795, 1.0, 1.881049945841771, 2.4482181743363216, 2.5, 3.0, 3.0, 1.0}, []string{"C+", "B+", "D", "C", "B-", "B-", "B", "B", "D"})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{2.043633551545988, 3.2044213220205795, 1.0, 3.235565911123312, 2.4482181743363216, 2.5, 3.0, 3.0, 1.0, 3.0971006642928387}, []string{"C+", "B+", "D", "B+", "B-", "B-", "B", "B", "D", "B+"})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []float64{3.5, 3.7, 3.31, 2.3, 1.7, 0.5}, []string{"A-", "A-", "A-", "C+", "C-", "D-"})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []float64{3.9, 1.5, 2.0, 3.0971006642928387}, []string{"A", "C-", "C", "B+"})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 2.8, 4.0, 0.69}, []string{"A+", "A-", "A", "A", "A-", "C+", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "B", "A+", "D-"})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A"})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 2.454327070298727, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 1.5, 3.8}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "B-", "C-", "B-", "A-", "B", "D-", "D+", "C-", "A"})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "A"})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []float64{4.0, 3.5182986408219863, 3.9, 3.7, 3.31, 2.2, 3.0, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69}, []string{"A+", "A-", "A", "A-", "A-", "C+", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.043633551545988, 2.3}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+", "C+"})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 0.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "D-"})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []float64{1.9668475553120521, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 2.29}, []string{"C", "A-", "B-", "B", "C+", "C-", "D+", "D+", "D+", "C+"})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 2.6857608570289546, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 2.8, 4.0, 0.69}, []string{"A+", "A-", "A", "A", "A-", "C+", "B-", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "B", "A+", "D-"})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 2.5, 1.5, 0.7}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "B-", "C-", "D-"})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "B", "D-", "D+", "C-", "C-"})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.7, 3.5, 3.2, 0.26710445034477154, 0.9, 2.6, 0.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D-", "D", "B-", "D"})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 3.8}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A"})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []float64{2.043633551545988, 3.2044213220205795, 1.0, 1.881049945841771, 2.4482181743363216, 2.5, 3.29, 3.0, 3.0, 1.0, 2.5, 1.206920288916757, 2.043633551545988}, []string{"C+", "B+", "D", "C", "B-", "B-", "B+", "B", "B", "D", "B-", "D+", "C+"})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []float64{3.5, 3.31, 2.3, 1.7, 2.414149158442383, 1.3, 0.37420880401780154, 0.5}, []string{"A-", "A-", "C+", "C-", "B-", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []float64{3.9, 3.8, 3.7, 3.0119324827406504, 3.5, 3.4, 3.3, 3.5, 3.1, 2.9264230458450027, 2.9, 2.6, 2.5, 2.4, 2.3, 2.189704692581822, 2.1, 2.9960109163522706, 2.1, 2.6, 3.7}, []string{"A", "A", "A-", "B+", "A-", "A-", "B+", "A-", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "B", "C+", "B-", "A-"})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []float64{3.9, 2.838695609224668, 3.7, 1.412808394510622, 3.6, 2.425245250943626, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "B", "A-", "C-", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 3.080798248603921, 2.29, 1.7}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "D+", "B+", "C+", "C-"})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 0.2, 1.1, 1.5, 2.8}, []string{"B", "B-", "D+", "B-", "A", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B"})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 1.29, 2.2498793154663708, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 3.9}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "D+", "C+", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "A"})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.838695609224668, 2.6123925604631633, 2.3692136333889335, 2.1, 2.0, 2.1, 3.5, 3.0, 2.0, 3.2}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "B", "B-", "B-", "C+", "C", "C+", "A-", "B", "C", "B+"})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 1.4025534297404372, 2.8, 4.0, 0.69, 0.7}, []string{"A+", "A-", "A", "A", "A-", "C+", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "C-", "B", "A+", "D-", "D-"})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []float64{2.1, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.5, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 1.5, 1.7}, []string{"C+", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "C-", "C-"})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []float64{2.043633551545988, 1.0, 1.881049945841771, 2.5, 3.0, 3.0, 2.993721077381442, 2.5}, []string{"C+", "D", "C", "B-", "B", "B", "B", "B-"})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7215631368275308, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []float64{3.5, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"A-", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0, 0.69, 2.69, 0.7}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+", "D-", "B-", "D-"})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 3.1731023658243744, 0.7, 0.0, 0.3366068405610493, 4.0, 1.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "B+", "D-", "E", "D-", "A+", "C-", "B"})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []float64{3.5, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 2.454327070298727, 1.5, 2.7}, []string{"A-", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "B-", "C-", "B-"})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "E", "E", "D", "D", "E", "E"})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.99, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "A"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []float64{2.1, 3.0, 2.7, 3.29, 2.5, 3.9, 2.9, 3.8, 1.3766908365914055, 2.2, 0.7, 0.9001199916022925, 1.7, 2.6725566512853307, 2.8, 0.5, 1.1, 1.2483422075359947, 3.3294603781164254, 1.5, 1.7, 2.7}, []string{"C+", "B", "B-", "B+", "B-", "A", "B", "A", "C-", "C+", "D-", "D", "C-", "B-", "B", "D-", "D+", "D+", "A-", "C-", "C-", "B-"})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 2.0, 3.0971006642928387, 3.0, 1.5, 2.0}, []string{"C-", "D", "B-", "C-", "C", "B+", "B", "C-", "C"})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{2.9, 3.8, 3.7, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1, 2.0}, []string{"B", "A", "A-", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C-", "C+", "C+", "C"})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6263853162588617, 3.6, 3.5, 3.4, 3.3, 1.9024809748427238, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "A-", "B+", "C", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 1.29, 2.2498793154663708, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.16537526446513184, 3.9, 3.9, 3.8, 2.0}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "D+", "C+", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "D-", "A", "A", "A", "C"})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 3.2044213220205795, 2.0, 3.0971006642928387, 3.0}, []string{"C-", "D", "B-", "C-", "B+", "C", "B+", "B"})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []float64{3.9, 3.8, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 2.9264230458450027, 2.9, 2.6, 2.5, 2.4, 2.3, 2.1, 2.9960109163522706, 2.1, 2.7490299294737928, 2.6}, []string{"A", "A", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "B", "C+", "B", "B-"})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []float64{3.419989154143125, 3.9, 3.8, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 2.29, 3.2, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "C+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5, 1.7, 1.7}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "B", "D-", "D+", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []float64{3.5, 3.7, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 2.3}, []string{"A-", "A-", "C+", "C+", "D+", "D+", "D+", "D-", "B+", "C+"})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.4482181743363216, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.0}, []string{"B", "A-", "B+", "B+", "C", "B-", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "E"})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []float64{1.0, 1.881049945841771, 3.0}, []string{"D", "C", "B"})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.1, 2.3}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+", "C+"})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []float64{3.9, 2.838695609224668, 3.7, 1.412808394510622, 3.6, 2.425245250943626, 1.030006862889675, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "B", "A-", "C-", "A-", "B-", "D+", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []float64{4.0, 2.4, 3.9, 3.8, 3.7, 2.7490299294737928, 3.31, 2.2, 3.0, 3.047672353247607, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "B-", "A", "A", "A-", "B", "A-", "C+", "B", "B+", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.993721077381442, 2.7, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.1881522074720121, 3.5, 2.8, 0.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "D+", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []float64{3.5, 3.31, 2.414149158442383, 1.3, 0.5}, []string{"A-", "A-", "B-", "D+", "D-"})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []float64{3.5, 3.7, 3.31, 2.3, 1.7, 0.5, 3.7}, []string{"A-", "A-", "A-", "C+", "C-", "D-", "A-"})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []float64{3.5, 3.7, 3.3, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 3.3}, []string{"A-", "A-", "B+", "C+", "D+", "D+", "D+", "D-", "B+", "B+"})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []float64{1.0, 3.0, 0.8739782337156561, 1.0, 3.0}, []string{"D", "B", "D", "D", "B"})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.4482181743363216, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.0, 2.2000284044866794}, []string{"B", "A-", "B+", "B+", "C", "B-", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "E", "C+"})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.6443196954911485, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 1.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "C"})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []float64{4.0, 3.9, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 0.8, 1.99, 1.7, 1.69, 1.3, 3.3462428245777955, 1.29, 0.7, 0.69, 0.0, 1.7, 4.0}, []string{"A+", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "D", "C", "C-", "C-", "D+", "A-", "D+", "D-", "D-", "E", "C-", "A+"})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []float64{1.9668475553120521, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 3.249138830564843, 1.2678826261426561, 2.29}, []string{"C", "A-", "B-", "B", "C+", "C-", "D+", "D+", "B+", "D+", "C+"})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []float64{3.7, 3.3, 1.0713492306275594, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5, 1.7, 1.7}, []string{"A-", "B+", "D+", "C-", "D+", "D+", "D-", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []float64{4.0, 1.412808394510622, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.99, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.8, 1.99}, []string{"A+", "C-", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "A", "C"})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []float64{3.3, 2.3, 2.554255700651047, 1.3, 1.2224601670126722, 0.5, 0.5}, []string{"B+", "C+", "B-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "E", "A+"})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []float64{2.1, 3.0, 2.29, 1.2, 2.5, 3.9, 2.9, 1.4717072828761908, 3.8, 3.8, 2.2, 0.7, 2.6123925604631633, 2.6725566512853307, 3.5, 2.8, 1.1, 3.8, 1.5, 3.9}, []string{"C+", "B", "C+", "D+", "B-", "A", "B", "C-", "A", "A", "C+", "D-", "B-", "B-", "A-", "B", "D+", "A", "C-", "A"})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.5, 0.7538009542820233, 3.5, 0.5, 1.0}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D-", "D", "A-", "D-", "D"})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []float64{0.6783459873904134, 3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8}, []string{"D-", "B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "B"})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 0.2, 1.1, 1.5, 2.8, 1.7, 2.8}, []string{"B", "B-", "D+", "B-", "A", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B", "C-", "B"})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 1.0, 1.7, 1.3, 0.0, 0.7215631368275308, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "D", "C-", "D+", "E", "D", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []float64{3.9, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 3.0, 2.332554814406929}, []string{"A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B", "B", "B-"})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.7, 3.5, 3.2, 0.9, 2.6, 0.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D"})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []float64{3.5, 1.3182890139016643, 3.419989154143125, 2.3, 1.7, 1.3, 0.5, 3.5}, []string{"A-", "C-", "A-", "C+", "C-", "D+", "D-", "A-"})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []float64{4.0, 3.9, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 0.8, 1.99, 1.7, 1.69, 1.3, 3.3462428245777955, 1.29, 0.7, 0.16537526446513184, 0.69, 0.0, 1.7, 4.0}, []string{"A+", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "D", "C", "C-", "C-", "D+", "A-", "D+", "D-", "D-", "D-", "E", "C-", "A+"})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 0.5, 3.8}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "D-", "A"})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 1.1, 1.5, 1.1}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D+", "C-", "D+"})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 1.29, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "D+", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []float64{3.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"B", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 2.5791180489638474, 3.5, 2.8, 0.5, 1.5, 2.5791180489638474}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "B-", "A-", "B", "D-", "C-", "B-"})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.8, 0.7, 3.2161491635823385, 0.69, 0.0, 3.5182986408219863}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "C", "D-", "B+", "D-", "E", "A-"})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []float64{3.31, 1.3}, []string{"A-", "D+"})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C+", "D-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []float64{2.9, 3.8, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1, 2.0}, []string{"B", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C-", "C+", "C+", "C"})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.4}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-"})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "B", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 0.7, 0.69}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D-", "D-"})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 3.2850149822546646, 2.6, 2.5, 2.4, 2.838695609224668, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B+", "B-", "B-", "B-", "B", "B-", "C+", "C", "C+", "A-", "B"})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []float64{2.6710277272069116, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 2.3, 3.5}, []string{"B-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "B+", "C+", "A-"})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.69, 3.8, 3.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "A", "B"})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 1.0, 0.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "D", "E"})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []float64{3.5, 3.7, 3.3, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 3.3, 3.3}, []string{"A-", "A-", "B+", "C+", "D+", "D+", "D+", "D-", "B+", "B+", "B+"})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []float64{2.9, 3.8, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1}, []string{"B", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C-", "C+", "C+"})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []float64{3.419989154143125, 1.2224601670126722, 2.5, 3.0}, []string{"A-", "D+", "B-", "B"})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.7, 3.5, 3.2, 0.9, 2.6, 0.9, 3.8}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D", "A"})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []float64{1.99, 3.31, 2.3, 1.7, 2.414149158442383, 1.3, 0.37420880401780154, 0.5}, []string{"C", "A-", "C+", "C-", "B-", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0, 2.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "B", "C", "A+", "A+"})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []float64{3.9, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 3.2226680762740982, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 3.0, 2.332554814406929}, []string{"A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B+", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B", "B", "B-"})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []float64{2.1, 3.0, 2.29, 2.5, 3.9, 2.9, 1.4717072828761908, 3.8, 3.8, 2.2, 0.7, 2.6123925604631633, 2.6725566512853307, 3.5, 2.8, 1.1, 3.8, 1.5, 3.9}, []string{"C+", "B", "C+", "B-", "A", "B", "C-", "A", "A", "C+", "D-", "B-", "B-", "A-", "B", "D+", "A", "C-", "A"})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5, 1.7, 1.7}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C", "B", "D-", "D+", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []float64{3.9, 2.838695609224668, 3.7, 1.412808394510622, 3.6, 2.425245250943626, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.5, 2.3, 2.2, 1.5325209065428986, 2.0, 2.1}, []string{"A", "B", "A-", "C-", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C-", "C", "C+"})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 0.2, 1.1, 1.5, 2.8, 2.8}, []string{"B", "B-", "D+", "B-", "A", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B", "B"})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []float64{2.043633551545988, 1.0, 1.881049945841771, 2.5, 3.0, 3.0, 2.5, 2.5, 1.881049945841771}, []string{"C+", "D", "C", "B-", "B", "B", "B-", "B-", "C"})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []float64{1.0, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"D", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []float64{1.3182890139016643, 1.5, 3.0971006642928387, 3.0, 3.0}, []string{"C-", "C-", "B+", "B", "B"})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "B", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []float64{3.3, 2.3, 2.554255700651047, 1.3, 1.2224601670126722, 0.5945444635755677, 0.5}, []string{"B+", "C+", "B-", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "A"})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.69, 3.8, 3.0, 3.7}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "A", "B", "A-"})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []float64{3.5, 3.7, 3.31, 2.3, 0.6443196954911485, 0.5}, []string{"A-", "A-", "A-", "C+", "D-", "D-"})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 2.0, 0.0, 1.0, 1.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "D", "E", "E", "C", "E", "D", "D", "E"})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 3.0, 2.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "B", "C", "A+", "A+"})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.4, 1.9024809748427238, 3.2, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "C", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.7, 1.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D+", "C-", "B-", "C"})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 2.8, 4.0, 0.69, 0.16537526446513184}, []string{"A+", "A-", "A", "A", "A-", "C+", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "B", "A+", "D-", "D-"})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.1, 2.9264230458450027, 2.719778175131103, 2.9, 2.6, 2.5, 1.4942934301549318, 2.3, 2.189704692581822, 2.1, 2.9960109163522706, 2.1, 2.6}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B", "B", "B", "B-", "B-", "C-", "C+", "C+", "C+", "B", "C+", "B-"})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.4942934301549318, 1.3, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 0.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "D+", "C-", "D+", "D+", "D-", "D-", "E", "B+", "D-"})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 1.6577131324142091}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "C-"})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []float64{3.0, 2.7, 0.8808755499445509, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.121783346183994, 2.8, 1.1, 1.5, 1.1}, []string{"B", "B-", "D", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "B+", "B", "D+", "C-", "D+"})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []float64{2.043633551545988, 1.0, 1.881049945841771, 2.5, 3.0, 1.99, 2.5}, []string{"C+", "D", "C", "B-", "B", "C", "B-"})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []float64{3.5, 3.7, 3.3, 2.2238633640026535, 1.7, 1.3, 1.2224601670126722, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []float64{1.2224601670126722, 1.3182890139016643, 1.0, 2.6655371591635912, 1.5, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"D+", "C-", "D", "B-", "C-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 2.639048628440995, 2.3, 3.5, 3.3}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "B-", "C+", "A-", "B+"})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 2.0, 3.0971006642928387, 2.9956659324039956, 3.0, 1.5}, []string{"C-", "D", "B-", "C-", "C", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []float64{3.5, 3.31, 0.9001199916022925, 1.7, 2.414149158442383, 1.3, 0.5}, []string{"A-", "A-", "D", "C-", "B-", "D+", "D-"})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.0103930084376698, 2.043633551545988}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+", "C+"})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []float64{3.9, 1.5, 2.0, 2.0712218926716566, 2.189704692581822, 3.0}, []string{"A", "C-", "C", "C+", "C+", "B"})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 1.2, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "D+", "D+", "C-"})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []float64{3.5, 3.7, 3.3, 2.3, 1.1, 1.3, 1.2224601670126722, 1.0713492306275594, 0.5, 3.3, 3.3}, []string{"A-", "A-", "B+", "C+", "D+", "D+", "D+", "D+", "D-", "B+", "B+"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []float64{4.0, 2.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0, 4.0}, []string{"A+", "C", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "E", "A+", "A+"})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []float64{1.0, 1.1881522074720121, 1.5, 0.16537526446513184, 1.0713492306275594, 3.0}, []string{"D", "D+", "C-", "D-", "D+", "B"})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []float64{2.9, 3.8, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.205080232189883, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1, 2.0}, []string{"B", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "C+", "B-", "B-", "B-", "C+", "C-", "C+", "C+", "C"})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.1881522074720121, 3.5, 2.8, 0.7, 0.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "D+", "A-", "B", "D-", "D-", "C-"})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []float64{2.043633551545988, 1.0, 2.5, 3.0, 3.0, 2.993721077381442, 2.5}, []string{"C+", "D", "B-", "B", "B", "B", "B-"})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.043633551545988, 3.3}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+", "B+"})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []float64{3.0, 3.7, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794}, []string{"B", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+"})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.8, 1.99}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E", "A", "C"})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 0.9691572725767021, 2.0103930084376698, 2.043633551545988, 1.1}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "D", "C+", "C+", "D+"})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 3.0, 0.7, 0.69, 0.0, 3.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "B", "D-", "D-", "E", "A-"})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []float64{3.9, 3.8, 3.7, 3.6, 3.4, 1.8, 3.1, 2.9264230458450027, 2.9, 2.6, 2.5, 2.4, 2.3, 2.189704692581822, 2.1, 2.9960109163522706, 2.1, 2.6, 3.2}, []string{"A", "A", "A-", "A-", "A-", "C", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "B", "C+", "B-", "B+"})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 2.203191217733748, 0.7, 0.69, 4.0, 0.69, 2.69, 0.7}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "C+", "D-", "D-", "A+", "D-", "B-", "D-"})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []float64{2.94732785210108, 1.0, 1.5, 0.6024630952660888, 1.5}, []string{"B", "D", "C-", "D-", "C-"})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []float64{3.9, 3.8, 3.7, 1.412808394510622, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.7, 2.6, 2.5, 2.3, 2.4482181743363216, 2.993721077381442, 1.69, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "C-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B-", "B-", "B-", "C+", "B-", "B", "C-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.8, 0.7, 3.2161491635823385, 0.69, 0.0, 3.5182986408219863, 1.99}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "C", "D-", "B+", "D-", "E", "A-", "C"})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []float64{1.0, 1.263385280762345, 2.5, 3.0}, []string{"D", "D+", "B-", "B"})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.993721077381442, 2.7, 3.270902875881634, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B+", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []float64{1.3182890139016643, 1.3182890139016643, 1.0, 1.5, 3.0971006642928387, 3.3462428245777955, 2.043633551545988, 3.0971006642928387}, []string{"C-", "C-", "D", "C-", "B+", "A-", "C+", "B+"})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []float64{3.0, 2.7, 1.2, 2.5, 1.946120157163334, 3.9, 2.9, 3.8, 2.2, 2.0, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5, 1.7, 1.7}, []string{"B", "B-", "D+", "B-", "C", "A", "B", "A", "C+", "C", "C", "B", "D-", "D+", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 1.6, 3.31, 2.2, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 1.4025534297404372, 2.8, 4.0, 0.69, 0.7, 3.8}, []string{"A+", "A-", "A", "A", "C-", "A-", "C+", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "C-", "B", "A+", "D-", "D-", "A"})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.7, 1.9668475553120521, 0.7, 0.5, 0.7538009542820233, 3.5, 0.5, 1.0}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "C-", "C", "D-", "D-", "D", "A-", "D-", "D"})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.0103930084376698, 2.043633551545988, 2.902011925364104}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+", "C+", "B"})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 2.29, 3.2, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.8}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "C+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A"})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.6489776323698395, 2.0, 1.99, 1.7, 1.69, 1.3, 2.902011925364104, 1.29, 0.7, 0.69, 1.3}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "B-", "C", "C", "C-", "C-", "D+", "B", "D+", "D-", "D-", "D+"})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []float64{3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99, 1.030006862889675, 2.7}, []string{"A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "B", "D+", "B-"})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []float64{3.5, 3.7, 3.348950994615779, 3.0, 0.9691572725767021, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 0.5}, []string{"A-", "A-", "A-", "B", "D", "C-", "D+", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 3.2146219064289436, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.8, 0.7, 3.2161491635823385, 0.69, 0.0, 3.5182986408219863}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B+", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "C", "D-", "B+", "D-", "E", "A-"})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []float64{3.5, 3.7, 2.4, 3.0, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 0.5, 1.3}, []string{"A-", "A-", "B-", "B", "C-", "D+", "D+", "D+", "D-", "D+"})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []float64{1.9668475553120521, 3.31, 1.3}, []string{"C", "A-", "D+"})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 2.9150760618856877, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 0.2, 0.7, 0.69, 1.7, 3.9, 3.8}, []string{"A+", "A-", "A", "A", "A-", "B", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D-", "D-", "D-", "C-", "A", "A"})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.0, 1.7, 3.0, 1.9, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C", "C-", "B", "C", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 1.0, 3.29, 3.0, 2.99, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 2.6710277272069116, 3.29, 1.7, 2.998584120230233}, []string{"A-", "A", "A", "A-", "A-", "D", "B+", "B", "B", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "B-", "B+", "C-", "B"})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []float64{2.0712218926716566, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 2.7490299294737928, 0.5, 1.1, 1.5}, []string{"C+", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []float64{0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}, []string{"E", "E", "D", "E", "E", "E", "E", "E", "E", "E", "E", "E"})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []float64{0.8978243038752357, 2.0, 3.5, 2.5, 0.8978243038752357}, []string{"D", "C", "A-", "B-", "D"})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []float64{3.9, 3.8, 3.7, 1.412808394510622, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.4482181743363216, 2.993721077381442, 1.69, 2.1, 2.0, 2.1, 2.1}, []string{"A", "A", "A-", "C-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "B-", "B", "C-", "C+", "C", "C+", "C+"})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []float64{3.0, 3.7, 1.99, 3.235565911123312, 2.0, 2.7, 2.3, 3.1485969428313334, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 1.4688539918270502, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794}, []string{"B", "A-", "C", "B+", "C", "B-", "C+", "B+", "D", "C-", "D+", "E", "D-", "D-", "C-", "A+", "C+", "C-", "A-", "B", "C+"})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []float64{4.0, 3.419989154143125, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 2.6725566512853307, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "B-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 1.3789072873793673, 3.0971006642928387, 2.9956659324039956, 3.0, 1.5}, []string{"C-", "D", "B-", "C-", "C-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []float64{3.419989154143125, 3.9, 3.8, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.332554814406929, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A-", "A", "A", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "B-", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []float64{3.6, 1.9, 2.7, 0.5, 2.0712218926716566, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 3.0, 2.8, 1.7, 2.1, 0.7, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "C+", "B-", "A", "C+", "D+", "D+", "B+", "B", "B", "C-", "C+", "D-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 1.3400768003930403, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.113737392762231, 2.29, 1.99, 1.69, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "A", "A", "C-", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C+", "C", "C-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []float64{3.0, 2.7, 1.2, 3.3, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.6024630952660888, 1.5}, []string{"B", "B-", "D+", "B+", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 0.8464206380027806, 3.29, 1.7, 2.998584120230233}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "C+", "C+", "D+", "C", "C-", "D+", "B", "D+", "D-", "D", "B+", "C-", "B"})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []float64{1.69, 3.6, 1.9, 2.7, 3.8, 2.5, 3.9, 3.292871927273891, 3.7273486311622666, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"C-", "A-", "C", "B-", "A", "B-", "A", "B+", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []float64{3.5, 3.7, 3.729335367128124, 3.3, 2.3, 1.7, 1.3, 0.5, 3.5}, []string{"A-", "A-", "A", "B+", "C+", "C-", "D+", "D-", "A-"})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.69, 4.0, 0.69}, []string{"A+", "A-", "A", "A", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "A+", "D-"})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.7, 1.0, 1.7, 1.3, 0.0, 0.7215631368275308, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "B+", "B+", "B-", "D", "C-", "D+", "E", "D", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []float64{3.7, 3.3, 0.8739782337156561, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5, 1.7, 1.7, 0.5}, []string{"A-", "B+", "D", "C-", "D+", "D+", "D-", "D-", "C-", "C-", "D-"})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []float64{3.7, 3.3, 2.3, 1.7, 1.3, 1.2224601670126722}, []string{"A-", "B+", "C+", "C-", "D+", "D+"})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "A", "C+", "C", "C-", "C", "B", "D-", "D+", "C-", "C-"})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []float64{3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 0.6902591077409321, 3.29, 3.9, 2.99, 1.030006862889675, 2.7}, []string{"A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "D-", "B+", "A", "B", "D+", "B-"})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []float64{3.0, 4.0, 4.0, 3.0, 4.0, 4.0, 0.0, 4.0}, []string{"B", "A+", "A+", "B", "A+", "A+", "E", "A+"})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []float64{3.7, 3.3, 0.8739782337156561, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5, 1.7, 1.7}, []string{"A-", "B+", "D", "C-", "D+", "D+", "D-", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []float64{1.3182890139016643, 1.3182890139016643, 1.0, 1.5, 0.6349678796413173, 3.3462428245777955, 2.043633551545988, 1.0}, []string{"C-", "C-", "D", "C-", "D-", "A-", "C+", "D"})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []float64{1.0, 0.7215631368275308, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"D", "D", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []float64{3.5, 3.7, 2.4, 3.0, 1.2, 2.3179104838175766, 1.7, 1.3, 1.2224601670126722, 1.2678826261426561, 2.29}, []string{"A-", "A-", "B-", "B", "D+", "B-", "C-", "D+", "D+", "D+", "C+"})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 0.7538009542820233, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "D", "D+", "D+", "D-", "D-", "E", "B+", "A", "B"})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 0.7, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 1.7}, []string{"A-", "C", "B-", "D-", "A", "D-", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "C-"})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []float64{3.7, 3.3, 2.3, 1.7, 1.881049945841771, 1.3, 0.5}, []string{"A-", "B+", "C+", "C-", "C", "D+", "D-"})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 1.3182890139016643, 2.9, 3.8, 2.2, 2.0, 1.7, 1.1881522074720121, 3.5, 2.8, 0.5, 1.5}, []string{"B", "B-", "D+", "B-", "A", "C-", "B", "A", "C+", "C", "C-", "D+", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 0.5, 3.5}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D-", "A+", "D", "A-", "D-", "A-"})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []float64{3.5, 3.7, 2.4, 3.0, 3.4414716753892725, 2.3, 1.7, 3.6263853162588617, 2.7013520203526418, 1.2224601670126722, 2.29}, []string{"A-", "A-", "B-", "B", "A-", "C+", "C-", "A-", "B", "D+", "C+"})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []float64{3.0, 2.7, 1.2, 2.5, 1.229045501888098, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.1881522074720121, 3.5, 2.8, 0.5, 1.5}, []string{"B", "B-", "D+", "B-", "D+", "A", "B", "A", "C+", "C", "C-", "D+", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.2, 1.5, 3.0393262031459374, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "D-", "D", "D+", "C-", "B+", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []float64{3.5, 3.7, 2.4, 3.0, 2.3, 1.7, 1.3, 1.2224601670126722, 2.29, 1.2224601670126722}, []string{"A-", "A-", "B-", "B", "C+", "C-", "D+", "D+", "C+", "D+"})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []float64{3.0, 2.7, 1.2, 2.5, 2.9, 3.8, 2.2, 2.49630909276324, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5, 1.7, 1.7}, []string{"B", "B-", "D+", "B-", "B", "A", "C+", "B-", "C", "B", "D-", "D+", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []float64{4.0, 1.412808394510622, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.9029418657170252, 1.99, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.8, 1.99, 3.8}, []string{"A+", "C-", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "A", "C", "A"})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []float64{1.0, 2.6655371591635912, 1.5, 2.0, 3.0971006642928387, 3.0, 1.5}, []string{"D", "B-", "C-", "C", "B+", "B", "C-"})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []float64{3.0, 2.7, 0.8808755499445509, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.121783346183994, 2.8, 1.1, 1.5, 1.1, 3.121783346183994}, []string{"B", "B-", "D", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "B+", "B", "D+", "C-", "D+", "B+"})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []float64{4.0, 2.5, 2.4, 3.9, 3.7, 3.31, 2.2, 3.0, 3.047672353247607, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 2.425245250943626, 0.7, 0.69, 0.0}, []string{"A+", "B-", "B-", "A", "A-", "A-", "C+", "B", "B+", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "B-", "D-", "D-", "E"})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.6489776323698395, 2.0, 1.99, 1.7, 1.69, 2.902011925364104, 1.29, 0.7, 0.69, 1.3}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "B-", "C", "C", "C-", "C-", "B", "D+", "D-", "D-", "D+"})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []float64{2.043633551545988, 3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.7538009542820233, 3.5, 0.5}, []string{"C+", "B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D", "A-", "D-"})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []float64{3.9, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 3.0, 2.332554814406929}, []string{"A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B", "B", "B-"})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1, 3.9}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+", "A"})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 0.5, 3.1, 3.1}, []string{"A-", "A-", "B+", "C+", "C-", "D-", "B+", "B+"})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []float64{1.0, 1.881049945841771, 2.8147691586791046, 3.0, 3.0, 3.0, 3.0}, []string{"D", "C", "B", "B", "B", "B", "B"})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []float64{3.5, 3.31, 3.1731023658243744, 1.7, 2.414149158442383, 0.7373264176728421, 0.37420880401780154, 0.5, 3.31}, []string{"A-", "A-", "B+", "C-", "B-", "D", "D-", "D-", "A-"})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []float64{1.9029418657170252, 3.5, 3.7, 3.3, 2.043633551545988, 2.3, 0.6481189062280039, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.043633551545988}, []string{"C", "A-", "A-", "B+", "C+", "C+", "D-", "D+", "D+", "D-", "C", "C+", "B", "C+"})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []float64{0.6, 1.3182890139016643, 1.5, 3.0971006642928387, 3.0}, []string{"D-", "C-", "C-", "B+", "B"})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []float64{0.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.7}, []string{"E", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D+", "C-", "B-"})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.6443196954911485, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C"})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []float64{3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 2.29, 2.4, 1.7, 1.69, 1.3, 0.7, 0.69, 1.3766908365914055, 2.29}, []string{"A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "C+", "B-", "C-", "C-", "D+", "D-", "D-", "C-", "C+"})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.69, 3.8, 2.554255700651047}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "A", "B-"})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []float64{3.5, 3.7, 2.4, 3.0, 1.1233080679845426, 1.7, 1.3, 1.2224601670126722, 2.29}, []string{"A-", "A-", "B-", "B", "D+", "C-", "D+", "D+", "C+"})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "D-", "C-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []float64{3.5, 3.7, 2.4, 3.0, 1.7, 1.0978059922190242, 1.2224601670126722, 1.0713492306275594, 1.2678826261426561, 0.5, 0.5}, []string{"A-", "A-", "B-", "B", "C-", "D+", "D+", "D+", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 1.9024809748427238, 3.2, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 2.332554814406929, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "C", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "B-", "C+"})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []float64{3.419989154143125, 1.2224601670126722, 2.9960109163522706, 3.0}, []string{"A-", "D+", "B", "B"})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []float64{1.0, 1.5, 2.0, 3.0, 1.5, 1.0, 1.0}, []string{"D", "C-", "C", "B", "C-", "D", "D"})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []float64{2.043633551545988, 1.881049945841771, 2.5, 3.0, 3.0, 2.5}, []string{"C+", "C", "B-", "B", "B", "B-"})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99, 2.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "B", "B-"})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []float64{4.0, 2.2230495505258783, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 2.8, 4.0, 0.69}, []string{"A+", "C+", "A-", "A", "A", "A-", "C+", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "B", "A+", "D-"})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 2.6725566512853307, 0.7, 0.69, 0.0}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "B-", "D-", "D-", "E"})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 2.8, 1.1, 1.5, 1.1, 3.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D+", "C-", "D+", "A"})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []float64{1.3, 3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.993721077381442, 2.7, 3.270902875881634, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"D+", "A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B+", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []float64{2.554255700651047, 1.263385280762345, 2.5, 3.0}, []string{"B-", "D+", "B-", "B"})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.31, 2.2, 2.6857608570289546, 0.16537526446513184, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 2.8, 4.0}, []string{"A+", "A-", "A", "A", "A-", "C+", "B-", "D-", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "B", "A+"})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.0, 2.99, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.7, 0.69, 3.29, 1.7, 2.998584120230233}, []string{"A-", "A", "A", "A-", "A-", "B", "B", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "D-", "B+", "C-", "B"})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []float64{1.0, 1.5, 2.5, 2.2262298431757404, 2.0, 1.0713492306275594, 3.0}, []string{"D", "C-", "B-", "C+", "C", "D+", "B"})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []float64{3.0, 3.7, 2.239148217442401, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7215631368275308, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "C+", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []float64{1.3182890139016643, 1.3182890139016643, 1.8206450236242824, 1.5, 0.6349678796413173, 3.3462428245777955, 2.043633551545988, 1.0, 2.043633551545988}, []string{"C-", "C-", "C", "C-", "D-", "A-", "C+", "D", "C+"})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []float64{3.0, 3.7, 3.3, 1.0713492306275594, 2.0, 2.7, 2.2929830834956118, 1.0, 1.7, 1.3, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 2.8, 2.7}, []string{"B", "A-", "B+", "D+", "C", "B-", "C+", "D", "C-", "D+", "D-", "D-", "A+", "D", "A-", "B", "B-"})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []float64{3.5, 3.7, 2.4, 3.0, 1.7, 0.9691572725767021, 1.0713492306275594, 1.2678826261426561, 0.5, 0.5, 3.7}, []string{"A-", "A-", "B-", "B", "C-", "D", "D+", "D+", "D-", "D-", "A-"})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 3.5, 2.0, 2.1, 2.0}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "A-", "C", "C+", "C"})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 2.3158336467557668, 1.3, 1.29, 3.0, 0.7, 2.719778175131103, 0.69, 0.0, 3.7}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "B-", "D+", "D+", "B", "D-", "B", "D-", "E", "A-"})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.16537526446513184, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.5}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "D-"})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []float64{3.419989154143125, 1.410050681330601, 2.9960109163522706, 3.0}, []string{"A-", "C-", "B", "B"})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []float64{3.419989154143125, 3.151207222164227, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 3.0, 0.7, 0.69, 0.0, 3.7, 2.99}, []string{"A-", "B+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "B", "D-", "D-", "E", "A-", "B"})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []float64{3.0, 3.7, 2.239148217442401, 3.3, 3.235565911123312, 2.0, 2.7, 0.0, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7215631368275308, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "A-", "C+", "B+", "B+", "C", "B-", "E", "C+", "D", "C-", "D+", "E", "D", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.0, 2.99, 2.69, 2.3, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 2.998584120230233, 1.29, 0.69, 3.29, 1.7, 2.998584120230233}, []string{"A-", "A", "A", "A-", "A-", "B", "B", "B-", "C+", "C+", "D+", "C", "C", "C-", "D+", "B", "D+", "D-", "B+", "C-", "B"})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []float64{3.5, 1.1144109922884053, 3.7, 1.9024809748427238, 2.3, 1.7, 2.9150760618856877, 0.5}, []string{"A-", "D+", "A-", "C", "C+", "C-", "B", "D-"})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []float64{3.5, 3.353044791844421, 2.4, 3.0, 3.4414716753892725, 2.3, 1.7, 3.6263853162588617, 2.7013520203526418, 1.2224601670126722, 2.29, 2.7013520203526418}, []string{"A-", "A-", "B-", "B", "A-", "C+", "C-", "A-", "B", "D+", "C+", "B"})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.883730373386329}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D"})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1, 3.9, 3.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+", "A", "B+"})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 3.9, 2.8, 0.5, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "A", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 3.5, 2.2000284044866794}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "A-", "C+"})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []float64{4.0, 3.8867808372759645, 3.9, 3.8, 3.31, 2.2, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 3.8, 2.99}, []string{"A+", "A", "A", "A", "A-", "C+", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A", "B"})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 0.2, 1.1, 1.5, 2.8, 1.7, 2.8, 1.1}, []string{"B", "B-", "D+", "B-", "A", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B", "C-", "B", "D+"})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []float64{2.554255700651047, 1.263385280762345, 3.819052199448031, 2.5, 3.0}, []string{"B-", "D+", "A", "B-", "B"})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 4.0, 1.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "A+", "D", "E"})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 0.1, 3.5, 3.2, 0.9, 2.6, 0.9, 3.8, 0.3}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "D-", "A-", "B+", "D", "B-", "D", "A", "D-"})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.6725566512853307, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6263853162588617, 3.5, 3.4, 3.3, 1.9024809748427238, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "A-", "B+", "C", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []float64{1.0, 1.881049945841771, 2.5, 2.768992860197399, 3.0, 1.881049945841771}, []string{"D", "C", "B-", "B", "B", "C"})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []float64{2.9, 3.8, 3.6, 2.3158336467557668, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 1.69, 2.2, 2.1, 2.9}, []string{"B", "A", "A-", "B-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C-", "C+", "C+", "B"})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []float64{4.0, 2.0, 1.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0, 4.0}, []string{"A+", "C", "D", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "E", "A+", "A+"})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []float64{3.5, 3.7, 3.3, 2.043633551545988, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 2.3, 3.5, 3.3}, []string{"A-", "A-", "B+", "C+", "C+", "D+", "D+", "D+", "D-", "B+", "C+", "A-", "B+"})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 1.4025534297404372, 2.0, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.7}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C-", "C", "C-", "C", "A-", "B", "D-", "D+", "C-", "B-"})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []float64{3.9, 3.8, 3.7, 2.332554814406929, 3.6, 3.4, 1.9024809748427238, 3.2, 3.0, 2.7, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "B-", "A-", "A-", "C", "B+", "B", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+"})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []float64{3.0, 3.7, 3.5259465432603694, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.16537526446513184, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.5}, []string{"B", "A-", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "D-"})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []float64{2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []float64{3.0, 2.7, 0.8808755499445509, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 2.6725566512853307, 3.121783346183994, 2.8, 1.1, 1.5, 1.1, 3.121783346183994, 2.9}, []string{"B", "B-", "D", "B-", "A", "B", "A", "A", "C+", "D-", "B-", "B+", "B", "D+", "C-", "D+", "B+", "B"})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []float64{1.3182890139016643, 2.043633551545988, 1.5, 2.0, 3.0971006642928387, 3.0}, []string{"C-", "C+", "C-", "C", "B+", "B"})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []float64{2.3692136333889335, 1.0, 1.5, 0.6024630952660888, 1.5, 1.0, 0.6024630952660888}, []string{"B-", "D", "C-", "D-", "C-", "D", "D-"})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 0.7538009542820233, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 2.6725566512853307, 0.7, 0.69, 0.0}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "D", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "B-", "D-", "D-", "E"})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 1.2, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 1.7, 3.9}, []string{"A+", "A-", "A", "A", "D+", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "C-", "A"})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []float64{3.419989154143125, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.422977184923104, 2.29, 1.030006862889675, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.9, 2.99, 2.7, 3.9}, []string{"A-", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "B-", "C+", "D+", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A", "B", "B-", "A"})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []float64{3.7, 3.3, 0.8739782337156561, 1.7, 1.3, 1.2224601670126722, 0.5, 0.5185517903453263, 1.7, 1.7}, []string{"A-", "B+", "D", "C-", "D+", "D+", "D-", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []float64{1.3182890139016643, 1.3182890139016643, 1.5, 0.6349678796413173, 3.3462428245777955, 2.043633551545988, 1.0, 1.3182890139016643}, []string{"C-", "C-", "C-", "D-", "A-", "C+", "D", "C-"})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.1, 2.3, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+", "C+", "C+"})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 4.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7, 0.0}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "A+", "C-", "D+", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "C+", "C-", "E"})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []float64{3.0, 3.7, 3.3, 2.8970473637762337, 2.0, 2.7, 2.3, 1.0, 1.7, 2.719778175131103, 0.0, 3.1731023658243744, 0.7, 0.0, 0.3366068405610493, 4.0, 1.5, 2.8}, []string{"B", "A-", "B+", "B", "C", "B-", "C+", "D", "C-", "B", "E", "B+", "D-", "E", "D-", "A+", "C-", "B"})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "A"})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []float64{2.414149158442383, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 3.5, 2.8, 0.6024630952660888, 1.5}, []string{"B-", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "A-", "B", "D-", "C-"})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.0713492306275594, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []float64{3.5, 3.7, 2.4, 3.0, 1.2239371577447271, 1.7, 1.3, 1.2224601670126722, 2.993721077381442, 2.29}, []string{"A-", "A-", "B-", "B", "D+", "C-", "D+", "D+", "B", "C+"})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []float64{3.419989154143125, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.3, 1.7, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29, 3.7}, []string{"A-", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "D+", "C-", "D+", "D+", "D-", "D-", "E", "B+", "A-"})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 3.2, 2.3, 1.0, 1.7, 1.3, 1.0, 0.0, 0.7, 0.5, 4.0, 2.2000284044866794, 1.5, 3.5, 2.8, 1.3}, []string{"B", "A-", "B+", "B+", "C", "B+", "C+", "D", "C-", "D+", "D", "E", "D-", "D-", "A+", "C+", "C-", "A-", "B", "D+"})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.7, 2.2929830834956118, 1.0, 1.7, 1.9668475553120521, 0.7, 0.5, 4.0, 0.7538009542820233, 3.5, 3.5}, []string{"B", "A-", "B+", "B+", "C", "D-", "C+", "D", "C-", "C", "D-", "D-", "A+", "D", "A-", "A-"})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.37420880401780154, 0.7, 2.3158336467557668, 3.0, 2.2000284044866794, 0.1, 1.5, 3.5, 2.8, 2.2000284044866794, 1.7}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "B-", "B", "C+", "D-", "C-", "A-", "B", "C+", "C-"})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []float64{0.915978742100445, 3.7, 2.3, 1.7, 1.3, 1.2224601670126722}, []string{"D", "A-", "C+", "C-", "D+", "D+"})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []float64{3.9, 2.838695609224668, 3.7, 1.412808394510622, 3.6, 2.425245250943626, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.7, 2.5, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "B", "A-", "C-", "A-", "B-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []float64{4.0, 3.5182986408219863, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.69, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []float64{3.5, 3.7, 0.450178165536979, 3.3, 2.3, 1.1, 1.3, 1.2224601670126722, 0.5, 1.946120157163334, 2.3, 2.902011925364104, 2.0103930084376698, 2.043633551545988, 2.902011925364104}, []string{"A-", "A-", "D-", "B+", "C+", "D+", "D+", "D+", "D-", "C", "C+", "B", "C+", "C+", "B"})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []float64{4.0, 1.412808394510622, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.3, 0.8, 2.29, 2.0, 1.9029418657170252, 1.99, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 1.99, 3.8}, []string{"A+", "C-", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "B-", "C+", "D", "C+", "C", "C", "C", "C-", "D+", "D+", "D-", "D-", "E", "C", "A"})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.3366068405610493, 2.264766394876499, 4.0, 1.5, 2.8}, []string{"B", "A-", "B+", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "C+", "A+", "C-", "B"})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 2.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "C", "A+", "A+"})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []float64{3.9, 3.7, 2.332554814406929, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.6, 2.5, 2.4, 2.3, 2.6123925604631633, 2.1, 2.0, 2.1, 3.5, 3.0, 3.0, 2.332554814406929}, []string{"A", "A-", "B-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B-", "B-", "B-", "C+", "B-", "C+", "C", "C+", "A-", "B", "B", "B-"})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []float64{2.1, 2.7, 1.2, 2.6, 2.5, 3.9, 2.9, 3.8, 3.8, 2.2, 0.7, 1.5, 2.6725566512853307, 3.5, 2.8, 0.5, 1.1, 1.5, 1.7}, []string{"C+", "B-", "D+", "B-", "B-", "A", "B", "A", "A", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "C-", "C-"})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []float64{3.5, 3.7, 2.043633551545988, 2.3, 0.5, 1.1, 1.3, 1.2224601670126722, 0.5, 3.3, 2.3}, []string{"A-", "A-", "C+", "C+", "D-", "D+", "D+", "D+", "D-", "B+", "C+"})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []float64{3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 2.29, 2.4, 1.7, 1.69, 1.3, 0.7, 0.69, 0.7509439006610583, 2.29}, []string{"A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "C+", "B-", "C-", "C-", "D+", "D-", "D-", "D", "C+"})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []float64{1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 2.0, 1.0, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0}, []string{"D", "E", "E", "E", "E", "E", "C", "D", "E", "D", "E", "E", "D", "E", "E", "E"})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []float64{4.0, 3.419989154143125, 2.6489776323698395, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 1.99, 1.7, 3.249138830564843, 2.6725566512853307, 1.3, 0.7, 0.69, 4.0}, []string{"A+", "A-", "B-", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C", "C-", "B+", "B-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []float64{1.3182890139016643, 1.0, 2.6655371591635912, 1.4025534297404372, 2.474853978044933, 3.2044213220205795, 2.0, 3.0971006642928387, 3.0}, []string{"C-", "D", "B-", "C-", "B-", "B+", "C", "B+", "B"})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []float64{0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "D", "E", "E", "E", "E", "E", "E"})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 2.0, 1.7, 1.9, 2.8, 0.5, 0.5498343501023899, 1.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "C", "C-", "C", "B", "D-", "D-", "C-"})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []float64{3.419989154143125, 3.9, 3.8, 3.047672353247607, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.3, 1.29, 0.7, 0.69, 3.29}, []string{"A-", "A", "A", "B+", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "D+", "D+", "D-", "D-", "B+"})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []float64{3.633890346534575, 4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.99, 2.69, 2.3, 2.29, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 4.0}, []string{"A-", "A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B", "B-", "C+", "C+", "C", "C-", "C-", "D+", "D-", "D-", "A+"})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []float64{3.0, 1.2, 2.5, 3.9, 3.8, 2.2, 2.0, 1.7, 1.1881522074720121, 3.5, 2.8, 0.7, 0.5, 1.5}, []string{"B", "D+", "B-", "A", "A", "C+", "C", "C-", "D+", "A-", "B", "D-", "D-", "C-"})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.5299405912054946, 3.0, 2.9, 2.7, 2.6, 2.5, 2.9059283725426726, 2.3, 2.2, 2.1, 2.0, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "A-", "B", "B", "B-", "B-", "B-", "B", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []float64{3.0, 2.7, 1.2, 2.5, 1.946120157163334, 3.030715265301924, 2.9, 3.8, 2.2, 2.0, 1.9, 2.8, 0.5, 1.1, 1.5, 1.5, 1.7, 1.7}, []string{"B", "B-", "D+", "B-", "C", "B+", "B", "A", "C+", "C", "C", "B", "D-", "D+", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []float64{2.043633551545988, 1.881049945841771, 2.5, 3.0, 2.5}, []string{"C+", "C", "B-", "B", "B-"})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []float64{3.5, 2.4, 3.0, 1.7, 0.9691572725767021, 1.0713492306275594, 1.2678826261426561, 0.5, 0.5, 3.7}, []string{"A-", "B-", "B", "C-", "D", "D+", "D+", "D-", "D-", "A-"})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []float64{3.0, 3.7, 3.3, 3.235565911123312, 2.0, 0.13077251960091935, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.37420880401780154, 0.7, 2.3158336467557668, 4.0, 2.2000284044866794, 0.1, 1.5, 3.5, 2.8, 2.2000284044866794, 2.993721077381442, 1.7}, []string{"B", "A-", "B+", "B+", "C", "D-", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "B-", "A+", "C+", "D-", "C-", "A-", "B", "C+", "B", "C-"})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []float64{4.0, 4.0, 4.0, 4.0, 3.0, 3.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "B", "B", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 0.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "E", "A+", "A+"})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 2.9150760618856877, 3.31, 2.2, 3.0, 2.99, 2.7, 2.69, 2.29, 2.0, 1.99, 1.7, 1.69, 2.2929830834956118, 1.3, 0.2, 0.7, 0.69, 1.7, 3.9, 3.8}, []string{"A+", "A-", "A", "A", "A-", "B", "A-", "C+", "B", "B", "B-", "B-", "C+", "C", "C", "C-", "C-", "C+", "D+", "D-", "D-", "D-", "C-", "A", "A"})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []float64{2.1, 3.0, 2.7, 1.2, 2.5, 3.9, 2.1107331612416576, 3.8, 3.8, 2.2, 0.7, 1.7, 2.6725566512853307, 3.5, 1.2, 1.1, 1.5}, []string{"C+", "B", "B-", "D+", "B-", "A", "C+", "A", "A", "C+", "D-", "C-", "B-", "A-", "D+", "D+", "C-"})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []float64{0.6, 1.3182890139016643, 1.5, 3.0971006642928387, 3.0, 3.0}, []string{"D-", "C-", "C-", "B+", "B", "B"})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []float64{3.7, 3.3, 0.8739782337156561, 1.7, 1.3, 1.2224601670126722, 0.282610221045587, 0.5, 1.7, 1.7, 1.6}, []string{"A-", "B+", "D", "C-", "D+", "D+", "D-", "D-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []float64{3.7, 3.3, 1.0713492306275594, 1.7, 1.2224601670126722, 0.5, 0.5, 1.0713492306275594, 1.0713492306275594, 1.0713492306275594, 1.0713492306275594, 0.5}, []string{"A-", "B+", "D+", "C-", "D+", "D-", "D-", "D+", "D+", "D+", "D+", "D-"})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []float64{3.5, 3.31, 2.3, 1.7, 3.0393262031459374, 2.414149158442383, 1.3, 0.5, 2.3, 2.3}, []string{"A-", "A-", "C+", "C-", "B+", "B-", "D+", "D-", "C+", "C+"})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []float64{0.6, 1.3182890139016643, 1.5, 3.0971006642928387, 3.0, 0.6960843507296339, 3.0}, []string{"D-", "C-", "C-", "B+", "B", "D-", "B"})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []float64{3.0, 1.69, 1.2, 2.5, 3.9, 2.9, 3.8, 1.3400768003930403, 2.2, 0.7, 1.7, 3.5, 2.562982105075087, 0.5, 1.1, 1.5}, []string{"B", "C-", "D+", "B-", "A", "B", "A", "C-", "C+", "D-", "C-", "A-", "B-", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []float64{4.0, 3.5182986408219863, 3.9, 3.8, 3.7, 3.31, 2.2, 3.0, 2.69, 2.3, 0.7, 2.7490299294737928, 1.7, 1.3, 0.7, 0.69, 4.0, 2.29, 3.8}, []string{"A+", "A-", "A", "A", "A-", "A-", "C+", "B", "B-", "C+", "D-", "B", "C-", "D+", "D-", "D-", "A+", "C+", "A"})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 3.1056051586532125, 2.7, 2.69, 2.6725566512853307, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B+", "B-", "B-", "B-", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []float64{}, []string{})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []float64{4.0, 3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 1.9, 1.8, 1.7, 1.6, 1.5, 1.4, 1.3, 1.2, 1.1, 1.0, 0.9, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1, 0.0}, []string{"A+", "A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C", "C", "C-", "C-", "C-", "C-", "D+", "D+", "D+", "D", "D", "D", "D-", "D-", "D-", "D-", "D-", "D-", "D-", "E"})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []float64{2.6, 2.65, 2.7, 3.4, 3.45, 3.5}, []string{"B-", "B-", "B-", "A-", "A-", "A-"})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []float64{4.0}, []string{"A+"})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []float64{3.95, 3.3, 2.8, 2.3, 1.7, 1.0, 0.7, 0.5}, []string{"A", "B+", "B", "C+", "C-", "D", "D-", "D-"})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []float64{2.5, 2.5, 2.5, 2.5, 2.5}, []string{"B-", "B-", "B-", "B-", "B-"})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []float64{0.0, 0.7, 1.0, 1.3, 1.7, 2.0, 2.3, 2.7, 3.0, 3.3, 3.7, 4.0}, []string{"E", "D-", "D", "D+", "C-", "C", "C+", "B-", "B", "B+", "A-", "A+"})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []float64{0.0, 2.0, 4.0}, []string{"E", "C", "A+"})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []float64{3.8}, []string{"A"})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.1}, []string{"D-", "D", "D-", "D-", "D-", "D+", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []float64{3.9, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5}, []string{"A", "A-", "B+", "C+", "C-", "D+", "D-"})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []float64{0.1, 0.2, 0.3, 2.4, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "B-", "D-", "D", "D+", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []float64{3.9, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "C+", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-"})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.396166996884342, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []float64{3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []float64{4.0, 3.9, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 2.69}, []string{"A+", "A", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "B-"})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "A", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []float64{3.7, 3.3, 1.7, 1.3, 0.5}, []string{"A-", "B+", "C-", "D+", "D-"})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 3.3}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []float64{1.0, 1.5, 1.9179639623568823, 2.5, 3.0}, []string{"D", "C-", "C", "B-", "B"})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []float64{3.5216090323494273, 3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"A-", "B", "B-", "D+", "B-", "B+", "A", "E", "C+", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 3.5, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "A", "D-", "C-", "A-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []float64{0.9799856738365232, 1.5, 2.0, 2.5, 3.0}, []string{"D", "C-", "C", "B-", "B"})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "E", "E", "E"})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D-"})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 1.66650216124391, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 3.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "C-", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+"})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []float64{1.0, 1.5, 2.0, 2.5, 3.0, 3.0}, []string{"D", "C-", "C", "B-", "B", "B"})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 2.3034637938752276, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 1.1}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "B-", "C-", "C", "A-", "B", "D-", "D+", "C-", "D+"})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+"})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []float64{1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "B"})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []float64{1.0, 1.5, 1.9179639623568823, 2.5, 3.0, 2.5}, []string{"D", "C-", "C", "B-", "B", "B-"})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []float64{1.0, 3.5092121454706966, 1.5, 2.0, 2.5, 3.0}, []string{"D", "A-", "C-", "C", "B-", "B"})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "D-", "D", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "A+", "D+", "D", "C-"})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []float64{3.1, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5}, []string{"B+", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A"})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []float64{3.0752879252940226, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.66650216124391, 1.5}, []string{"B+", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-", "C-"})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []float64{3.0, 2.7, 2.4956408192364727, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []float64{3.0, 2.7, 1.2, 3.5092121454706966, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.9}, []string{"B", "B-", "D+", "A-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A"})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 1.6861731437934284, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 0.5, 3.9, 4.0, 0.1}, []string{"D-", "D", "D-", "D-", "D-", "D+", "C-", "C", "C+", "C-", "B+", "A-", "A-", "A-", "A-", "A", "D-", "A", "A+", "D-"})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 3.5, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "A-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []float64{3.078272939237423, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 3.3}, []string{"B+", "A-", "B+", "C+", "C-", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 1.001174006348176, 2.2, 2.5249306372830596, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.6}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "D+", "C+", "B-", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B-"})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []float64{3.0, 2.7, 1.2, 2.5, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B", "B-", "D+", "B-", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8, 1.7}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B", "C-"})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 1.4504570488683117, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "C-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []float64{3.6, 1.8050411870944807, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 0.7207832887584608, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D", "D-"})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B"})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 2.3034637938752276, 1.7, 1.9, 2.5847832150444283, 2.8, 0.5, 1.1, 1.5, 1.1}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "B-", "C-", "C", "B-", "B", "D-", "D+", "C-", "D+"})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 0.7207832887584608, 2.29, 0.5, 1.7}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D", "C+", "D-", "C-"})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 1.66650216124391, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 3.1, 1.66650216124391}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "C-", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+", "C-"})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []float64{0.9799856738365232, 1.5, 2.0, 2.5, 1.6302982958036256}, []string{"D", "C-", "C", "B-", "C-"})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.714133025941265, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "B", "C+", "C"})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 1.7, 1.9, 3.5, 2.8, 0.5, 1.6695877941066195, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "C-", "C", "A-", "B", "D-", "C-", "D", "C-"})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 1.6861731437934284, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D+", "A", "C-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []float64{3.0, 3.3, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 1.5, 3.5, 2.8}, []string{"B", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "A-", "B"})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 1.6861731437934284, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8, 1.29, 1.9}, []string{"A-", "C", "B-", "D+", "A", "C-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B", "D+", "C"})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []float64{3.078272939237423, 3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3}, []string{"B+", "A-", "B+", "C+", "B-", "C-", "D+", "C+", "A+", "B+", "C+"})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []float64{0.9799856738365232, 1.5, 2.0, 2.5, 2.2646016721191256, 3.0}, []string{"D", "C-", "C", "B-", "C+", "B"})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []float64{3.0752879252940226, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.66650216124391, 1.5, 1.4916045811788032}, []string{"B+", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 1.4504570488683117, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 0.9}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "C-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "D"})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 1.4504570488683117, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C-", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B"})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.8}, []string{"B", "B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "B"})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []float64{3.078272939237423, 3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 2.69, 2.3}, []string{"B+", "A-", "B+", "C+", "B-", "C-", "D+", "C+", "A+", "B-", "C+"})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.1795485013825338, 2.5, 3.1603467092537, 3.0, 3.0}, []string{"B-", "C-", "C-", "C", "C+", "B-", "B+", "B", "B"})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 1.0, 4.0, 4.0, 4.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "D", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B", "B-", "D+", "B-", "B+", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []float64{3.6, 2.4981486552127663, 2.7, 1.29, 3.8, 1.6861731437934284, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "B-", "B-", "D+", "A", "C-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []float64{3.5, 3.7, 3.3, 2.3, 1.346953881299916, 1.3, 0.5, 2.2646016721191256, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "C+", "D-"})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 0.5}, []string{"B", "B-", "D+", "B-", "B+", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "D-"})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []float64{3.0, 2.7, 1.2, 1.2802041150410628, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5}, []string{"B", "B-", "D+", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-"})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []float64{3.0752879252940226, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5}, []string{"B+", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.9627589397420344, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 3.0089656924915475, 0.7, 1.9179639623568823, 0.69, 0.0, 4.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "B+", "D-", "C", "D-", "E", "A+"})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []float64{1.9421736386393464, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 0.8021147018594553, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"C", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "D", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.0341374357785895, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C+", "C+", "C-", "A-", "B+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []float64{3.0, 2.7, 2.5, 3.03614602926769, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 2.3034637938752276, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "B-", "B+", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "B-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []float64{1.0, 1.2, 2.0, 2.5, 3.0, 3.0, 2.0}, []string{"D", "D+", "C", "B-", "B", "B", "C"})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []float64{0.9799856738365232, 1.5, 2.971273365664875, 0.7378198540433399, 2.0, 2.5, 1.6302982958036256}, []string{"D", "C-", "B", "D", "C", "B-", "C-"})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 4.0, 2.3, 2.2, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "B-", "A+", "C+", "C+", "C+"})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 723, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 2.4}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B-"})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []float64{3.749681061709162, 4.0, 3.9, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 2.69, 3.31}, []string{"A", "A+", "A", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "B-", "A-"})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.69, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "C-", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []float64{3.6, 1.9, 1.9996266191371412, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3}, []string{"A-", "C", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []float64{0.8662047729715556, 3.7, 3.3, 1.3, 0.5}, []string{"D", "A-", "B+", "D+", "D-"})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []float64{1.0, 3.5092121454706966, 1.5, 2.5, 3.0}, []string{"D", "A-", "C-", "B-", "B"})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.69}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B-"})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []float64{3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3, 4.0}, []string{"A-", "B+", "C+", "B-", "C-", "D+", "C+", "A+", "B+", "C+", "A+"})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.0}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 1.4504570488683117, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 2.2238464627881944, 2.99, 1.69}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C-", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "C+", "B", "C-"})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.7, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []float64{1.9421736386393464, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 1.9353928468721506, 3.1, 0.8021147018594553, 3.0, 0.9, 2.9, 2.8, 2.7, 1.9179639623568823, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0}, []string{"C", "A", "A-", "A-", "A-", "A-", "B+", "B+", "C", "B+", "D", "B", "D", "B", "B", "B-", "C", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.9, 3.9, 3.9}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A", "A", "A"})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 3.0089656924915475, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "B+", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.3, 3.2, 3.1, 3.0, 0.9, 2.0341374357785895, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 2.4}, []string{"A", "A", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "C+", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B-"})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []float64{3.7, 3.3, 1.7, 1.3, 0.5, 0.5, 0.5}, []string{"A-", "B+", "C-", "D+", "D-", "D-", "D-"})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 0.0, 2.2, 0.7, 0.870282952445668, 1.0746709443000961, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 0.5}, []string{"B", "B-", "D+", "B-", "B+", "E", "C+", "D-", "D", "D+", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "D-"})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []float64{1.0, 3.5092121454706966, 1.5, 2.0, 2.5, 3.0, 2.5, 1.5, 3.5092121454706966}, []string{"D", "A-", "C-", "C", "B-", "B", "B-", "C-", "A-"})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []float64{3.6, 0.7207832887584608, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 1.61331358062491, 0.3, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "D", "D-", "A", "B-", "A", "C+", "D+", "B+", "C-", "D-", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "C+", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []float64{1.4916045811788032, 1.5, 2.0, 2.1795485013825338, 2.5, 3.1603467092537, 3.0, 3.0}, []string{"C-", "C-", "C", "C+", "B-", "B+", "B", "B"})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []float64{0.1, 0.8, 0.12290545912659744, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 1.61331358062491, 1.6861731437934284, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 0.5, 3.9, 4.0, 0.1}, []string{"D-", "D", "D-", "D-", "D-", "D-", "D+", "C-", "C", "C+", "C-", "C-", "B+", "A-", "A-", "A-", "A-", "A", "D-", "A", "A+", "D-"})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []float64{1.0, 1.5, 2.0, 3.0}, []string{"D", "C-", "C", "B"})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []float64{3.078272939237423, 3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3, 3.3}, []string{"B+", "A-", "B+", "C+", "B-", "C-", "D+", "C+", "A+", "B+", "C+", "B+"})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, []float64{3.0, 2.7, 1.2, 2.5249306372830596, 3.03614602926769, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 751, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.1795485013825338, 2.5, 3.1603467092537, 3.0, 3.0, 2.1795485013825338}, []string{"B-", "C-", "C-", "C", "C+", "B-", "B+", "B", "B", "C+"})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 3.8, 0.5}, []string{"B", "B-", "D+", "B-", "B+", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "A", "D-"})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []float64{1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6, 3.2}, []string{"C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []float64{3.6, 1.9, 1.9996266191371412, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1687932232504803, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3}, []string{"A-", "C", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C+", "C-", "A-", "B+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 0.5}, []string{"A-", "A-", "B+", "C+", "C-", "D-"})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.8, 0.0, 2.8, 0.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C", "A-", "B", "D-", "D+", "C-", "B", "E", "B", "D-"})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 0.7, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0, 2.2}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "D-", "C+", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C+"})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []float64{3.6, 1.9, 2.7, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []float64{1.0, 1.5, 2.0, 2.5, 3.0, 3.0, 3.078272939237423, 3.0}, []string{"D", "C-", "C", "B-", "B", "B", "B+", "B"})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 2.492085735325856, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []float64{3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3, 3.3}, []string{"A-", "B+", "C+", "B-", "C-", "D+", "C+", "A+", "B+", "C+", "B+"})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 0.1, 3.3, 3.2, 3.1, 3.0, 1.0725850872295748, 2.9, 1.4504570488683117, 2.7, 2.6, 2.7, 2.4, 2.3, 2.2, 2.1, 2.0, 0.9}, []string{"A", "A", "A-", "A-", "A-", "A-", "D-", "B+", "B+", "B+", "B", "D+", "B", "C-", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "D"})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 0.8179093130273609, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "D", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B"})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []float64{0.6, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5}, []string{"D-", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 1.1, 3.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "D+", "A"})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []float64{3.7, 3.3, 2.3, 2.4956408192364727, 1.7, 0.870282952445668, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3, 3.3}, []string{"A-", "B+", "C+", "B-", "C-", "D", "D+", "C+", "A+", "B+", "C+", "B+"})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []float64{2.2, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 2.492085735325856, 1.7, 2.1, 1.6, 3.5, 0.9, 2.6}, []string{"C+", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "D", "B-"})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []float64{3.7, 3.3, 1.3, 0.5}, []string{"A-", "B+", "D+", "D-"})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 2.3034637938752276, 1.7, 1.9, 2.5847832150444283, 2.8, 0.5, 3.29, 1.1, 1.5, 1.1}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "B-", "C-", "C", "B-", "B", "D-", "B+", "D+", "C-", "D+"})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []float64{3.6, 1.9, 2.7, 1.29, 1.9614609849951297, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.7, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D+", "C", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "D", "B-", "B"})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 2.0465286113881587, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "C+", "B+", "D", "B-"})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.608217362562206, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 3.0, 1.0, 4.0, 4.0, 4.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "B", "D", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 1.3}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D+"})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []float64{0.1, 0.2, 0.3, 3.967515190463491, 2.4, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "A", "B-", "D-", "D", "D+", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []float64{1.0, 3.5092121454706966, 4.0, 1.5, 1.9857472091720034, 1.5686461260811804, 2.0, 2.5, 3.0, 1.5686461260811804}, []string{"D", "A-", "A+", "C-", "C", "C-", "C", "B-", "B", "C-"})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 3.3, 0.3, 2.5847832150444283, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "C-", "B+", "D-", "B-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 1.6861731437934284, 1.69, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 0.5, 3.9, 4.0, 0.1, 1.69}, []string{"D-", "D", "D-", "D-", "D-", "D+", "C-", "C", "C+", "C-", "C-", "B+", "A-", "A-", "A-", "A-", "A", "D-", "A", "A+", "D-", "C-"})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.66650216124391, 1.5, 1.4916045811788032}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.0, 2.99, 2.7, 2.69, 2.3, 1.396166996884342, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "E"})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 1.29, 0.7, 0.69, 0.0, 3.29}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6398053300483975, 2.6, 2.4, 2.3, 2.2, 2.1, 1.0725850872295748, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "D+", "C"})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []float64{2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B-", "D+", "B-", "B+", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D", "D", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 3.3, 0.3, 2.5847832150444283, 3.0, 2.8, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596, 0.8021147018594553, 2.2}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "C-", "B+", "D-", "B-", "B", "B", "C+", "D+", "A-", "B+", "D", "B-", "D", "C+"})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 2.9, 3.8, 2.2, 0.7, 1.7, 4.0, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "B", "A", "C+", "D-", "C-", "A+", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []float64{1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 1.0974926345706222, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "D+", "B", "B", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []float64{4.0, 0.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0}, []string{"A+", "E", "A+", "A+", "A+", "A+", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []float64{3.9, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.4493513486707315, 2.2615377417153852, 2.2, 2.1, 1.9857472091720034}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "C+", "B-", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 0.5, 0.5, 3.7}, []string{"A-", "A-", "B+", "C+", "C-", "D-", "D-", "A-"})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 2.019078867628035, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 1.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "C+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "C"})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 0.5, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "D-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []float64{0.5982519024543568, 2.3034637938752276, 2.3258222873035153, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5}, []string{"D-", "B-", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-"})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9063108397552643, 2.019078867628035, 0.9, 2.6}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "D", "C+", "D", "B-"})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "A+", "B"})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []float64{4.0, 3.749681061709162, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 0.7378198540433399, 2.69}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "D", "B-"})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []float64{3.0, 3.7, 3.3, 2.0, 2.7, 2.3, 1.0, 1.7, 1.3, 0.0, 0.7, 0.5, 4.0, 1.5, 2.2615377417153852, 2.8}, []string{"B", "A-", "B+", "C", "B-", "C+", "D", "C-", "D+", "E", "D-", "D-", "A+", "C-", "C+", "B"})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, []float64{3.7, 3.3, 2.4956408192364727, 1.7, 1.3, 2.1562560321230997, 4.0, 3.3, 2.3, 4.0}, []string{"A-", "B+", "B-", "C-", "D+", "C+", "A+", "B+", "C+", "A+"})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 801, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.1}, []string{"D-", "D-", "D-", "D-", "D", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 3.0089656924915475, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 1.7, 1.2}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "B+", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "C-", "D+"})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []float64{3.5216090323494273, 3.0, 2.7, 1.2, 3.8, 0.0, 2.2, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"A-", "B", "B-", "D+", "A", "E", "C+", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9063108397552643, 2.019078867628035, 2.6}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "D", "C+", "B-"})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.557523937389682, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 0.5, 0.5481291210226951}, []string{"B", "B-", "D+", "B-", "B+", "C", "E", "B-", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "D-", "D-"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []float64{1.9218159113125628, 0.5982519024543568, 1.5, 2.0, 2.5, 1.6302982958036256}, []string{"C", "D-", "C-", "C", "B-", "C-"})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []float64{4.0, 0.0, 4.0, 0.0, 4.0, 4.0, 4.0, 4.0, 1.0, 4.0, 2.0, 4.0}, []string{"A+", "E", "A+", "E", "A+", "A+", "A+", "A+", "D", "A+", "C", "A+"})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 2.347638745339878, 3.0, 3.0, 1.66650216124391, 1.5, 1.4916045811788032, 1.4916045811788032}, []string{"B-", "C-", "C-", "C", "B-", "B-", "B", "B", "C-", "C-", "C-", "C-"})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []float64{2.6398053300483975, 0.2, 1.6583989260674812, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.0}, []string{"B-", "D-", "C-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.966523961656619, 2.2, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "B", "C+", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 1.6861731437934284, 3.9, 3.0577626154561717, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8, 1.29, 1.9}, []string{"A-", "C", "B-", "D+", "A", "C-", "A", "B+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B", "D+", "C"})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []float64{0.9799856738365232, 1.5, 2.1034326263966467, 2.0, 2.5, 2.2646016721191256, 3.0}, []string{"D", "C-", "C+", "C", "B-", "C+", "B"})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.5, 2.4, 4.0, 2.3, 2.2, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "A+", "C+", "C+", "C+"})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []float64{3.6, 1.9, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.7, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8, 3.9, 2.6}, []string{"A-", "C", "D+", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B", "A", "B-"})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 2.4, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.5284543392254082, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99, 3.9}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "B-", "A", "C", "C", "C-", "C-", "C-", "C-", "C+", "D-", "D-", "E", "A+", "B", "A"})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 3.2}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+"})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []float64{3.6, 1.9, 2.7, 0.5, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 3.3, 0.3, 2.5847832150444283, 3.0, 2.8, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596, 0.8021147018594553, 2.2}, []string{"A-", "C", "B-", "D-", "B-", "A", "C+", "D+", "C-", "B+", "D-", "B-", "B", "B", "C+", "D+", "A-", "B+", "D", "B-", "D", "C+"})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []float64{0.9, 0.2, 1.6583989260674812, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.0}, []string{"D", "D-", "C-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []float64{3.1, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.206719380647742, 2.5, 3.1603467092537, 3.0, 3.0, 1.5, 3.1}, []string{"B+", "B-", "C-", "C-", "C", "C+", "B-", "B+", "B", "B", "C-", "B+"})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []float64{3.749681061709162, 4.0, 3.9, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 2.69, 3.31, 2.29}, []string{"A", "A+", "A", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "B-", "A-", "C+"})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 2.99, 1.2, 1.5, 1.8, 2.2, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.1}, []string{"D-", "D", "D-", "D-", "D-", "B", "D+", "C-", "C", "C+", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 3.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "E", "B", "E", "E"})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 1.1, 3.3, 0.3, 3.2303340591779497, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "D+", "B+", "D-", "B+", "B", "B", "B-", "C-", "C+", "C-", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []float64{3.0, 2.7, 1.2, 2.5, 2.2, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.9, 3.5, 2.8, 0.5, 1.1, 3.0318814166783534, 1.5, 2.8, 3.630731890754824, 0.0, 0.5}, []string{"B", "B-", "D+", "B-", "C+", "B+", "A", "B", "E", "C+", "D-", "C", "A-", "B", "D-", "D+", "B+", "C-", "B", "A-", "E", "D-"})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 1.9996266191371412, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0}, []string{"D-", "D-", "D-", "D-", "D", "D+", "C-", "C", "C+", "B-", "C", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+"})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []float64{1.0, 1.5, 2.0, 2.5, 3.0, 2.5, 1.5, 3.5092121454706966}, []string{"D", "C-", "C", "B-", "B", "B-", "C-", "A-"})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []float64{2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.8}, []string{"B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "B"})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "A+", "D+", "D", "C-", "C-"})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.69, 1.7}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B-", "C-"})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 1.9952290463544613, 0.3, 2.5847832150444283, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "C-", "C", "D-", "B-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 1.5, 2.0}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "C-", "C"})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []float64{4.0, 3.9, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 3.29}, []string{"A+", "A", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []float64{3.0, 2.7, 2.4956408192364727, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.7378198540433399, 1.1, 1.5}, []string{"B", "B-", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D", "D+", "C-"})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 3.0, 0.0, 0.0}, []string{"E", "E", "E", "E", "E", "E", "E", "E", "B", "E", "E"})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []float64{0.9799856738365232, 1.5, 2.0, 1.001174006348176, 1.6302982958036256}, []string{"D", "C-", "C", "D+", "C-"})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 3.31, 2.8, 2.019078867628035, 3.304228449970311, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "A-", "B", "C+", "A-", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []float64{2.7, 1.2, 2.5, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5902848664020242, 0.6813186450656247, 0.5481291210226951, 1.5, 1.7}, []string{"B-", "D+", "B-", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D", "D", "D+", "D-", "D-", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []float64{3.078272939237423, 3.7, 2.805533470415009, 2.3, 1.7, 1.3, 0.5, 3.3}, []string{"B+", "A-", "B", "C+", "C-", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []float64{0.5982519024543568, 2.3034637938752276, 2.3258222873035153, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5, 0.5982519024543568}, []string{"D-", "B-", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-", "D-"})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 1.1, 0.7378198540433399, 1.5, 2.7}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "D", "C-", "B-"})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []float64{3.9, 3.8, 3.7, 2.1795485013825338, 3.6, 3.5, 3.4, 2.636387703981728, 3.2, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 3.2}, []string{"A", "A", "A-", "C+", "A-", "A-", "A-", "B-", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+"})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 2.8, 2.8}, []string{"B", "B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "B", "B"})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.714133025941265, 2.1004106498793536, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "B", "C+", "C"})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 2.5}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "B", "B-"})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []float64{0.7202316538919511, 1.5, 2.0, 2.5, 3.0, 0.7202316538919511}, []string{"D", "C-", "C", "B-", "B", "D"})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.805533470415009, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "B", "C+", "C-", "A-", "B+", "D", "B-", "B"})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []float64{3.0, 1.1058281634660014, 0.6, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 3.0, 1.7, 0.5}, []string{"B", "D+", "D-", "D+", "B-", "B+", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "B", "C-", "D-"})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, []float64{3.0, 2.7, 2.4956408192364727, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 1.7}, []string{"B", "B-", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "C-"})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 851, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 2.3409287010069173, 3.472930434387596, 3.0, 0.9, 2.9, 1.4504570488683117, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 3.3}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B-", "A-", "B", "D", "B", "C-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+"})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 2.8}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "B"})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 1.66650216124391, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 3.1, 2.9}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "C-", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+", "B"})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 1.66650216124391, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "B+", "D-", "C-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.03614602926769}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "C-", "C", "A-", "B", "D-", "D+", "C-", "B+"})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 3.2815052600151895, 2.2, 2.1, 2.0, 3.2}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B+", "C+", "C+", "C", "B+"})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 3.3, 0.3, 3.2303340591779497, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "B+", "D-", "B+", "B", "B-", "C-", "C+", "C-", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.7352971426398023, 0.9063108397552643, 2.019078867628035, 0.9, 0.1, 2.019078867628035}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B-", "C-", "C+", "C-", "A-", "A", "D", "C+", "D", "D-", "C+"})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 3.543726897059356, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 2.0}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "A-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C"})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.9627589397420344, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 3.0089656924915475, 0.7, 1.9179639623568823, 0.69, 0.0, 4.0, 3.29}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "B+", "D-", "C", "D-", "E", "A+", "B+"})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.3, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "B-", "B+", "B+", "B", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []float64{2.7, 1.2, 2.5, 1.9179639623568823, 0.0, 0.7, 0.01985517592319941, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5902848664020242, 0.6813186450656247, 0.5481291210226951, 1.5, 1.7}, []string{"B-", "D+", "B-", "C", "E", "D-", "D-", "C", "A-", "B", "D", "D", "D+", "D-", "D-", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.7, 1.69, 1.69, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C-", "C-", "C-", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []float64{1.69, 0.2, 0.3, 0.6, 0.8, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.7, 3.6, 0.8179093130273609, 3.8, 3.9, 4.0, 0.1}, []string{"C-", "D-", "D-", "D-", "D", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "D", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 1.0, 4.0, 4.0, 4.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "D", "A+", "A+", "A+"})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []float64{1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.2, 2.019078867628035, 0.9, 2.6}, []string{"C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "B+", "C+", "D", "B-"})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []float64{1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0}, []string{"C-", "C-", "C", "B-", "B+", "B", "B"})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0}, []string{"A+", "B", "E", "A+", "A+", "A+", "A+", "A+", "A+", "B"})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []float64{3.9, 3.7, 3.3, 1.747110500284571, 1.3, 0.5}, []string{"A", "A-", "B+", "C", "D+", "D-"})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []float64{1.0, 1.5, 2.0, 3.1614474163273725, 3.0, 3.0}, []string{"D", "C-", "C", "B+", "B", "B"})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []float64{3.6, 2.719097468784439, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.0341374357785895, 2.1, 1.6, 3.5, 3.2, 0.9, 3.4, 2.6, 3.3}, []string{"A-", "B", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C+", "C+", "C-", "A-", "B+", "D", "A-", "B-", "B+"})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []float64{4.0, 3.0, 0.0, 4.0, 4.0, 0.0, 4.0, 4.0, 4.0, 3.0}, []string{"A+", "B", "E", "A+", "A+", "E", "A+", "A+", "A+", "B"})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5, 1.3, 3.5}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D+", "A-"})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.608217362562206, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 2.7, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.1}, []string{"D-", "D", "D-", "D-", "D-", "D+", "C-", "C", "C+", "B-", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []float64{1.530936876262255, 3.0, 2.7, 1.2, 2.5249306372830596, 3.03614602926769, 2.9, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"C-", "B", "B-", "D+", "B-", "B+", "B", "A", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []float64{3.6, 1.9, 2.7, 0.5, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 3.3, 0.3, 2.5847832150444283, 3.0, 2.8, 2.3, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596, 0.8021147018594553, 2.2}, []string{"A-", "C", "B-", "D-", "B-", "A", "C+", "D+", "C-", "B+", "D-", "B-", "B", "B", "C+", "D+", "A-", "B+", "D", "B-", "D", "C+"})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 2.2807563821317034, 2.2, 3.8, 0.7, 1.7, 3.5, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5, 2.2}, []string{"B", "B-", "D+", "B-", "A", "B", "C+", "C+", "A", "D-", "C-", "A-", "A-", "B", "D-", "D+", "C-", "A-", "C+"})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []float64{3.0, 2.7, 2.4956408192364727, 1.3999000656568406, 3.03614602926769, 2.557523937389682, 3.8, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.7378198540433399, 1.1, 1.5, 2.4956408192364727}, []string{"B", "B-", "B-", "C-", "B+", "B-", "A", "C+", "D-", "C-", "C", "A-", "B", "D", "D+", "C-", "B-"})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []float64{3.9, 3.8, 3.7, 2.1795485013825338, 3.6, 3.5, 3.4, 2.636387703981728, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 3.2, 3.5, 2.6}, []string{"A", "A", "A-", "C+", "A-", "A-", "A-", "B-", "B", "D", "B", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+", "A-", "B-"})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []float64{3.9, 3.6759088043422827, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 0.7, 2.019078867628035, 2.7, 2.6, 2.5, 3.5913526622381533, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0, 2.2, 3.4}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "D-", "C+", "B-", "B-", "B-", "A-", "B-", "C+", "C+", "C+", "C", "C+", "A-"})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []float64{3.0752879252940226, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 1.5}, []string{"B+", "B-", "C-", "C-", "C", "B-", "B+", "B", "C-"})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []float64{2.7, 1.2, 2.5, 2.9042970164851347, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5481291210226951, 1.5, 1.7, 2.8, 0.0}, []string{"B-", "D+", "B-", "B", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D", "D", "D+", "D-", "C-", "C-", "B", "E"})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []float64{3.7, 3.3, 1.7061695985691503, 1.3, 2.1687932232504803, 0.5}, []string{"A-", "B+", "C", "D+", "C+", "D-"})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []float64{3.6, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.5, 3.7352971426398023, 0.9063108397552643, 2.019078867628035, 0.9, 0.1, 2.019078867628035, 1.7}, []string{"A-", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B-", "C-", "C+", "C-", "A-", "A", "D", "C+", "D", "D-", "C+", "C-"})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.3, 0.7, 0.69, 0.0, 3.29}, []string{"A+", "A", "A", "A-", "A-", "B+", "B", "B", "B-", "C+", "C+", "C", "C", "C-", "C-", "D+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 3.0089656924915475, 2.2, 0.7, 1.7, 1.9, 3.5, 0.5, 1.1, 1.5, 1.7, 1.2}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "B+", "C+", "D-", "C-", "C", "A-", "D-", "D+", "C-", "C-", "D+"})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.5, 1.8, 2.2, 1.6561866182447165, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.1}, []string{"D-", "D-", "D-", "D-", "D", "C-", "C", "C+", "C-", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []float64{1.0, 3.5092121454706966, 2.5, 3.0}, []string{"D", "A-", "B-", "B"})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 2.8, 2.5}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "B", "B-"})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 1.8743107478666374, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B"})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.8}, []string{"D-", "D-", "D-", "D-", "D", "D+", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "D"})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []float64{0.9799856738365232, 2.0, 1.001174006348176, 1.6302982958036256}, []string{"D", "C", "D+", "C-"})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []float64{2.3192015040868372, 0.9799856738365232, 1.5, 1.0974926345706222, 2.5, 1.6302982958036256}, []string{"B-", "D", "C-", "D+", "B-", "C-"})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []float64{3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5, 3.8}, []string{"B", "B-", "D+", "B-", "A", "B", "A", "C+", "A", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A-", "A"})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []float64{2.7, 1.2, 2.5, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5902848664020242, 0.6813186450656247, 0.5481291210226951, 1.7216864522041253, 1.7}, []string{"B-", "D+", "B-", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D", "D", "D+", "D-", "D-", "D-", "C", "C-"})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 0.7, 0.69, 0.0, 4.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "D-", "D-", "E", "A+"})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []float64{3.0, 2.7, 2.5, 3.03614602926769, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.7378198540433399, 1.5}, []string{"B", "B-", "B-", "B+", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D", "C-"})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 2.3409287010069173, 3.472930434387596, 3.0, 0.9, 2.9, 1.4504570488683117, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 3.3, 2.1}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B-", "A-", "B", "D", "B", "C-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B+", "C+"})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 901, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 3.3, 0.3, 3.2303340591779497, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 0.8, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "B+", "D-", "B+", "B", "B-", "C-", "C+", "C-", "D", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.7207832887584608, 1.3}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D", "D+"})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 2.019078867628035, 3.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 1.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "C+", "B+", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "C"})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []float64{2.2, 0.2, 2.7, 1.29, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 2.492085735325856, 1.7, 2.1, 1.6, 3.5, 0.9, 2.6, 1.7}, []string{"C+", "D-", "B-", "D+", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "D", "B-", "C-"})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []float64{4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 4.0, 3.0, 4.0, 4.0}, []string{"A+", "A+", "A+", "A+", "A+", "A+", "A+", "A+", "B", "A+", "A+"})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []float64{3.9, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.4493513486707315, 2.2615377417153852, 3.5, 2.1, 1.9857472091720034, 2.6}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "C+", "B-", "B-", "B-", "B-", "B-", "C+", "A-", "C+", "C", "B-"})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []float64{4.0, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 2.805533470415009, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 3.29}, []string{"A+", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "B", "C-", "C-", "D+", "C+", "D-", "D-", "E", "B+"})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 3.3422621377038992, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.5249306372830596, 3.8}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "A-", "C-", "C+", "C-", "A-", "B+", "D", "B-", "A"})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []float64{1.530936876262255, 3.0, 2.7, 1.2, 2.5249306372830596, 3.03614602926769, 2.9, 3.8, 2.0341374357785895, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"C-", "B", "B-", "D+", "B-", "B+", "B", "A", "C+", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.5, 2.4, 4.0, 2.3, 2.2, 2.1, 3.6}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "A+", "C+", "C+", "C+", "A-"})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []float64{3.0, 2.7, 1.2, 2.8759777934749753, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5, 1.5}, []string{"B", "B-", "D+", "B", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "A+", "D+", "D", "C-", "C-"})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []float64{3.5, 3.7, 2.3, 1.7, 3.921301369806522, 0.5, 1.3, 3.5}, []string{"A-", "A-", "C+", "C-", "A", "D-", "D+", "A-"})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []float64{1.0, 3.5092121454706966, 1.5, 2.519679221762928, 2.0, 2.5, 3.0, 2.5, 1.5, 3.5092121454706966}, []string{"D", "A-", "C-", "B-", "C", "B-", "B", "B-", "C-", "A-"})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []float64{2.7, 1.2, 1.2802041150410628, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.9218159113125628}, []string{"B-", "D+", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C"})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []float64{3.6, 1.9, 4.0, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 3.3422621377038992, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 1.396166996884342, 3.8}, []string{"A-", "C", "A+", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "A-", "C-", "C+", "C-", "A-", "B+", "D", "C-", "A"})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []float64{3.0, 2.7, 2.8759777934749753, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5, 1.5}, []string{"B", "B-", "B", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "A+", "D+", "D", "C-", "C-"})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []float64{0.5982519024543568, 2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.5, 2.0}, []string{"D-", "B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C-", "C"})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []float64{2.0465286113881587, 3.7, 3.3, 2.3, 1.7, 1.3, 0.5}, []string{"C+", "A-", "B+", "C+", "C-", "D+", "D-"})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 1.9952290463544613, 0.3, 2.5847832150444283, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596, 1.7}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "C-", "C", "D-", "B-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "B-", "C-"})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.966523961656619, 2.206719380647742, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 3.9}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "B", "C+", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-", "A"})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 3.5, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5, 0.7}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "A-", "A-", "B", "D-", "D+", "C-", "A-", "D-"})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []float64{3.0, 2.7, 0.7207832887584608, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 2.7, 3.5, 2.8, 0.5, 1.1, 0.7378198540433399, 1.5, 2.7}, []string{"B", "B-", "D", "B-", "B+", "A", "E", "C+", "D-", "C-", "B-", "A-", "B", "D-", "D+", "D", "C-", "B-"})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.9952290463544613, 2.5, 2.5}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "B", "C", "B-", "B-"})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []float64{3.0, 3.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 3.5, 2.8, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5, 1.5}, []string{"B", "A-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "A-", "B", "D-", "A+", "D+", "D", "C-", "C-"})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []float64{3.9, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 4.0, 2.989123794765767, 2.2, 2.1, 2.7}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B-", "B-", "B-", "A+", "B", "C+", "C+", "B-"})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []float64{2.7, 1.2, 2.5, 3.369355625324329, 1.9179639623568823, 0.0, 2.2, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5481291210226951, 1.5, 2.8, 0.0, 0.0}, []string{"B-", "D+", "B-", "A-", "C", "E", "C+", "D-", "D", "C", "A-", "B", "D", "D", "D+", "D-", "C-", "B", "E", "E"})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []float64{3.6, 1.9, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 1.7, 2.1, 3.5, 3.2, 0.9, 0.8876013200359498, 2.6, 2.8, 1.7}, []string{"A-", "C", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "C-", "C+", "A-", "B+", "D", "D", "B-", "B", "C-"})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []float64{2.7, 1.2, 1.2802041150410628, 3.49258323511477, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 3.5, 0.5, 1.1, 0.5481291210226951, 0.7202316538919511}, []string{"B-", "D+", "D+", "A-", "B-", "B+", "A", "E", "C+", "D-", "C-", "A-", "D-", "D+", "D-", "D"})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []float64{2.6634410858206614, 3.0, 2.7, 1.2, 2.5, 3.9, 2.9, 2.5021217157960574, 2.2, 3.8, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5, 3.8}, []string{"B-", "B", "B-", "D+", "B-", "A", "B", "B-", "C+", "A", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-", "A-", "A"})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []float64{3.0, 2.7, 2.4956408192364727, 3.03614602926769, 3.8, 0.0, 2.2, 0.2428413553027755, 0.7, 1.7, 1.9, 0.9849925692786241, 3.5, 2.8, 0.5, 1.1, 1.5, 3.03614602926769}, []string{"B", "B-", "B-", "B+", "A", "E", "C+", "D-", "D-", "C-", "C", "D", "A-", "B", "D-", "D+", "C-", "B+"})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []float64{3.0, 2.7, 1.2, 3.03614602926769, 1.9179639623568823, 0.0, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 3.8, 0.5}, []string{"B", "B-", "D+", "B+", "C", "E", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "A", "D-"})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []float64{3.0, 2.9042970164851347, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 3.03614602926769}, []string{"B", "B", "B-", "D+", "B-", "B+", "A", "E", "C+", "C-", "C", "A-", "B", "D-", "D+", "C-", "B+"})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 2.460601793067368, 3.0, 2.9, 2.8, 2.019078867628035, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.3301548127056266, 2.1, 2.0}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B-", "B", "B", "B", "C+", "B-", "B-", "B-", "B-", "C+", "B-", "C+", "C"})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []float64{3.078272939237423, 3.7, 3.3, 2.3, 0.7207832887584608, 1.3, 0.5, 3.3}, []string{"B+", "A-", "B+", "C+", "D", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []float64{3.5, 3.7, 3.3, 2.3, 1.7, 1.3, 0.01985517592319941, 0.7207832887584608, 1.3, 0.01985517592319941}, []string{"A-", "A-", "B+", "C+", "C-", "D+", "D-", "D", "D+", "D-"})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.1, 2.0, 3.8}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "A"})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 3.9, 1.1, 3.3, 0.3, 3.2303340591779497, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "A", "A", "D+", "B+", "D-", "B+", "B", "B", "B-", "C-", "C+", "C-", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 1.2274322737605134, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "D+", "A-", "B", "D-", "D+", "C-", "A-"})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 1.469249244129425, 1.9952290463544613, 0.3, 2.5847832150444283, 3.0, 2.8, 1.7, 2.1, 1.0974926345706222, 3.5, 3.2, 0.9, 1.7}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "C-", "C", "D-", "B-", "B", "B", "C-", "C+", "D+", "A-", "B+", "D", "C-"})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []float64{0.9799856738365232, 2.0, 1.001174006348176, 1.6302982958036256, 0.9799856738365232, 0.9799856738365232}, []string{"D", "C", "D+", "C-", "D", "D"})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []float64{4.0, 3.4288677280674262, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.3, 2.29, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0}, []string{"A+", "A-", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "C+", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E"})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []float64{2.7, 1.2, 1.2802041150410628, 3.1504355199122633, 3.49258323511477, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 3.5, 0.5, 1.1, 0.5481291210226951, 0.7202316538919511}, []string{"B-", "D+", "D+", "B+", "A-", "B-", "B+", "A", "E", "C+", "D-", "C-", "A-", "D-", "D+", "D-", "D"})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []float64{0.7202316538919511, 2.0, 2.5, 3.0, 0.7202316538919511}, []string{"D", "C", "B-", "B", "D"})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []float64{3.6, 1.9, 2.7, 1.29, 1.9614609849951297, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.7, 1.1, 3.3, 0.3, 3.0, 2.8, 3.2527338037184883, 1.7, 2.1, 1.6, 3.5, 0.9, 2.6, 2.8, 1.9}, []string{"A-", "C", "B-", "D+", "C", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "B+", "C-", "C+", "C-", "A-", "D", "B-", "B", "C"})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []float64{3.6, 1.9, 2.7, 0.5, 0.8662047729715556, 2.5, 3.9, 1.1, 3.3, 0.3, 3.2303340591779497, 3.0, 2.8, 2.4956408192364727, 1.7, 2.1, 1.6, 3.2, 2.019078867628035, 0.9, 2.6, 3.0}, []string{"A-", "C", "B-", "D-", "D", "B-", "A", "D+", "B+", "D-", "B+", "B", "B", "B-", "C-", "C+", "C-", "B+", "C+", "D", "B-", "B"})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 3.31, 2.8, 2.019078867628035, 3.304228449970311, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 3.025309164026438, 2.0}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "A-", "B", "C+", "A-", "B-", "B-", "B-", "B-", "C+", "C+", "B+", "C"})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []float64{3.7, 3.3, 1.7061695985691503, 1.3, 2.1687932232504803}, []string{"A-", "B+", "C", "D+", "C+"})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
	check(t, 950, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 2.3034637938752276, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5, 1.1, 3.0}, []string{"B", "B-", "D+", "B-", "B+", "A", "E", "C+", "D-", "B-", "C-", "C", "A-", "B", "D-", "D+", "C-", "D+", "B"})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 951, []float64{3.6, 1.9, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.7, 1.1, 3.3, 0.3, 3.0, 2.8, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 2.8, 3.9, 2.6}, []string{"A-", "C", "D+", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "C+", "C-", "A-", "B+", "D", "B-", "B", "A", "B-"})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 2.8759777934749753, 0.0, 2.2, 1.7, 1.9, 3.5, 2.8, 0.5, 0.14641797471104145, 1.1, 1.5, 3.03614602926769}, []string{"B", "B-", "D+", "B-", "B+", "B", "E", "C+", "C-", "C", "A-", "B", "D-", "D-", "D+", "C-", "B+"})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 0.7378198540433399, 1.7, 3.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "D", "C-", "B"})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.0, 2.99, 2.7, 2.69, 2.3, 1.396166996884342, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 0.0, 2.7}, []string{"A+", "A", "A", "A-", "A-", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "E", "B-"})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []float64{4.0, 3.9, 3.8, 3.7, 2.867746650867409, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.69, 1.7}, []string{"A+", "A", "A", "A-", "B", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B-", "C-"})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.0341374357785895, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3, 2.5}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C+", "C+", "C-", "A-", "B+", "D", "B-", "B+", "B-"})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []float64{2.7, 1.2, 2.5, 1.9179639623568823, 0.0, 2.2, 0.7, 1.562780356825903, 1.9, 3.5, 2.8, 0.7335880754647408, 1.9614609849951297, 0.8662047729715556, 1.1, 0.6813186450656247, 0.5481291210226951, 1.7216864522041253, 1.7}, []string{"B-", "D+", "B-", "C", "E", "C+", "D-", "C-", "C", "A-", "B", "D", "C", "D", "D+", "D-", "D-", "C", "C-"})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []float64{2.2, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 2.492085735325856, 1.7, 2.1, 1.6, 3.6539558282564455, 0.9, 2.6}, []string{"C+", "D-", "B-", "D+", "A", "B-", "A", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "D", "B-"})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []float64{3.0, 2.7, 1.2, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B", "B-", "D+", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []float64{0.1, 0.8, 0.3, 0.6, 0.14641797471104145, 1.2, 1.5, 1.8, 2.2, 1.6861731437934284, 1.69, 3.1, 3.5, 3.6, 3.7, 3.8, 0.5, 3.9, 4.0, 0.1, 1.69}, []string{"D-", "D", "D-", "D-", "D-", "D+", "C-", "C", "C+", "C-", "C-", "B+", "A-", "A-", "A-", "A", "D-", "A", "A+", "D-", "C-"})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []float64{0.9799856738365232, 2.0, 1.001174006348176, 1.2255111164251886, 1.6302982958036256}, []string{"D", "C", "D+", "D+", "C-"})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 2.019078867628035, 3.3, 0.8, 2.9042970164851347, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 1.2946747418287787, 2.6, 1.9, 0.5}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "C+", "B+", "D", "B", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "D+", "B-", "C", "D-"})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []float64{3.0, 2.7, 1.2, 3.9, 2.9, 3.8, 2.2, 3.8, 0.7, 1.7, 1.2274322737605134, 3.5, 2.8, 0.5, 1.1, 1.5, 3.5, 1.7}, []string{"B", "B-", "D+", "A", "B", "A", "C+", "A", "D-", "C-", "D+", "A-", "B", "D-", "D+", "C-", "A-", "C-"})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 2.0341374357785895, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3, 2.5, 2.0341374357785895}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C+", "C+", "C-", "A-", "B+", "D", "B-", "B+", "B-", "C+"})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []float64{3.0752879252940226, 2.3034637938752276, 0.6053749981062893, 2.989123794765767, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 1.66650216124391, 1.5}, []string{"B+", "B-", "D-", "B", "C-", "C", "B-", "B+", "B", "B", "C-", "C-"})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []float64{3.5, 3.7, 3.4172494458273226, 1.7, 1.3, 0.5, 1.3, 3.5}, []string{"A-", "A-", "A-", "C-", "D+", "D-", "D+", "A-"})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 3.31, 2.019078867628035, 3.304228449970311, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "A-", "C+", "A-", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C"})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []float64{3.6, 1.8225690622126731, 1.9, 2.7, 0.5, 2.5, 1.66650216124391, 3.9, 2.2, 1.1, 1.469249244129425, 3.3, 0.3, 2.5847832150444283, 3.0, 2.8, 2.3, 1.0974926345706222, 3.5, 3.2, 0.9, 2.5249306372830596, 0.8021147018594553, 2.2}, []string{"A-", "C", "C", "B-", "D-", "B-", "C-", "A", "C+", "D+", "C-", "B+", "D-", "B-", "B", "B", "C+", "D+", "A-", "B+", "D", "B-", "D", "C+"})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []float64{2.7, 1.2, 2.5, 1.9179639623568823, 0.0, 0.7, 0.01985517592319941, 1.9, 3.5, 2.8, 0.7335880754647408, 0.8662047729715556, 1.1, 0.5902848664020242, 0.6813186450656247, 0.5481291210226951, 1.5, 1.7, 1.9179639623568823}, []string{"B-", "D+", "B-", "C", "E", "D-", "D-", "C", "A-", "B", "D", "D", "D+", "D-", "D-", "D-", "C-", "C-", "C"})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.5, 1.8, 2.2, 2.7, 3.1, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 3.7}, []string{"D-", "D-", "D-", "D-", "D", "C-", "C", "C+", "B-", "B+", "A-", "A-", "A-", "A-", "A", "A", "A+", "A-"})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []float64{3.9, 3.7, 3.3, 1.747110500284571, 1.3, 1.3}, []string{"A", "A-", "B+", "C", "D+", "D+"})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.9627589397420344, 2.7, 2.69, 2.29, 3.9, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 3.0089656924915475, 0.7, 0.69, 0.0, 4.0}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "B+", "D-", "D-", "E", "A+"})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []float64{3.6, 1.9, 2.7, 0.5, 1.9945831786887105, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.3}, []string{"A-", "C", "B-", "D-", "C", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "B+"})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []float64{3.7, 3.3, 1.7, 1.3, 0.4113411924263526, 0.5, 0.8179093130273609, 0.5, 0.5}, []string{"A-", "B+", "C-", "D+", "D-", "D-", "D", "D-", "D-"})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []float64{2.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 1.1058281634660014, 2.2, 0.7, 2.0169200753553063, 1.9, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7}, []string{"B-", "D+", "B-", "B+", "A", "E", "D+", "C+", "D-", "C+", "C", "B", "D-", "D+", "D-", "C-", "C-"})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []float64{3.0, 2.7, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 1.9, 3.5, 1.1, 0.7378198540433399, 1.5, 3.5}, []string{"B", "B-", "B-", "B+", "A", "E", "C+", "D-", "C-", "C", "A-", "D+", "D", "C-", "A-"})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []float64{2.7, 1.2, 2.5, 3.03614602926769, 1.9179639623568823, 0.0, 2.1562560321230997, 2.557523937389682, 0.7, 0.870282952445668, 1.9, 3.5, 2.8, 0.5, 1.1, 0.5481291210226951, 1.5, 1.7, 0.5, 0.5481291210226951}, []string{"B-", "D+", "B-", "B+", "C", "E", "C+", "B-", "D-", "D", "C", "A-", "B", "D-", "D+", "D-", "C-", "C-", "D-", "D-"})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []float64{0.1, 0.2, 0.3, 0.6, 0.8, 1.2, 1.5, 1.8, 2.2, 2.7, 2.482496149479828, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 0.2}, []string{"D-", "D-", "D-", "D-", "D", "D+", "C-", "C", "C+", "B-", "B-", "A-", "A-", "A-", "A-", "A", "A", "A+", "D-"})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 0.7, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "D-", "D+", "B+", "D-", "B", "B", "C-", "C+", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []float64{3.9, 3.7, 3.3, 1.747110500284571, 1.3, 0.5, 3.3}, []string{"A", "A-", "B+", "C", "D+", "D-", "B+"})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.1795485013825338, 2.5, 3.1603467092537, 3.0, 1.530936876262255, 3.0, 2.1795485013825338}, []string{"B-", "C-", "C-", "C", "C+", "B-", "B+", "B", "C-", "B", "C+"})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []float64{3.0, 3.7, 1.2, 2.5, 3.03614602926769, 3.8, 0.0, 2.2, 0.7, 1.7, 3.5, 1.61331358062491, 0.5, 4.0, 1.1, 0.7378198540433399, 1.5, 1.5}, []string{"B", "A-", "D+", "B-", "B+", "A", "E", "C+", "D-", "C-", "A-", "C-", "D-", "A+", "D+", "D", "C-", "C-"})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 3.066387551847856, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B+", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []float64{2.3034637938752276, 1.4916045811788032, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 1.5, 2.0, 2.3034637938752276}, []string{"B-", "C-", "C-", "C", "B-", "B+", "B", "C-", "C", "B-"})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []float64{3.6, 2.2129211176940524, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6, 3.9}, []string{"A-", "C+", "B-", "D+", "A", "B-", "A", "C+", "D+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-", "A"})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.29, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.847279854631733, 0.69, 0.0, 4.0, 2.69}, []string{"A+", "A", "A", "A-", "A-", "B+", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C-", "C-", "C-", "D+", "C+", "D", "D-", "E", "A+", "B-"})
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []float64{1.0, 1.5, 2.0, 3.0, 2.0}, []string{"D", "C-", "C", "B", "C"})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []float64{3.078272939237423, 3.7, 2.805533470415009, 2.3, 1.7, 1.3, 0.5, 3.3, 2.2646016721191256, 1.3}, []string{"B+", "A-", "B", "C+", "C-", "D+", "D-", "B+", "C+", "D+"})
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []float64{2.2, 0.2, 2.7, 1.29, 2.5, 3.9, 2.2, 1.2141825320982542, 3.3, 0.3, 3.0, 2.8, 2.492085735325856, 1.7, 2.1, 1.6, 3.5, 0.9, 2.6, 1.7, 1.7}, []string{"C+", "D-", "B-", "D+", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B-", "C-", "C+", "C-", "A-", "D", "B-", "C-", "C-"})
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []float64{3.6, 1.9, 2.7, 0.5, 2.5, 3.9, 2.966523961656619, 2.2, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "B-", "A", "B", "C+", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []float64{3.6, 1.9, 2.7, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6, 3.3}, []string{"A-", "C", "B-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "B-", "B+"})
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []float64{3.749681061709162, 4.0, 3.9, 3.608217362562206, 3.7, 3.31, 3.29, 3.0, 2.99, 2.7, 2.69, 2.3, 1.69, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 2.385381226722181, 0.7, 0.69, 0.0, 2.69, 3.31, 1.0434544410010682, 2.29, 3.31}, []string{"A", "A+", "A", "A-", "A-", "A-", "B+", "B", "B", "B-", "B-", "C+", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "B-", "D-", "D-", "E", "B-", "A-", "D+", "C+", "A-"})
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 2.2, 1.1, 3.3, 0.3, 3.0, 2.8, 3.066387551847856, 1.7, 2.1, 1.6, 1.0434544410010682, 3.2, 0.9, 2.5249306372830596}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C+", "D+", "B+", "D-", "B", "B", "B+", "C-", "C+", "C-", "D+", "B+", "D", "B-"})
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []float64{1.4916045811788032, 2.843218225917466, 1.5, 2.0, 2.5, 3.1603467092537, 3.0, 3.0, 3.894381151551462}, []string{"C-", "B", "C-", "C", "B-", "B+", "B", "B", "A"})
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []float64{3.9, 3.7, 2.1003344731606215, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 3.31, 2.8, 2.019078867628035, 3.304228449970311, 2.7, 2.6, 2.5, 2.4, 2.2615377417153852, 2.2, 2.1, 2.0, 2.0, 3.2}, []string{"A", "A-", "C+", "A-", "A-", "B+", "B+", "B+", "B", "B", "A-", "B", "C+", "A-", "B-", "B-", "B-", "B-", "C+", "C+", "C+", "C", "C", "B+"})
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []float64{3.9, 3.7, 3.6, 3.5, 3.4, 3.3, 3.2, 3.1, 3.0, 2.9, 2.8, 2.7, 2.798786831409463, 2.5, 2.4, 4.0, 2.989123794765767, 2.2, 2.1, 2.7}, []string{"A", "A-", "A-", "A-", "A-", "B+", "B+", "B+", "B", "B", "B", "B-", "B", "B-", "B-", "A+", "B", "C+", "C+", "B-"})
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []float64{3.0, 2.7, 1.2, 2.5, 3.03614602926769, 3.8, 2.8, 0.0, 2.2, 0.7, 1.7, 1.9, 1.8743107478666374, 3.5, 2.8, 0.5, 1.1, 1.5, 2.8, 2.8, 2.7, 1.1}, []string{"B", "B-", "D+", "B-", "B+", "A", "B", "E", "C+", "D-", "C-", "C", "C", "A-", "B", "D-", "D+", "C-", "B", "B", "B-", "D+"})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []float64{3.5216090323494273, 3.0, 2.7, 1.2, 3.8, 0.0, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"A-", "B", "B-", "D+", "A", "E", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 0.8, 3.1, 3.0, 2.99, 2.7, 2.69, 2.29, 3.9, 1.8743107478666374, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 4.0, 2.99}, []string{"A+", "A", "A", "A-", "A-", "D", "B+", "B", "B", "B-", "B-", "C+", "A", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "A+", "B"})
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
	check(t, 1000, []float64{4.0, 3.9, 3.8, 3.7, 3.31, 3.0, 2.99, 2.7, 2.69, 2.3, 2.712361637388972, 1.396166996884342, 2.0, 1.99, 1.7, 1.69, 1.69, 1.29, 2.29, 0.7, 0.69, 0.0, 0.0, 2.7}, []string{"A+", "A", "A", "A-", "A-", "B", "B", "B-", "B-", "C+", "B", "C-", "C", "C", "C-", "C-", "C-", "D+", "C+", "D-", "D-", "E", "E", "B-"})
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1001, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.3, 3.2, 3.1, 3.0, 0.9, 2.8, 2.7, 2.6, 2.4, 2.3, 2.2, 2.1, 2.0, 2.4}, []string{"A", "A", "A-", "A-", "A-", "B+", "B+", "B+", "B", "D", "B", "B-", "B-", "B-", "C+", "C+", "C+", "C", "B-"})
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []float64{2.6398053300483975, 0.2, 2.7, 1.29, 3.8, 2.5, 3.9, 2.2, 1.2141825320982542, 1.6400850310177304, 1.1, 3.3, 0.3, 3.0, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 0.9, 2.6}, []string{"B-", "D-", "B-", "D+", "A", "B-", "A", "C+", "D+", "C-", "D+", "B+", "D-", "B", "B", "C-", "C+", "C-", "A-", "B+", "D", "B-"})
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []float64{3.9, 3.8, 3.7, 3.6, 3.5, 3.4, 3.3, 3.1, 3.0, 0.9, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.714133025941265, 2.1004106498793536, 2.0, 2.7}, []string{"A", "A", "A-", "A-", "A-", "A-", "B+", "B+", "B", "D", "B", "B", "B-", "B-", "B-", "B-", "C+", "B", "C+", "C", "B-"})
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []float64{3.0, 2.7, 1.2, 2.5249306372830596, 3.03614602926769, 2.9, 3.8, 1.9104629488624383, 2.2, 0.7, 1.7, 1.9, 3.5, 2.8, 0.5, 1.1, 1.5}, []string{"B", "B-", "D+", "B-", "B+", "B", "A", "C", "C+", "D-", "C-", "C", "A-", "B", "D-", "D+", "C-"})
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, []float64{3.6, 1.9, 2.7, 0.5, 3.8, 2.5, 3.9, 1.5660104994260502, 1.1, 3.3, 0.3, 0.8, 3.0, 3.921301369806522, 2.8, 1.7, 2.1, 1.6, 3.5, 3.2, 2.6}, []string{"A-", "C", "B-", "D-", "A", "B-", "A", "C-", "D+", "B+", "D-", "D", "B", "A", "B", "C-", "C+", "C-", "A-", "B+", "B-"})
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
