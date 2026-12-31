package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

// The float literals of the cases can use math.Copysign.
var _ = math.Copysign

func check(t *testing.T, c int, numbers []float64, threshold float64, expected bool) {
	t.Helper()
	result := HasCloseElements(numbers, threshold)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []float64{1.0, 2.0, 3.9, 4.0, 5.0, 2.2}, 0.3, true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []float64{1.0, 2.0, 3.9, 4.0, 5.0, 2.2}, 0.05, false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []float64{1.0, 2.0, 5.9, 4.0, 5.0}, 0.95, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []float64{1.0, 2.0, 5.9, 4.0, 5.0}, 0.8, false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 2.0}, 0.1, true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []float64{1.1, 2.2, 3.1, 4.1, 5.1}, 1.0, true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{1.1, 2.2, 3.1, 4.1, 5.1}, 0.5, false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []float64{1.0, 2.5, 3.0, 4.5, 5.0, 6.5}, 0.4, false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0}, 0.1, false)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []float64{0.5, 0.6, 0.7, 0.8, 0.9}, 0.05, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []float64{10.5, 20.5, 30.5, 25.5, 40.5}, 4.0, false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []float64{1.1, 2.2, 3.3, 4.4, 5.5, 6.6, 7.7}, 0.2, false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []float64{0.1, 0.5, 1.0, 1.5, 2.0}, 0.1, false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []float64{1.2, 2.4, 3.6, 4.8}, 0.8, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []float64{-1.0, -0.5, 0.0, 0.5, 1.0}, 0.3, false)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []float64{-2.0, 2.0, 3.0, 4.0}, 1.5, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []float64{1.0, 2.0, 3.0, 4.0, 5.0}, 0.5, false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []float64{1.0, 2.0, 2.9, 5.0, 6.0}, 4.4, true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []float64{1.0, 2.0, 3.0, 4.0, 5.0}, 1.0, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0}, 6.6, true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []float64{1.0, 2.5, 3.0, 4.5, 5.0, 6.5}, 0.5837785211547324, true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []float64{1.0, 2.0, 3.0, 6.0}, 1.4684959831900988, true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0}, 1.5, true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []float64{0.1, 0.5, 1.0, 1.5, 2.0}, 5.0, true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []float64{1.0, 2.0, 3.0, 6.0}, 0.5, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0, 3.1145064227603365}, 1.5, true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 6.6}, 0.1, false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []float64{-2.0, 2.0, 3.0, 4.0}, 1.7909669082553559, true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []float64{-1.0, -0.5, 0.0, 0.5, 1.0}, 0.05, false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []float64{0.1, 0.5, 1.5, 2.0}, 0.1, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []float64{10.5, 20.5, 30.5, 25.5, 40.5, -1.0}, 4.0, false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []float64{1.0, 1.4684959831900988, 3.0, 4.0, 5.0, 4.0}, 6.6, true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []float64{1.0, 2.0, 3.0}, 1.4684959831900988, true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 3.1145064227603365, 6.6}, 0.001597775988153055, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0, 0.001597775988153055}, 6.622770022559026, true)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []float64{0.5, 0.7, 0.8, 0.9}, 0.05, false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []float64{1.0, 2.0, 3.0, 4.0, 5.0}, 1.4453152842907233, true)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []float64{1.0, 2.5, 3.0, 4.5, 5.0, 6.5}, 0.3, false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []float64{2.2, 3.3, 4.4, 5.5, 6.6, 7.7}, 0.2, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []float64{1.0, 3.0, 4.0, 5.0}, 0.5, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []float64{0.1, 0.5, 1.0, 1.5, 2.0, 0.5}, 0.4, true)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.0, 2.0}, 0.4395081641974091, true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []float64{1.0, 2.5, 3.0, 4.5, 6.5}, 0.3, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 2.4442803957785837, 1.0}, 0.5, true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []float64{1.0, 3.0, 4.0, 5.0}, 30.5, true)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []float64{1.0, 2.5, 3.0, 4.5, 5.0, 5.40171670636793, 5.40171670636793}, 0.3, true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []float64{0.5, 0.6, 0.7, 0.8}, 3.1145064227603365, true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{1.0, 2.0, 6.0}, 1.4684959831900988, true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []float64{1.2, 2.4, 5.5, 4.8}, 2.4, true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []float64{2.2, 3.3, 4.4, 5.5, 6.6, 7.7, 5.5}, 0.2, true)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []float64{1.0, 2.0, 3.0, 6.0}, 0.4, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []float64{-2.0, 3.0, 4.0}, 1.7909669082553559, true)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []float64{0.1, 0.5, 1.0, 1.5, 2.0}, 0.4, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []float64{0.1, 0.5, 1.0, 1.5, 2.0, 6.0}, 4.029509770611085, true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []float64{1.2, 2.4, 6.622770022559026, 4.8}, 3.0791117034371744, true)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []float64{1.0, 2.5, 3.0, 4.5, 5.0, 6.5, 5.51097214523066}, 0.5837785211547324, true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []float64{0.1, 0.5, 1.0, 1.5, 2.0}, 4.8, true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 3.1145064227603365, 6.6}, 25.5, true)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.0, 2.0}, 10.5, true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []float64{1.0, 3.0}, 4.28359856787508, true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []float64{1.0, 2.0, 3.0, 2.9, 6.0}, 0.1, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []float64{1.2, 2.4, 6.32960401348287, 4.8}, 2.4, true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []float64{-2.0, 4.029509770611085, 3.0, 4.0}, 1.5, true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{1.2, 2.4, 6.32960401348287, 4.8}, 2.5, true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.0}, 0.1, true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []float64{1.2, 2.4, 6.32960401348287, 4.8}, 0.1, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []float64{1.2, 2.4, 6.32960401348287, 4.220732489926661}, 1.5434921314453987, true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []float64{-1.0, -0.5, 0.0, 0.5, 1.0}, 3.0791117034371744, true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []float64{2.0, 3.0}, 0.4, false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []float64{0.1, 0.5, 1.0, 1.5, 2.0, 0.5}, 0.5872031050795127, true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []float64{10.5, 20.5, 30.5, 25.5, 40.5}, 4.08640576656449, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []float64{0.5, 0.7, 0.8, 0.9}, 0.5956038469909051, true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0, 3.1145064227603365, 3.7502832308571223}, 1.5, true)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []float64{-2.0, 2.0, 3.0, 4.0}, 6.622770022559026, true)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []float64{10.5, 30.5, 25.5, 40.5}, 4.08640576656449, false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []float64{0.1, 0.5, 1.0, 1.5, 2.0}, 0.5872031050795127, true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0, 0.001597775988153055, 4.08640576656449}, 6.622770022559026, true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []float64{1.0, 2.0, 3.0, 6.0, 2.0}, 0.4, true)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{1.2, 2.4, 6.32960401348287, 4.8, 2.4}, 2.4, true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []float64{1.2, 2.4, 6.622770022559026, 4.8}, 9.342174793939517, true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []float64{2.4, 6.32960401348287, 4.8}, 2.4, true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []float64{1.2, 2.4, 6.622770022559026, 4.8}, 7.7, true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []float64{1.0, 9.342174793939517, 4.0, 5.0}, 30.5, true)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []float64{1.0, 2.0, 3.0, 4.0, 5.0}, 6.622770022559026, true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []float64{0.1, 0.5, 1.0, 1.5, 2.0, 2.7536386742063454}, 0.5872031050795127, true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []float64{0.5, 0.6, 0.7, 0.8, 0.5956038469909051}, 7.7, true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []float64{-1.0, 1.0, 0.0, 0.5, 1.0}, 0.3, true)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.0, 2.0}, 5.5, true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.0, 2.0}, 0.46346457679116604, true)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []float64{1.0, 2.5, 3.0, 5.0, 6.5, 0.4395081641974091}, 0.5837785211547324, true)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []float64{2.2, 3.3, 4.4, 5.5, 6.6, 7.7, 5.5}, 3.3, true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []float64{-2.0, 2.0, 3.0, 4.0}, 0.05, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []float64{2.2, 3.3, 4.4, 5.5, 6.6, 7.7, 5.5}, 0.22976043999045262, true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []float64{1.2, 2.4, 6.622770022559026, 4.8}, 1.5434921314453987, true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []float64{1.2, 2.4, 6.622770022559026, 4.8}, 1.6376315868318712, true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{2.2, 3.3, 4.4, 5.5, 7.7, 5.5}, 0.22976043999045262, true)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []float64{1.0, 0.0, 0.5, 1.0}, 0.3, true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []float64{1.2, 2.4, 6.32960401348287, 4.8}, 0.22976043999045262, false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []float64{1.2, 2.4, 6.32960401348287, 4.8, 2.4}, 0.22976043999045262, true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []float64{1.2, 2.4, 3.6, 4.8, 1.2}, 0.8, true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0}, 1.2, true)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 4.0, 3.1145064227603365, 3.7502832308571223, 4.814818917148268}, 1.5, true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []float64{1.2, 2.4, 6.32960401348287, 4.8}, 1.8783433029023973, true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []float64{1.2, 2.4, 6.32960401348287, 4.8, 4.8, 1.6616978677034633}, 0.09078602525716209, true)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []float64{1.0, 2.5, 3.0, 3.907675941633249, 5.0, 6.5, 4.5}, 0.6417930585021959, true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []float64{1.0, 2.0, 3.0, 2.9, 5.0, 6.0, 2.518151204418766, 2.0}, 2.0, true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []float64{-2.0, 4.029509770611085, 3.0, 4.0}, 25.5, true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.0, false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 1e-05, false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.001, false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.1, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1e-07, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.5, false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 0.25, false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []float64{2.0, 4.0, 6.0, 8.0, 10.0}, 0.4, false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 1.0, true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.0002, false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.01, false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []float64{2.0, 4.0, 6.0, 0.4, 10.0}, 0.3534420658062394, false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []float64{1.0, 0.02, 3.0, 4.0, 5.0, 6.0, 7.0, 0.02}, 0.01, true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 1e-05, false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []float64{2.0, 4.0, 6.0, 8.0, 10.0}, 0.02, false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.0002, false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []float64{0.5, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.7151289158513581, true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []float64{2.0, 4.0, 6.0, 8.0, 10.0}, 4.5, true)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.5876482754436165, true)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 0.01}, 0.001, true)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []float64{0.01, 1e-07, 0.03, 0.04, 0.05, 0.06}, 0.03, true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.05, false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []float64{0.01, 0.03, 0.04, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.0009536407568491921, false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 10.0, true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 3.0}, 0.0002, true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.5815567161870863, true)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 3.496608712535931, true)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.001, 7.0}, 1e-07, false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.01, false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0001}, 3.0, true)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []float64{0.0001, 0.0002, 0.0003, -0.27533868871906764, 0.0004, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []float64{5.0, 0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []float64{0.01, 0.02, 0.03, 2.419821239840023, 0.04, 0.05}, 0.4, true)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.7065364188537329, true)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []float64{5.0, 0.01, 0.02, 0.03, 0.05, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4}, 0.3534420658062394, false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.03791583967678999, true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.23476792155713733, true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []float64{0.01, 0.0005, 0.03, 0.04, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []float64{2.0, 4.0, 6.0, 10.0}, 0.02, false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 1.4554927325266915, true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.5387982733401486, false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.06, 0.06}, 0.001, true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.03, false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []float64{1.0, 0.01, 2.9, 3.0, 5.582758456545748, 3.1, 4.0, 5.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, -1.0}, 5.582758456545748, true)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []float64{0.01, 0.0005, 0.03, 0.04, 0.06}, 3.5, true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []float64{2.0, 4.0, 6.0, 8.0, 5.403976711699473, 10.0}, 0.02, false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []float64{1.0, 2.419821239840023, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []float64{1.0, 0.01, 3.0, 3.1, 0.23476792155713733, 4.0, 5.0, 6.0}, 0.24986270391526247, true)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []float64{0.01, 0.02, 0.03, 2.419821239840023, 0.04, 0.05, 0.05}, 5.0, true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []float64{0.01, 0.03, 0.05, 0.06}, 2.419821239840023, true)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06, 0.01}, 0.001, true)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []float64{2.0, 4.0, 6.0, 8.0, 5.403976711699473, 10.0}, 10.0, true)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4}, 0.0004, false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []float64{0.01, 0.03, 0.04, 0.06, 0.01}, 0.001, true)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []float64{1.0, 2.0, 3.0, 4.0, 0.0005, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0}, 1e-07, false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []float64{0.01, 0.0005, 0.03, 0.04, 0.06}, 1.4554927325266915, true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 5.0, true)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06, 0.01, 0.06}, 0.001, true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 4.922894421556738, true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.0}, 0.5, true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []float64{0.01, 0.02, 0.03, 0.05, 0.06, 0.01}, 0.8868666223424293, true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0}, 4.5, true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.02, false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []float64{2.0, 8.0, 6.0, 8.0, 10.0}, 0.04634346891165053, true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02}, 0.01, true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []float64{0.01, 0.0005, 0.03, 0.04, 0.06}, 10.0, true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 27.0}, 0.5, true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []float64{5.0, 0.01, 0.02, 0.03, 0.05, 0.06}, 3.0, true)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []float64{0.0001, 0.0002, 0.0003, -0.27533868871906764, 0.0009536407568491921, 0.0004, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []float64{0.01, 0.02, -0.27533868871906764, 0.04, 0.05}, 0.0009536407568491921, false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, -1.0}, 0.0002, true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []float64{0.0001, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []float64{1.0, 2.0, 3.0, 4.0, 5.201263047726941, 6.0, 2.0}, 6.228903746346452, true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []float64{5.0, 0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06}, 0.0005, false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02}, 1e-07, true)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []float64{2.0, 4.0, 6.0, 5.403976711699473, 10.0}, 0.02, false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 4.054570532215202, true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []float64{2.0, 4.0, 6.0, 8.0, 10.0, 4.0}, 4.553455122105357, true)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []float64{0.01, 0.02, 0.03, 0.05, 0.06, 0.01}, 1.51437445552473, true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 26.282659737726185, true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 1.0, false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []float64{5.0, 0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.7065364188537329}, 0.04, true)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []float64{5.0, 0.01, 0.027867437909801628, 0.02, 0.03, 0.03791583967678999, 0.05, 0.7065364188537329}, 0.0541052002900725, true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0, 3.0}, 0.2, true)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 27.0, true)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.553455122105357, true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []float64{1.0, 0.06, 2.0, 3.0, 4.0, 5.0, 6.0}, 4.5, true)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []float64{0.0001, -0.22767713648120685, 0.0002, 0.0003, 0.0004, 0.0005}, 4.304215741453683, true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []float64{2.0, 4.0, 6.0, 8.0, 10.0}, 1e-07, false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0001}, 4.213857109216827, true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []float64{0.0002, 0.0003, -0.27533868871906764, 0.0004, 0.0005, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []float64{1.0, 2.0, 3.1860965862717294, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.0, true)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []float64{1.0, 2.0, 3.0, 4.0, 5.201263047726941, 6.0, 2.0}, 0.0541052002900725, true)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.2, true)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0004}, 3.0, true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []float64{2.0, 8.0, 6.0, 8.0, 10.0, 8.0}, 0.04634346891165053, true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []float64{5.0, 0.5, 0.01, 0.027867437909801628, 0.02, 0.03, 0.03791583967678999, 0.05, 0.7065364188537329}, 0.0541052002900725, true)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 3.377369558845854, 27.0, -3.5, 3.5}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0003}, 0.03791583967678999, true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []float64{1.0, 5.0733752090151265, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 4.213857109216827, true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []float64{0.01, 0.02, 0.03, 0.05, 0.06, 0.01, 0.02}, 0.8868666223424293, true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 4.304215741453683, 3.5}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4, 4.0}, 27.0, true)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []float64{0.5, 2.5, 3.5, 4.5}, 1.51437445552473, true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.0010156175400534142, false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []float64{1.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.02, false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 2.0606451994556956, 27.0, -3.5, 3.5}, 0.0002, false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 7.0, true)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []float64{1.0, 0.06, 2.0, 3.0, 4.0, 5.0, 6.0}, 4.707106369313676, true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.02}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []float64{2.0, 4.0, 6.0, 8.0, 5.403976711699473, 10.0, 8.0}, 10.0, true)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []float64{0.0003, 0.0, -1.0, 1.0, 2.0, 3.336555491090113, 4.0, 27.0, -3.5, 3.5, 4.0}, 7.0, true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.789287426857672, true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []float64{1.0, 2.601345997419306, 3.7751560509542523, 0.0003, 5.0, 3.849505997336694, 6.0, 7.0}, 0.05, false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915}, 0.001, false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.6094785215808805, true)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.01227074844619054}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05}, 0.001, true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 5.403976711699473, true)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []float64{5.0, 0.01, 0.001, 0.027867437909801628, 0.02, 0.03, 0.03791583967678999, 0.05, 0.7065364188537329}, 0.0541052002900725, true)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []float64{1.0, -0.681675841101453, 3.0, 5.0, 6.0, 7.0, 0.02, 1.0}, 0.00997168438031408, true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []float64{1.9946586793360759, 0.01, 2.9, 3.0, 3.1, 4.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []float64{2.0, 4.0, 6.0, 0.4, 10.0}, 7.0, true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []float64{5.0, 0.01, 0.001, 0.027867437909801628, 0.02, 0.03, 0.03791583967678999, 0.05, 0.7065364188537329}, 4.054570532215202, true)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.8868666223424293, 7.0}, 0.05, false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []float64{0.01, 2.9, 0.03, 0.006716836510310619, 0.04, 0.05, 0.06}, 0.0003, false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 2.6773314921583236, true)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 0.789287426857672, true)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []float64{5.0, 0.01, 0.02, 0.042389595586331735, 0.03791583967678999, 0.05, 0.06}, 0.0006358241690821189, false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []float64{1.0, 2.0, 3.0, 4.0, 5.201263047726941, 6.0, 2.0}, 7.480123341777553, true)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []float64{2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0, 7.0}, 0.49458134691437805, true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []float64{1.0, -0.681675841101453, 3.0, 5.0, 6.0, 7.0, 0.02, 1.0}, 0.009949556820244546, true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []float64{0.0, -1.0, 2.601345997419306, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.789287426857672, true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 2.6773314921583236, true)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []float64{0.01, 0.0005, 0.03, 0.05932438898119835, 0.04, 0.06}, 10.0, true)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 4.304215741453683, 7.0, 0.02}, 1e-07, true)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.05, 0.06}, 2.9, true)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []float64{1.0, 3.0, 4.0, 0.0005, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005, 0.0004}, 3.538513332792748, true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []float64{0.01, 0.04197400456083985, 0.02, 0.03, 0.04, 0.05, 0.01227074844619054}, 3.1860965862717294, true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []float64{2.0, 8.0, 10.0}, 1e-07, false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.02, 0.02}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []float64{-0.7729905017969014, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0, 7.0}, 0.49458134691437805, true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 26.59683000784765, -3.5, 3.5}, 0.5815567161870863, true)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 0.0010156175400534142, 7.0, 0.4999502067248638, 0.02}, 0.01, true)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []float64{1.0, 2.601345997419306, 3.7751560509542523, 0.0003, 5.0, 3.849505997336694, 6.0}, 0.05, false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []float64{0.5, 1.5, 4.707106369313676, 3.5, 4.5}, 0.25, true)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 0.594009877170475, true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []float64{2.0, 4.0, 6.0, 8.0, 10.0, 4.0, 8.0}, 4.553455122105357, true)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []float64{0.5, 1.5, 4.707106369313676, 3.5, 4.5}, 0.24838213403805887, true)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.02, 0.04}, 1.4178614302725, true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []float64{0.0001, 0.8142288290952835, 0.0002, 0.0003, 0.0004, 0.0005}, 0.006716836510310619, true)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 6.228903746346452, true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []float64{1.0, 2.0, 0.01227074844619054, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []float64{1.0, 2.0, 3.0, 4.0, 0.0005, 6.0, 7.0}, 3.7751560509542523, true)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []float64{0.0001, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 2.9, true)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []float64{1.0, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 0.0004, true)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.24838213403805887, false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []float64{0.007380301819928131, 0.03, 0.04, 0.06}, 0.001, false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []float64{2.0, 4.0, 6.0, 3.336555491090113, 0.4, 4.0}, 27.0, true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.893857238944507, 0.06, 0.01}, 0.0005073629595648167, true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 0.2827959124952115, true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []float64{0.01, 0.0005, 0.03, 0.04, 0.06, 0.0005}, 0.03791583967678999, true)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []float64{0.01, 0.04197400456083985, 0.02, 0.03, 0.04, 0.05, 0.01227074844619054}, 3.683063618088875, true)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []float64{0.01, 0.0005, 0.03, 0.04, 0.06}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 6.228903746346452, true)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []float64{1.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.5387982733401486, false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4, 4.0}, 0.0001, true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.001, 7.0}, 2.4342970911810413, true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 5.0, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []float64{1.0, 0.01, 3.0, 3.1, 0.23476792155713733, 4.0, 5.0, 6.0, 3.1}, 0.24986270391526247, true)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []float64{1.0, 2.0, 3.0, 4.0, 2.9127653829256737, 6.0, 7.0, 1.0}, 1.4554927325266915, true)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []float64{1.0, 2.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 1.0, true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []float64{1.0, 3.0, 4.0, 0.0005, 6.0, 7.0, 6.0}, 1.9664900052081806, true)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []float64{3.1, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 8.017463880968485, true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []float64{5.0, 0.01, 0.02, 0.03, 0.03791583967678999, 0.045686543793516186, 0.05, 0.7065364188537329}, 0.04, true)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.02}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []float64{1.0, 2.0, 3.0, 3.977951750230848, 0.05, 5.0, 6.0, 7.0}, 0.24838213403805887, false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.001, 7.0}, 6.590944440727386e-08, false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.02}, 2.08429105386396, true)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []float64{1.0, 0.0004, 2.0, 3.0, 4.0, 5.0, 6.0, 0.8868666223424293, 7.0}, 0.05, false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []float64{1.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.4554927325266915, true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.8868666223424293, true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.0009414791763702169, false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []float64{1.0, 2.0, 3.0, 3.315607661618798, 0.05, 5.0, 6.0, 7.0, 2.0}, 0.7065364188537329, true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []float64{2.0, 4.0, 6.0, 0.4, 4.0}, 27.47663087802621, true)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []float64{1.0, 2.0, 3.1860965862717294, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.708086464468263, true)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 3.387037059022768, true)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []float64{2.5634647535263566, 2.0, 8.0, 6.0, 1.9946586793360759, 8.0, 10.0, 8.0}, 0.04634346891165053, true)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 5.0, 6.0, 7.0}, 1.1577330360863296, true)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06}, 8.0, true)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.02, 0.02}, 1.755200520787744, true)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []float64{1.0, 2.419821239840023, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.8508774465041627, true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0001}, 4.213857109216827, true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []float64{0.5, 1.5111094718118094, 2.5, 3.5, 4.5}, 1.0, true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 2.08429105386396, true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []float64{2.08429105386396, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.05, false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []float64{2.0, 4.0, 6.0, 0.5625447923410594, 1.51437445552473, 8.0, 10.0, 4.0, 8.0}, 4.553455122105357, true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0004}, 4.38462765702552, true)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 2.9127653829256737, true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []float64{0.007380301819928131, 0.03, 0.04}, 0.001, false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.7229390243163002, false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 5.0, 6.0, 7.0, 0.05}, 27.0, true)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 2.419821239840023, 7.0}, 0.24838213403805887, false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.0}, 4.553455122105357, true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 4.054570532215202, 0.06, 0.01, 0.06, 0.06}, 0.001, true)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []float64{0.01, 0.02, -0.27533868871906764, 0.04, 0.05}, 0.0011586532919994855, false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06, 0.03}, 8.0, true)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []float64{0.0003, -0.006819962504528854, 0.0004, 0.0005}, 2.9, true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.0002, true)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []float64{0.01, 0.02, 0.03, 2.419821239840023, 0.04, 0.05, 0.05}, 5.0733752090151265, true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.01227074844619054}, 1.6744630044015771, true)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []float64{0.0001, 0.0003, -0.006819962504528854, 0.0004, 0.0005, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0, 2.9}, 27.0, true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []float64{0.01, 0.02, 0.03, 0.059325791236410234, 0.05, 0.02, 0.02}, 1.755200520787744, true)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []float64{5.0, 0.01, 0.02, 0.03, 0.05, 0.06}, 0.2827959124952115, true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []float64{0.01, 0.0005, 0.013650230553729176, -0.06780664179497922, 0.06}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []float64{2.0, 4.0, 5.014828008723355, 0.4, 0.0003}, 0.0001, false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.02}, 2.3274149956104866, true)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []float64{4.0, 5.014828008723355, 0.4, 0.0003}, 0.0001, false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []float64{0.01, 0.02, 0.03, 0.05, 0.06, 0.01, 0.02}, 0.4669443330518358, true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 7.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.9402189819540485, 6.0, 5.014828008723355}, 1e-07, false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []float64{0.01, 0.02, 0.03, 0.04, 2.6773314921583236, 0.02}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []float64{0.0001, 0.0003, -0.27533868871906764, 0.0009536407568491921, 0.0004, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []float64{0.5, 1.5, 2.5, 3.5, 4.825003994623336}, 10.0, true)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []float64{0.01, 0.03, 0.04, 0.05, 0.02, 0.02}, 1.755200520787744, true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []float64{2.0, 6.0, 8.0, 10.0}, 0.04634346891165053, false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []float64{2.0, 6.0, 0.4, 4.0}, 5.3502494242670515, true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 6.68643143495309, true)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []float64{1.0, 2.4342970911810413, 3.0, 0.05, 5.0, 6.0, 0.013650230553729176}, 0.007380301819928131, false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.8868666223424293, 7.0}, 0.03791583967678999, false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []float64{0.0, -1.0, 1.0, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 0.2827959124952115, true)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []float64{0.5, 1.5, 2.5, 4.5}, 1.0, false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 4.304215741453683, 3.5}, 3.7751560509542523, true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []float64{2.0, 4.0, 6.0, 0.4, 10.0, 4.0}, 0.3534420658062394, true)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []float64{2.0, 4.0, 6.0, 0.4, 10.0}, 6.7444627022613926, true)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []float64{3.1, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 10.642878332731314, true)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []float64{2.5634647535263566, 2.0, 8.0, 6.0, 1.9946586793360759, 8.0, 10.0, 8.0}, 0.0010156175400534142, true)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []float64{4.825003994623336, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 0.594009877170475, true)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.600290365588201, false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []float64{0.01, -0.8949378651725157, 0.03, 0.06, 0.0005}, 0.03791583967678999, true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []float64{5.0, 0.01, 0.02, 0.042389595586331735, 0.05, 0.06}, 0.0006358241690821189, false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.399847577172071}, 0.8868666223424293, false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []float64{0.0, -1.0, 1.0, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 10.0, true)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0}, 10.642878332731314, true)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.9402189819540485, 7.399847577172071, 5.014828008723355}, 1e-07, false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []float64{0.0001, 0.0002, 0.0003, 0.0004}, 1e-05, false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []float64{1.0, 3.0, 4.0, 0.0002, 6.0, 7.0}, 0.6470225461664522, false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.05, 0.06}, 0.0008004009304922934, false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0, 2.9}, 5.201263047726941, true)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []float64{3.1, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 7.399847577172071, true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []float64{2.5634647535263566, 2.0, 8.0, 6.0, 1.9946586793360759, 10.0, 8.0}, 0.0010156175400534142, true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0, 5.0}, 0.25, true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []float64{0.9444541835001738, 0.01, 0.03, 0.05, 0.06}, 2.419821239840023, true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 1e-05, 5.0, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []float64{0.0, 0.4999502067248638, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 27.0, true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []float64{0.5, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 27.0}, 0.7151289158513581, true)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05, 0.01}, 1.0360154563405675, true)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []float64{0.5, 1.5, 2.5, 0.04, 2.5}, 1.0, true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []float64{0.9444541835001738, 0.01, 0.03, 0.05, 0.06}, 2.3395504526237794, true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []float64{1.0, 2.0, 0.05, 4.0, 5.0, 6.0, 7.0}, 0.8868666223424293, false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 0.007380301819928131, false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 2.0, 2.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []float64{1.0, 0.01, 2.9, 3.0, 3.1, 5.0, 6.0, 2.9}, 27.0, true)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0002, 0.0005}, 2.6773314921583236, true)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 7.225039884550139, true)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []float64{0.5, -1.0, 4.269982226498507, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 27.0}, 0.5711414757852395, true)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []float64{1.0, 0.01, 3.0, 3.1, 0.23476792155713733, 4.0, 5.0, 6.0}, 1.0360154563405675, true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []float64{1.0, 2.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.3890763430948263, true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []float64{1.0, 2.0, 3.0, 2.0606451994556956, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 1.102977098003074, true)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []float64{0.01, 0.02, 0.03791583967678999, 0.05, 0.06, 0.01}, 0.001, true)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 2.3395504526237794, 0.4}, 0.3534420658062394, true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []float64{0.01, 0.02, 0.03, 0.059325791236410234, 0.05, 0.02, 0.02}, 0.027867437909801628, true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 4.304215741453683, 3.5, 3.5}, 3.131534811796164, true)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.0502891524344419, false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []float64{1.0, 2.0, 3.0, 2.0606451994556956, 8.37882881008273, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 1.102977098003074, true)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []float64{1.0, 0.9871331053114625, 0.02, 5.0, 6.0, 7.0, 0.02, 0.02}, 2.08429105386396, true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []float64{0.01, 0.0005, 0.03, 0.05932438898119835, -0.7326221293497102, 0.04, 0.06}, 6.183363942162173, true)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []float64{1.0, 0.9871331053114625, 0.02, 1.0, 5.0, 6.0, 7.0, 0.02, 0.02}, 2.08429105386396, true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0}, 10.185523116280718, true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []float64{1.0, 2.0, 3.0, 0.0009414791763702169, 5.0, 6.0, 7.0}, 27.193721294621852, true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0004}, 3.2821767032590996, true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0, 7.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 2.9402582316081283, true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []float64{1.0, 2.0, 3.0, 5.0, 6.0, 7.0}, 26.282659737726185, true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []float64{2.0, 4.0, 6.0, 8.0, 5.403976711699473, 10.0}, 0.0009414791763702169, false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 5.014828008723355, 0.0003}, 0.789287426857672, true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []float64{0.5, -1.0, 4.269982226498507, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 27.0}, 0.0003, true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02}, 0.042389595586331735, true)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 0.3534420658062394, true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 2.0}, 0.01, true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []float64{0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06, 0.01, 0.06}, 4.304215741453683, true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []float64{1.0, 0.02, 3.0, 6.0, 7.0, 0.02}, 0.042389595586331735, true)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []float64{0.02, 0.03, 0.04, 1.0360154563405675, 0.05, 0.01227074844619054}, 0.0003, false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []float64{0.0, -1.0, 1.0, 0.04197400456083985, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 0.2827959124952115, true)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []float64{0.01, 0.02, 0.03, 0.04, 2.6773314921583236, 0.02}, 0.005887799165131287, true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []float64{0.01, 0.02, 0.03, 0.059325791236410234, 0.05, 0.02, 0.02}, 1.4993923432941396, true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 3.7839809460634433, true)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []float64{2.0, 4.0, 6.0, 8.0, 10.0, 4.0, 8.0}, 5.131388046991181, true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []float64{-0.7729905017969014, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06}, 8.0, true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []float64{0.0001, 0.01227074844619054, 0.0002, 0.0003, 0.0004, 0.0005}, 0.03791583967678999, true)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []float64{0.5, 4.707106369313676, 3.5, 4.5}, 0.9398359014750373, true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.9558014097399574, true)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.05, 0.06, 2.419821239840023}, 0.001, true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06}, 3.336555491090113, true)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []float64{5.0, 0.01, 0.02, 0.03, 0.03791583967678999, 0.05, 0.06}, 3.1860965862717294, true)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.5263830228573201, 0.02}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06}, 0.0006673677650111161, false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 7.0, 2.0}, 0.3534420658062394, true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []float64{0.01, 2.9, 0.03, 0.04, 8.37882881008273, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05}, 0.0008725863467467227, true)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 0.001, 7.0}, 7.0, true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []float64{2.0, 2.75293271310049, 4.0, 6.0, 8.0, 10.0, 4.0, 8.0}, 0.013650230553729176, true)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []float64{1.0, 2.0, 3.0, 2.0606451994556956, 8.37882881008273, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 1.618801007880505, true)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0}, 0.5387982733401486, false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005}, 0.24838213403805887, true)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 2.419821239840023, 7.0, 2.419821239840023}, 0.24838213403805887, true)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []float64{1.0, 0.01, -0.06815452088182485, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0}, 27.0, true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []float64{5.0, 0.01, 0.02, 0.042389595586331735, 0.05, 0.06}, 1.0847366056573635, true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 1.708086464468263, 0.0003}, 2.75293271310049, true)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []float64{0.0, -1.0, 1.0, 2.0, 5.014828008723355, 3.0, 4.0, 26.59683000784765, -3.5, 3.5}, 0.5815567161870863, true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []float64{0.0001, 0.0003, -0.030250000422550983, -0.006819962504528854, 0.0004, 0.0005}, 2.9, true)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.0004, 0.0005, -0.006819962504528854}, 5.0, true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []float64{0.7096432995314886, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 2.0, 2.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, 1.100738298890903, -3.5, 4.304215741453683, 3.5}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []float64{0.0, -1.0, 1.0, 2.0, 5.014828008723355, 3.0, 4.0, 26.59683000784765, -3.5, 3.5}, 0.9050379093359746, true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []float64{0.01, 0.02, 0.03, 0.01, 4.054570532215202, 0.06, 0.01, 0.06, 0.06}, 0.006716836510310619, true)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 0.05, 2.0, 7.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []float64{1.4993923432941396, 3.1860965862717294, 4.0, 6.0, 8.0, 10.0}, 0.4, false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4}, 0.0004122425760694817, false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []float64{0.5, 1.5, 2.5, -0.27533868871906764, 3.5, 4.5}, 1e-05, false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []float64{0.0003, -0.006819962504528854, 0.0004, 0.0005}, 7.399847577172071, true)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []float64{0.01, 0.02, 0.03, 0.05, 0.01, 0.02, 0.02}, 0.8868666223424293, true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 3.683063618088875, true)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.399847577172071}, 0.0005073629595648167, false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []float64{0.01, 0.02, 0.04, 0.05}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []float64{0.5, 1.102977098003074, 4.707106369313676, 3.5, 4.5, 4.5}, 0.9398359014750373, true)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []float64{0.01, 0.021833973753664755, 0.03, 0.03791583967678999, 0.06, 0.06}, 0.001, true)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 5.014828008723355, 0.0003}, 1.3212198385239968, true)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []float64{0.0, -1.0, 1.0, -0.16326763997955143, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 8.061836554982653, true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []float64{0.0003, -0.006819962504528854, 0.0004, 0.0005}, 4.269616913125106, true)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []float64{0.0001, -0.27533868871906764, 0.0009536407568491921, 0.0004, 0.0005}, 3.0, true)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []float64{2.0, 8.0, 6.0, 8.0, 10.0, 8.0}, 6.228903746346452, true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []float64{4.825003994623336, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 5.403976711699473, true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []float64{5.0, 0.01, 0.02, 0.042389595586331735, 0.05, 3.2821767032590996, 0.06}, 0.0006358241690821189, false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []float64{2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06, 0.03}, 8.0, true)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []float64{0.0001, 0.0002, -0.27533868871906764, 0.0004, 0.0005, 0.0005}, 2.6773314921583236, true)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.7725607080713995, true)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 7.70121119631152, true)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.0}, 0.4331831907404256, true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []float64{4.207007693261625, 1.0, 2.4342970911810413, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.0106005504771685, true)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []float64{2.0, 4.0, 6.0, 8.0, 10.0, 4.0}, 5.131388046991181, true)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []float64{1.0, 0.02, 3.0, 5.0, 1.618801007880505, 6.0, 4.304215741453683, 7.0, 0.02}, 1e-07, true)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []float64{1.0, 2.0, 3.1860965862717294, 3.0, 4.0, 5.0, 6.0, 7.0}, 2.0, true)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 7.0, 0.05}, 3.683063618088875, true)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []float64{1.0, 0.01, 3.0, 3.1, 0.23476792155713733, 4.0, 5.0, 6.0}, 0.2772899676429811, true)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 8.37882881008273, 1.0}, 0.2, true)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.02}, 1.9860730410164709, true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []float64{2.0, 4.0, 6.0, 5.4033516333681195, 0.4, 4.0}, 3.315607661618798, true)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02}, 0.01227074844619054, true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []float64{2.3400273371960676, 4.0, 6.0, 5.4033516333681195, 4.0, 5.4033516333681195}, 0.0001, true)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.580482925816506, -3.5, 3.5, 27.0}, 0.5, true)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []float64{1.0, 0.06, 2.0, 3.0, 4.118042003638617, 5.0, 6.0}, 4.5, true)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.9398359014750373, 0.0004, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []float64{2.0, 6.0, 9.216677069885835, 8.0, 10.0}, 0.04634346891165053, false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []float64{0.0001, -0.22767713648120685, 0.0002, 0.0003, 0.0004, 0.0005}, 5.211766856970217, true)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 2.56619380468057, 2.419821239840023, 7.0}, 0.24838213403805887, true)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []float64{4.825003994623336, 0.5, 1.5, 2.5, 3.5, 4.5}, 0.25, false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []float64{1.0, 2.0, 3.0, 3.977951750230848, 0.05, 5.0, 6.0, 7.0}, 6.632548653669971, true)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []float64{1.0, 2.0, 3.0, 4.0, -0.9072789910697825, 0.05, 5.0, 6.0, 7.0}, 0.02, false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []float64{0.01, 0.0005, 0.03, 0.04, 6.9402189819540485}, 0.893857238944507, true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 27.47663087802621, true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 3.377369558845854, 27.0, -3.5, 3.5}, 0.0004, false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02, 5.0}, 0.01, true)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []float64{0.6655714742375217, 1.0, 2.4342970911810413, 3.0, 0.021833973753664755, 0.05, 5.0, 6.0, 0.013650230553729176}, 0.007380301819928131, false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06, 0.04634346891165053}, 2.679379582047326, true)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []float64{4.825003994623336, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 5.411626898204074, true)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []float64{0.0001, 0.0003, -0.006819962504528854, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 2.0, 7.0}, 0.5711414757852395, true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 6.0, 2.0}, 0.022759404545522027, true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.02}, 1.755200520787744, true)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []float64{1.0, 0.01, 2.9, 3.1, 4.0, 5.0, 6.0, 2.9}, 27.0, true)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []float64{0.02, 0.059325791236410234, 0.05, 0.02, 0.02}, 1.4993923432941396, true)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []float64{0.0003, -0.006819962504528854, 0.0004, 0.0005}, 4.340828290832549, true)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []float64{2.0, 4.0, 6.0, 8.0, 5.403976711699473, 10.0, 8.0, 6.0}, 10.0, true)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []float64{0.0001, 0.0003, -0.27533868871906764, 0.0009536407568491921, 0.0004, 0.0005}, 0.7414707820047213, true)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0}, 0.44762851805972015, false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []float64{0.01, 2.9, 1.0360154563405675, 0.04, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05, 0.01, 0.03}, 1.0360154563405675, true)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 5.0, 6.0, 7.0}, 0.802637240504182, false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []float64{2.0, 6.0, 8.0, 10.0}, 1e-07, false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []float64{0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 0.6489175574170188, true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5}, 6.228903746346452, true)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, -3.5}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []float64{0.01, 0.0005, 0.03, 0.05932438898119835, 0.04, 0.06}, 10.790844489872772, true)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5}, 7.0, true)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 7.0, 2.0, 0.05, 3.0}, 0.3534420658062394, true)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []float64{2.0, 4.0, 6.0, 0.4, 10.0}, 0.9558014097399574, false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 0.04, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []float64{0.0, 2.659980261058331, -1.0, 1.0, 2.0, 0.021833973753664755, 4.0, 27.0, -3.5, 3.5, 3.5}, 6.228903746346452, true)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []float64{4.255813280022656, 6.0, 8.0, 5.403976711699473, 10.0}, 0.7956675398145175, true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []float64{0.01, 0.24838213403805887, 0.02, 0.03, 0.04, 2.6773314921583236, 0.02}, 0.005887799165131287, true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []float64{0.0002, 0.0003, 0.0004, 0.0004485548180518373, 0.0003, 0.0003}, 0.594009877170475, true)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []float64{0.0001, 0.0002, 0.0003, 3.336555491090113, 0.0004, 0.0005}, 3.1, true)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 6.0}, 4.5, true)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []float64{1.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.4532228429190308, false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []float64{1.0, 2.9, 3.0, 3.1, 4.0, 6.3735257878253915, 6.0, 2.9}, 27.0, true)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []float64{0.01, 0.03, 0.04, 0.05, 0.02, 0.02}, 0.0008004009304922934, true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []float64{0.01, 1e-07, 0.03, 0.04, 0.05, 0.06, 0.06}, 1.7911713583873752, true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []float64{1.0, 2.0, 3.922035319334845, 8.37882881008273, 4.0, 0.05, 5.0, 6.0, 7.0, 2.0}, 1.102977098003074, true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []float64{0.01, 0.03, 0.03791583967678999, 0.893857238944507, 0.06, 0.01}, 0.0005073629595648167, true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []float64{0.0, -1.0, 2.5, 2.0, 3.0, 4.0, 27.0, -3.5, 4.304215741453683, 3.5}, 3.7751560509542523, true)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []float64{1.0, 0.02, 5.0, 6.0, 7.0, 0.02, 5.0}, 2.3274149956104866, true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []float64{1.0, 2.601345997419306, 3.7751560509542523, 0.0003, 5.0, 3.849505997336694, 6.0, 7.0}, 0.021833973753664755, false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []float64{-4.3252207937307645, 0.0, -1.0, 1.0, 2.0, 3.0, 4.0, -3.580482925816506, -3.5, 3.5, 27.0}, 0.5, true)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.04}, 0.0009414791763702169, true)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []float64{0.0, 1.0, 2.0, 3.0, 4.0, 27.0, 3.5, -1.0}, 5.582758456545748, true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []float64{1.0, 2.0, 6.7444627022613926, 3.0, 4.0, -0.9072789910697825, 0.05, 5.0, 6.0, 7.0}, 0.02, false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []float64{1.0, 2.0, 3.0, 4.0, 0.05, 5.0, 7.0, 2.0}, 0.6470225461664522, true)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []float64{0.0, -1.0, 2.0, 5.014828008723355, 3.0, 4.0, 26.59683000784765, -3.5, 3.5}, 0.9050379093359746, true)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []float64{1.9946586793360759, 0.01, 0.0005, 2.9, 3.0, 3.1, 4.0, 6.0}, 0.2, true)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []float64{0.01, 2.9, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915}, 0.0012719939355331437, false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []float64{1.0, 3.0, 4.0, 0.0005, 6.0, 7.0}, 1.7911713583873752, true)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []float64{2.0, 4.0, 6.0, 0.4, 0.3447084736360619, 10.0}, 7.0, true)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005, 0.0004, 0.0001}, 3.538513332792748, true)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, -3.5140033340302423, 27.0, -3.5, 3.5}, 0.0002, false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []float64{1.0, 2.9620795172535885, 3.0, 4.0, 0.0005, 6.0, 7.0}, 1.7911713583873752, true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.6489175574170188, true)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []float64{0.0005, 0.03, 0.06, 0.01}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []float64{0.5, 1.5, 2.5, 3.5, 4.825003994623336}, 9.90308269933195, true)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 27.0}, 0.600290365588201, false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0001}, 2.9402582316081283, true)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.9444541835001738, false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []float64{2.0, 4.218733523206513, 6.0, 5.4033516333681195, 3.5285735945225642, 0.4}, 0.00023229691767854852, false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []float64{0.5, 1.5, 4.707106369313676, 3.342595209123399, 4.5}, 0.24838213403805887, true)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []float64{0.0001, 0.0002, 0.0003, 0.8896291569375017, -0.006819962504528854, 0.9398359014750373, 0.0004, 0.0005}, 7.2430807150773235, true)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []float64{2.5634647535263566, 2.0, 8.0, 6.0, 1.9946586793360759, 8.0, 10.0, 8.0}, 0.059957016595901566, true)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []float64{5.0, 0.01, 0.02, 0.03, 0.05, 0.06}, 1.9664900052081806, true)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []float64{0.5, 4.707106369313676, 3.5, 4.5, 4.5}, 0.9398359014750373, true)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []float64{1.0, 0.01, 3.0, 3.1, 0.23476792155713733, 5.0, 6.0, 6.0}, 1.0360154563405675, true)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []float64{0.01, 0.03, 0.04, 0.05, 0.02, 0.02}, 1.6364588638792592, true)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []float64{1.0, 2.0, 6.7444627022613926, 3.0, 4.0, -0.9072789910697825, 0.05, 5.0, 4.426265028179823, 7.0}, 0.02, false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []float64{0.5, -1.0, 4.269982226498507, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 27.0}, 0.17240258123693275, true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []float64{2.0, 4.0, 8.0, 10.0}, 0.02, false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []float64{0.0001, 0.0002, 0.0003, -0.006819962504528854, 0.9398359014750373, 0.0004, 0.0005}, 0.893857238944507, true)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04, 0.04634346891165053, 0.06, 0.03, 0.03}, 8.0, true)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []float64{0.01, 0.02, 0.03, 3.336555491090113, 0.04, 2.6773314921583236, 0.02}, 0.005887799165131287, true)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []float64{4.825003994623336, 0.0003, 0.0004, 5.904014104282201, 0.0005, 0.0003, 0.0003, 0.0005}, 5.403976711699473, true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []float64{0.0001, 0.0002, 0.0003, 0.0004}, 3.0, true)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []float64{0.802637240504182, 0.01, 0.02, 0.03, 0.04, 0.05, 0.02, 0.02}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []float64{0.01, 0.02, 0.03, 0.059325791236410234, 0.05, 0.02, 0.02}, 1.144602497157043, true)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []float64{0.8142288290952835, 0.0002, 0.0003, 0.0004, 0.0005, 0.0003, 0.0003}, 0.006716836510310619, true)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []float64{6.7444627022613926, 2.0, 4.0, 6.0, 8.0, 10.0}, 0.4, false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 0.02}, 0.021833973753664755, true)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []float64{0.01, 0.03, 0.05, 0.06892408290740569}, 2.419821239840023, true)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []float64{1.0, 3.0, 5.0, 6.0, 7.0}, 26.282659737726185, true)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []float64{1.0, 2.4342970911810413, 3.0, 4.0, 0.033961556329515134, 5.0, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []float64{1.0, 2.0, 3.0, 7.038704429028608, 0.009949556820244546, 2.9127653829256737, 6.0, 7.0, 1.0}, 1.4554927325266915, true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []float64{0.0, -1.0, 1.0, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 0.8548480106066842, true)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []float64{2.0, 4.0, 6.0, 0.5625447923410594, 1.51437445552473, 8.0, 10.0, 4.0, 8.0}, 1.100738298890903, true)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 1.0}, 0.05807174308470063, true)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []float64{5.0, 0.01, 0.02, 0.03, 0.05, 0.06}, 0.000867131833869878, false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []float64{0.01, 2.9, 2.419821239840023, 0.03, 0.04634346891165053, 0.06}, 3.849505997336694, true)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []float64{1.0, 2.0, 3.0, 5.0, 6.0, 0.001, 7.0, 7.0}, 3.7751560509542523, true)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []float64{0.01, 0.0005, 0.03, 0.05932438898119835, 0.04, 0.06, 0.01}, 10.0, true)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []float64{0.01, 2.9, 0.03, 0.04, 8.37882881008273, 0.05, 0.06, 1.4554927325266915, 0.05}, 1.144602497157043, true)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []float64{1.0, 0.02, 3.0, 5.0, 6.0, 7.0, 4.207007693261625, 0.02}, 0.042389595586331735, true)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []float64{0.01, 0.02, 0.03, 0.059325791236410234, 0.05, 0.02, 0.02, 0.02}, 1.144602497157043, true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -2.8177684712300657, 3.5}, 0.789287426857672, true)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.029170043001495866}, 0.9542865797125952, true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []float64{0.02, 0.03, 0.04, 0.009949556820244546, 0.05, 0.01227074844619054}, 0.0003, false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []float64{0.0001, 0.0002, -0.27533868871906764, 0.0004, 0.0005}, 2.6773314921583236, true)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []float64{0.01, 0.03, 0.04, 0.05, 0.06, 1.4554927325266915, 0.03, 0.05}, 0.001, true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []float64{1.0, 2.4342970911810413, 4.0, 0.05, 5.325152364221977, 6.0, 7.0}, 27.0, true)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []float64{0.5, 4.707106369313676, 3.5, 4.5}, 1.3488978560690985, true)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []float64{0.7725607080713995, 0.01, 0.0005, 0.013650230553729176, -0.06780664179497922, 0.06}, 2.1457170401182233, true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []float64{0.01, 0.03, 0.05, 0.06}, 3.1860965862717294, true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []float64{0.0, -1.0, 1.0, 2.0, 3.829071338957891, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 2.601345997419306, true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []float64{1.0, 2.0, 3.0, 4.0, 0.0005, 6.0, 7.0}, 4.437496596436557, true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []float64{0.01, 0.02, -0.27533868871906764, 0.04, 0.05}, 26.59683000784765, true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []float64{0.0, 1.0, 2.0, 3.0, 4.0, 27.0, 3.5, -1.0}, 5.000839689569684, true)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []float64{1.0, 2.0, 3.0, 4.0, 0.0005, 6.0, 7.0, 4.0}, 1.1411672170968274, true)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []float64{0.0, -1.0, 1.0, 2.0, 3.829071338957891, 3.0, 4.0, 27.423951036085555, -3.5, 3.5, 1.0}, 0.8548480106066842, true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 1.755200520787744, true)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []float64{0.007380301819928131, 0.03, 0.04, 0.06}, 4.255813280022656, true)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []float64{}, 0.5, false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0}, 0.5, false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []float64{1.0, 1.5, 2.0, 2.5, 3.0}, 0.25, false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []float64{1.0, 2.0, 3.0}, 1.5, true)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []float64{1.0, 1.0, 1.0}, 0.01, true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []float64{}, 0.1, false)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []float64{1.0}, 0.5, false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []float64{2.0, 2.0, 2.0, 2.0}, 0.1, true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []float64{1.0, 1.0, 1.0}, 0.5, true)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []float64{1.0, 1.0, 1.0, 1.0}, 0.1, true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 0.05, false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.7083071514757247, true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.06, true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []float64{0.01, 0.02, 0.04, 0.05, 0.06}, 5.0, true)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.5, true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.0008183165574820457, false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 2.0, true)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.0005, false)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []float64{0.0001, 0.0003, 0.0004, 0.0005}, 1e-05, false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []float64{0.01, 0.02, 0.04, 0.05, 0.06, 0.06}, 6.0, true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []float64{2.7988043965985527, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1e-07, false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 1e-05, true)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0}, 4.0, true)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []float64{0.0001, 0.0002, 0.0004}, 1e-05, false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []float64{2.7988043965985527, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 6.188660714217425e-08, false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.25, true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.0, true)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 1.058764554720106, true)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.0007771726708529467, false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 10.0, true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []float64{0.01, 0.02, 3.1, 0.04, 0.05}, 0.0008183165574820457, false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 0.0008183165574820457, true)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 2.5}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []float64{0.0, -1.0, 1.0, 0.25, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 10.360620825036374, true)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.03651838361176652, true)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 2.5}, 1e-07, false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []float64{0.01, 0.02, 0.8648911287584085, 0.04, 0.05, 0.06}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 1e-07, true)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []float64{8.295393364433108e-05, 0.0001, 0.0002, 0.0003, 0.0004849742100830799, 0.0005}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 0.7083071514757247, false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.03651838361176652, false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 0.000548796898517503, true)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.369218129512683, 27.0, -3.5, 3.5, 2.9779710358778804}, 1.058764554720106, true)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 3.0, true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 0.5, true)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 3.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 5.0}, 4.0, true)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.193063041333624, true)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.46351556489778956, true)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []float64{0.01, 0.02, 0.03, 0.7320067664244609, 0.05, 0.06}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 2.5}, 1.4543394246565962, true)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 27.0, true)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 0.8425562127638513, false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []float64{2.7988043965985527, 2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 2.9, true)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 2.5, 0.0005}, 1e-07, true)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []float64{0.0001, 0.0002, 0.0004}, 9.79457777984249e-06, false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []float64{0.0001, 0.0002, 0.0004, 0.0005, 0.0005}, 1e-05, true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []float64{1.0, 2.0, 0.5976080106510826, 3.0, 4.0, 5.0, 2.3835494666772767, 6.0, 7.0, 4.0}, 4.0, true)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []float64{0.01, 0.02, 0.0129477300365736, 0.8648911287584085, 8.295393364433108e-05, 0.05, 0.06, 0.05}, 0.6516471400282701, true)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []float64{1.0, 0.5976080106510826, 3.0, 4.0, 0.0003, 5.0, 2.3835494666772767, 6.0, 7.0, 4.0}, 10.0, true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 0.0}, 0.03651838361176652, true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []float64{2.7988043965985527, 1.0, 2.0, 3.0, 5.0, 6.0, 7.0}, 6.188660714217425e-08, false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []float64{1.0, 3.4789370733342704, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 1.0, true)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.34173466739005054, true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []float64{0.9737832702287503, 0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.05}, 0.0008183165574820457, true)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []float64{2.546056560331472, 0.5, 1.5, 2.5, 3.5, 4.5}, 0.8425562127638513, true)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []float64{-0.5687577928549921, 0.02, 0.03, 0.7830519816499151, 0.05}, 2.448487275020626, true)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []float64{1.0, 0.7320067664244609, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.0, true)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []float64{0.01, 0.02, 0.026252400299697134, 0.04, 0.05, 0.06}, 0.06, true)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []float64{0.0001, 0.0002, 0.0004}, 0.06, true)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []float64{1.0, 2.0, 3.0, 5.0, 6.0, 7.0}, 0.01, false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []float64{0.0001, 0.0003, 0.0004, 0.0005, 0.0005}, 0.34173466739005054, true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0, 1.0}, 0.1, true)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []float64{0.01, 0.02, 0.03, 0.7320067664244609, 0.05, 0.06}, 1.8768547940848141, true)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []float64{6.0, 1.0, 2.0, 3.0, 5.0, 6.0, 6.628754599790156}, 6.188660714217425e-08, true)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.2, 0.06}, 0.0005, false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.05}, 0.24915745094654063, true)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.05}, 0.25, true)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []float64{1.0, 2.0, 3.0036344781111617, 5.0, 6.0, 7.0}, 0.01, false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []float64{0.0001, 0.0003, 0.0004, 0.0005, 0.0005}, 0.5, true)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []float64{0.0001, 0.0002, 0.0003, -0.18624228324769193, 0.0005, 0.0005}, 0.34173466739005054, true)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []float64{0.0001, 0.0003, 0.0003, 0.0004, 0.0005, 0.0005}, 1e-05, true)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []float64{0.0001, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.24915745094654063, true)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 12.782206302056885, true)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 6.0, true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 1.1599131633343557e-07, true)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 5.0}, 4.535382522457198, true)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0, -1.0}, 12.782206302056885, true)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []float64{0.39978460419272444, 0.0001, 0.0002, 0.0003069198215320421}, 0.06, true)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []float64{1.0, 0.06, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 2.3835494666772767, true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 0.038336138077083304, true)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []float64{0.01, 0.02, 0.04, 0.05}, 0.0008183165574820457, false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []float64{0.01, 0.02, 0.03, 0.7320067664244609, 0.05, 0.06}, 3.1, true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.0}, 0.0002, true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 0.038336138077083304, 27.0, -3.5, 1.0, 2.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []float64{0.01, 5.0, 0.02, 0.8648911287584085, 0.04, 0.05, 0.06}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []float64{0.0, -1.0, 1.0, 0.25, 2.0, 3.0, 4.0, 26.131925753714437, 3.5, 2.0}, 10.360620825036374, true)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0, -1.0}, 6.551485608067754, true)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 0.0}, 0.027058224311019348, true)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []float64{0.01, 0.02, 3.1, 0.04, -0.6675338170546472}, 0.0008183165574820457, false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []float64{0.0001, 0.0003, 0.24915745094654063, 0.0004, 0.0005}, 2.3835494666772767, true)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []float64{1.0, 0.7320067664244609, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 4.369218129512683, true)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []float64{0.0, -1.0, 1.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.0, true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []float64{0.01, 0.02, 0.03, 0.04, 3.0036344781111617, 0.05, 0.06}, 0.9413670070035324, true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []float64{0.0001, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []float64{0.01, 0.02, 0.04, 0.05, 0.06, 0.06}, 1.0, true)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []float64{0.01, 0.02, 0.04, -0.5226764317934198, 0.06}, 5.0, true)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0}, 5.0, true)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []float64{5.6316080215521163e-05, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []float64{0.01, 0.02, 0.03, 0.05, -0.5687577928549921}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 0.001, true)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []float64{0.0001, 0.0002, -0.49573144003113767, 0.0003, 0.0004, 0.0005}, 1e-05, false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5}, 0.5, true)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 0.038336138077083304, 27.0, -3.5, 1.0, 2.0}, 4.508041211533442, true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []float64{1.0, 2.0, 0.001, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 4.895244991168478, true)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []float64{1.0, 0.06, 3.0, 4.0, 5.0, 6.0, 7.0}, 4.193063041333624, true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, -0.16633421178266497}, 2.9, true)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.06}, 0.03, true)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.0}, 0.0001, true)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []float64{0.0, -1.0, 0.03, 0.25, 2.0, 3.0, 4.0, 26.131925753714437, 3.5}, 10.196572439827747, true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, -0.15838574353129323, 0.02, 0.04, 0.19855506282254765}, 0.8688009538391689, true)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []float64{2.0, 4.0, 6.0, 8.0, 10.0}, 0.03, false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []float64{0.30040935056104573, 1.5, 3.5, 4.5}, 0.9404814236833526, false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []float64{0.01, 0.02, 0.8648911287584085, 0.04, 0.05, 0.06}, 1e-05, false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765, 0.19855506282254765}, 0.038336138077083304, true)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []float64{0.01, 0.03, 0.04, 0.05, 0.06}, 0.03651838361176652, true)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []float64{0.0001, 0.0002, 0.0003, 0.0005, 2.5}, 1.3415761364417404e-07, false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.6516471400282701, true)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.05}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 3.0}, 3.3079084352327763, true)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []float64{0.0, -1.0, 1.0, 4.508041211533442, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.0, true)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []float64{0.0001, -1.0, 0.0003, -0.18624228324769193, 0.0005, 0.0005}, 0.34173466739005054, true)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.05}, 0.3601068642901701, true)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.7083071514757247, true)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []float64{2.0, 5.297027774100714, 4.0, 6.0, 8.0, 10.0, 2.0}, 0.4, true)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []float64{0.01, 0.02, 0.03, 0.04, 0.03, 0.06}, 0.3646604168795644, true)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.2, 0.0001, 0.06}, 0.0005, false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []float64{0.01, 0.02, 0.03, 0.04, 3.0036344781111617, 0.05, 0.06}, 12.782206302056885, true)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0}, 0.9404814236833526, true)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 26.894236797260636, -3.5, 3.5}, 2.0, true)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []float64{0.027058224311019348, 0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.05, true)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.2337339304353026}, 0.0001, true)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []float64{0.0001, 0.0003, 0.24915745094654063, 0.0004, 0.0005}, 2.1338227658168414, true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []float64{1.0, 2.0, 3.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 0.6516471400282701, true)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []float64{0.0, -1.1790457336152256, 1.0, 3.0, 4.0, 27.0, -3.5, 3.5, -1.0}, 4.0, true)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0, 4.0, 3.0, 3.0, 3.0}, 4.35968221414135, true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []float64{0.0001, 0.0004, 0.7830519816499151, 0.0005, 0.0005}, 0.5, true)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []float64{0.01, 0.02, 0.04, 0.05, -3.5, 0.06, 0.06}, 6.0, true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 7.0, true)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, -0.15838574353129323, 0.02, 0.04, 0.19855506282254765}, 1.3659999377482905, true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []float64{0.0001, 0.0004, 0.7830519816499151, 0.0005, 0.0005, 0.0005, 0.0004}, 1.058764554720106, true)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 5.0, 4.0, 4.0}, 3.75736209595818, true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []float64{0.01, 0.02, 0.03, 0.7830519816499151, 0.04, 0.05, 0.06}, 6.628754599790156, true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []float64{0.01, 0.3646604168795644, 0.02, 0.04, 0.05, 0.06}, 5.0, true)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.05}, 0.6596019358748902, true)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []float64{2.278701849044938, 2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 0.4721319649371413, true)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []float64{0.01, 0.02, 0.03, 0.05, -0.5687577928549921, 0.01}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []float64{0.01, 0.02, 0.03, 0.05, -0.1725130799260981, 0.01}, 0.6998622328872788, true)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []float64{0.01, 0.02, 3.1, 0.04, -0.6675338170546472}, 0.5, true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.01}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []float64{0.0, -1.0, 1.0, 2.0, 0.5, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.7083071514757247, true)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []float64{0.0001, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.8425562127638513, true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 27.0, true)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []float64{0.0001, 0.0002, -0.49573144003113767, 0.0003, 0.0004, 0.0005}, 0.4721319649371413, true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 7.480929430338095, 5.932113294381724}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []float64{1.0, 4.320267231190421, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0}, 5.0, true)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []float64{0.01, 0.02, 0.0, 3.1, 0.04, -0.6675338170546472}, 0.4489610242046808, true)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []float64{1.0, 2.0, 2.9779710358778804, 5.0, 6.0, 7.0, 4.0, 3.0}, 0.15194559879904446, true)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []float64{0.5, 1.5, -0.6675338170546472, 3.5, 6.188660714217425e-08}, 0.05, false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []float64{0.01, 0.02, 0.03, 0.04, 3.0036344781111617, 0.05, 0.06}, 6.188660714217425e-08, false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []float64{0.01, 0.02, 0.0005, 3.1, 0.04, -0.6675338170546472}, 0.5, true)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []float64{0.0001, 0.0002, -0.27655008252474683, 0.0003, 0.0004, 0.0005}, 0.4721319649371413, true)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []float64{0.0001, 0.0004, 0.7830519816499151, 0.0005, 1.5, 0.0005, 0.0005, 0.0004, 0.0005}, 1.058764554720106, true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0}, 1.4543394246565962, true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []float64{0.01, 0.02, 0.04, 0.05, 0.06}, 1e-05, false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []float64{0.01, 0.9236125030833611, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 0.00046679034231423134, true)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 4.35968221414135, true)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []float64{0.01, 0.03, 0.04, 0.06}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 0.8688009538391689, true)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []float64{1.0, 2.0, 3.0, 4.0, 5.0, -0.15838574353129323, 6.0, 7.0}, 1.6347671280320832, true)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []float64{0.01, 0.02, 0.03, 0.04, 0.19855506282254765, 0.02, 0.02}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []float64{2.0, 4.0, 6.60147586581634, 8.0, 10.0}, 1.058764554720106, false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []float64{2.546056560331472, 1.5, 2.5, 3.5, 4.5}, 0.8425562127638513, true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.04}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 2.2853262845343103, true)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 0.0003069198215320421, -3.5, 3.5}, 0.03651838361176652, true)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []float64{0.01, 0.0004849742100830799, 0.04, 0.05, 0.06}, 1e-05, false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 0.0006401492478098946, true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []float64{0.5, 0.7830519816499151, 1.5, 2.5, 3.5, 4.5}, 2.546056560331472, true)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 1.0}, 4.0, true)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []float64{2.9, 0.0002, 0.0004}, 0.06, true)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []float64{0.0001, 1.5, 0.0004, 0.0005}, 1e-05, false)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 17.62685224168221, true)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, -0.16633421178266497}, 26.894236797260636, true)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []float64{0.0001, 0.0002, -0.49573144003113767, 0.0003, 0.0004}, 0.0008183165574820457, true)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []float64{6.0, 1.0, 2.0, 3.0, 5.0, 6.0, 6.628754599790156}, 6.60147586581634, true)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []float64{0.5, 1.5, 2.5, 3.5, 4.5}, 2.1338227658168414, true)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []float64{1.0, 2.0, 0.001, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 4.0}, 4.895244991168478, true)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724, 5.932113294381724}, 7.0, true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []float64{0.0, -1.0, 1.0, 0.25, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.320267231190421, true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 2.5}, 10.196572439827747, true)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []float64{1.0, 2.0, 2.9, 3.0, 3.1, 4.0, 5.0, 6.0, 4.0}, 0.2, true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []float64{1.0, 0.06, 3.0, 4.0, 6.0, 7.0, 1.0}, 4.0, true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []float64{0.01, -0.2596313061937332, 0.03, 0.7320067664244609, 0.05, 0.06}, 0.01, true)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []float64{0.01, 0.02, 0.0129477300365736, 0.8648911287584085, 0.028469429733457938, 8.295393364433108e-05, 0.05, 0.06, 0.07357941163309117}, 2.448487275020626, true)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []float64{0.0, -1.0, 2.293054850153645, 1.0, 2.0, 6.551485608067754, 0.5, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.5067916393688855, true)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.05}, 0.0129477300365736, true)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []float64{0.01, 0.03, 0.04}, 0.001355158686300474, false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, 0.01, -3.5, 3.5, 2.0, -1.0}, 12.782206302056885, true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []float64{2.7988043965985527, 1.0, 2.0, 3.0, 4.0, 6.0, 7.0}, 6.188660714217425e-08, false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 0.0007523447834387034, false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []float64{5.6316080215521163e-05, 0.0002, 0.0003, 0.000217866811863406, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 8.963196087815385, 2.5, 0.0001}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []float64{1.0, 2.0, 3.0, 4.0, 5.0, -0.15838574353129323, 6.0, 7.0}, 1.5873257099119467, true)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []float64{1.0, 0.5976080106510826, 3.0, 4.0, 0.0003, 5.0, 2.3835494666772767, 6.0, 7.0, 4.0}, 10.576387435085449, true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []float64{0.01, 0.03, 0.04, 0.05, 0.06}, 0.24915745094654063, true)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 2.9, true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 5.217263160604513e-06, true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []float64{0.0001, 0.0002, 0.0003, 0.8319124631222921, 0.0004, 0.0005, 8.963196087815385, 2.5, 0.0001}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []float64{0.01, 0.03, 0.04, 0.06, 0.01}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []float64{1.0, 4.5, 2.0, 3.0, 4.0, 10.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0}, 0.9404814236833526, true)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []float64{2.546056560331472, 0.5, 1.5, 2.5, 3.5, 4.5}, 0.8670068029182352, true)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []float64{0.0, 4.862049768627548, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5, 4.862049768627548}, 0.5, true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.05}, 0.6700689435351999, true)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []float64{1.0, 2.0, 0.001, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 4.19635402796494, true)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []float64{1.0, 2.0, 2.9779710358778804, 5.0, 6.0, 7.0, 4.0}, 0.15194559879904446, false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []float64{0.0001, 0.0002, 0.0003, 0.8319124631222921, 0.0004, 2.293054850153645, 0.0005, 2.5, 0.0001}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.05}, 0.0007523447834387034, true)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []float64{0.0, -1.0, 2.293054850153645, 1.0, 2.0, 6.551485608067754, 0.5, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.15962354277733998, false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 2.9, true)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.0}, 0.1, true)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []float64{0.01, 0.02, 0.03, 0.04, 3.0036344781111617, 0.05, -0.15838574353129323, 0.06}, 4.235601995851823e-08, false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.1884230532937705, true)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []float64{0.0001, 0.0003, 0.0003, 0.0004, 0.0005, 0.0005, 0.0001}, 1e-05, true)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 4.19635402796494, true)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0, 5.0}, 0.9404814236833526, true)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []float64{0.6509268804873074, 0.01, 0.02, 0.03, 0.7320067664244609, 0.05, 0.06}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []float64{1.0, 0.06, 3.0, 4.0, 5.0, 6.0, 0.4, 7.0, 4.0}, 4.193063041333624, true)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.029259605557749088}, 2.2853262845343103, true)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []float64{0.027058224311019348, 0.0001, 0.0002, 0.0003, 0.0006401492478098946, 0.0005, 0.0005}, 0.05, true)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []float64{0.6700689435351999, 1.0, 2.0, 3.0, 4.0, 5.0, 5.2880862432816444, 7.0, 8.963196087815385, 4.0, 5.0, 5.0}, 0.9404814236833526, true)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []float64{0.0, 4.862049768627548, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5}, 0.5, true)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []float64{0.48528650783474536, 0.0001394108335292097, 0.0004, 0.7830519816499151, 0.0005, 0.0005}, 0.5, true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []float64{2.546056560331472, 0.5, 1.5, 2.5, 3.5, 4.5, 2.546056560331472}, 0.8670068029182352, true)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []float64{0.01, 0.02, 0.03, 0.04, 0.05}, 3.0036344781111617, true)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []float64{0.01, 0.02, 0.04, 0.05}, 0.6596019358748902, true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []float64{12.782206302056885, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 6.197009991875982, true)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.2337339304353026, 6.0}, 0.0001, true)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []float64{0.00021046356442728928, 0.0001, 0.0002, -0.49573144003113767, 0.0003, 0.0004}, 0.0008183165574820457, true)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []float64{1.0, 2.0, 2.016188570538227, 3.0, 5.0, 6.0, 7.0}, 0.008289598692317044, false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []float64{2.0, 4.0, 6.0, 8.0, 6.188660714217425e-08}, 0.4, false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []float64{0.0001, 0.0002, 0.0003, 0.15962354277733998, 0.0005}, 0.15194559879904446, true)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 4.554151651658612, 7.0, 5.932113294381724}, 0.27170830572348736, true)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5, 0.0}, 0.5, true)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []float64{0.01, 0.02, 0.03, 0.05, -0.5687577928549921, 0.01}, 1.025567025768271, true)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []float64{0.01, 0.02, 0.03, 0.04, 0.19855506282254765, 0.02}, 0.000548796898517503, true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0, 2.0}, 10.0, true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.5377076279022561, true)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []float64{1.0, 2.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 3.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []float64{1.0, 2.0, 0.5976080106510826, 3.0, 4.0, 5.0, 2.3835494666772767, 6.0, 7.0, 4.0}, 4.605516620713152, true)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.17466430323995194, true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []float64{1.0, 4.5, 2.0, 3.0, 4.0, 10.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0, 6.0}, 0.00021046356442728928, true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0, -1.0}, 10.375423940437729, true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []float64{0.0001, 0.0002, 0.0004, 0.0005, 0.0005}, 1.258526307128289e-05, true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724, 5.932113294381724, 5.932113294381724}, 7.0, true)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []float64{0.01, 4.862049768627548, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 0.7690733466089933, true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.03}, 0.0007523447834387034, true)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, -1.0}, 0.5377076279022561, true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724, 7.0}, 1e-07, true)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []float64{0.0001, 0.0003, 0.0003, 0.0004, 0.0005, 0.0005, 0.0001, 0.0003}, 1e-05, true)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []float64{0.01, 0.02, 0.025810774039815212, 0.04, 0.05, 0.06}, 3.3079084352327763, true)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []float64{0.0, -1.0, 1.0, 2.0, 3.426546370607161, 3.0, 4.0, 27.0, -3.5, 3.5, 3.5}, 0.5, true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 5.0, 4.0, 4.0, 7.0}, 5.361067326145201, true)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []float64{0.01, 0.02, 0.04, 0.05, 0.06}, 0.24915745094654063, true)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 17.62685224168221, true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []float64{4.709144679909934e-05, 0.0002, 0.0003, 0.000217866811863406, 10.360620825036374, 0.0004, 2.5, 0.0003, 10.360620825036374}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []float64{5.6316080215521163e-05, 0.0002, 0.0003, 0.000217866811863406, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 0.0007771726708529467, 10.360620825036374}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []float64{4.554151651658612, 0.02, 0.03, 0.04, 0.05}, 3.0036344781111617, true)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []float64{0.027058224311019348, 0.0001, 0.0002, 0.0003, 0.0006401492478098946, 0.0005, 0.0005, 0.0005}, 0.05, true)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []float64{0.01, 0.8688009538391689, 0.04, 0.05, 0.06, 0.06}, 1.0, true)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 5.932113294381724, true)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765, 0.01}, 0.8688009538391689, true)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []float64{0.0001, 0.0002, 0.0004, 0.0005, 0.0007771726708529467, 0.0005}, 0.0129477300365736, true)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []float64{5.361067326145201, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5}, 1.3415761364417404e-07, false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02}, 4.193063041333624, true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []float64{0.9737832702287503, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0, -1.0}, 10.375423940437729, true)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []float64{0.0, -1.0, -0.09112009829948176, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 2.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []float64{0.0, -1.0, 0.03, 0.25, 2.0, 3.0, 4.0, 26.131925753714437, 3.5}, 0.8648911287584085, true)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 0.0004, 27.0, 0.01, -3.5, 3.5, 2.0, -1.0, -1.0}, 12.782206302056885, true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 8.963196087815385, 2.5}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []float64{0.0001, 0.0003, 0.0003, 0.0004, 0.0005, 0.0005, 0.0001, 0.0003}, 1.4084871604544225e-05, true)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []float64{0.01, 0.02, 0.03, 0.04, 0.03, 0.055920116891141534, 0.06}, 0.00046679034231423134, true)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 4.605516620713152, true)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []float64{2.546056560331472, 0.5, 1.5, 2.5, 0.07357941163309117, 3.5, 4.5, 2.546056560331472}, 0.8670068029182352, true)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []float64{0.01, 0.02, 0.04, 0.05, 0.06, 0.06, 0.06}, 1.0, true)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []float64{0.5, 1.5, -0.6675338170546472, 3.5, 6.188660714217425e-08, 3.5}, 0.05, true)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []float64{0.9429851565684986, 0.02, 0.05, 0.06}, 5.0, true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 1.5, true)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []float64{1.0, 0.5976080106510826, 3.0, 4.0, 0.0003, 5.0, 2.3835494666772767, 6.0, 7.0, 4.0}, 2.016188570538227, true)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 1.1237222218893332, true)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []float64{2.0, 5.297027774100714, 4.0, 6.0, 10.0}, 0.4, false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []float64{2.7988043965985527, 2.0, 3.0, 5.932113294381724, 7.0, 5.932113294381724, 2.7988043965985527}, 2.9, true)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []float64{2.7988043965985527, 2.0, 3.0, 4.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 0.03, true)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.19855506282254765, 0.02, 0.04, 0.19855506282254765}, 1.3659999377482905, true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 0.0004, 27.0, 0.01, -3.5, 2.0, -1.0, -1.0}, 12.782206302056885, true)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []float64{0.027058224311019348, 0.0001, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005, 0.0005}, 0.05, true)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.2, 0.0001, 0.06}, 0.0006477611300912572, false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []float64{1.0, 2.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0}, 2.9704822295205475, true)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []float64{1.0, 2.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 3.0}, 3.4247215250962464, true)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.963196087815385, 4.0, 5.0, 5.0, 8.963196087815385}, 0.9404814236833526, true)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []float64{0.01, 0.02, 0.8648911287584085, 0.04, 0.9109419404486887, 0.05, 0.06}, 1.6936908783494355, true)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, -3.5, 3.5}, 2.188339151118696, true)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []float64{2.546056560331472, 0.5, 1.5, 2.5, 3.5, 4.5, 2.546056560331472}, 0.6099166929571569, true)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []float64{6.628754599790156, 0.02, 0.03, 0.04, 0.05}, 0.0008183165574820457, false)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []float64{0.0, -1.0, 1.0, 2.0, 4.0, 26.894236797260636, -3.5, 3.5}, 2.0, true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []float64{2.0, 3.0, 5.0, 5.932113294381724, 7.0, 5.932113294381724}, 0.8648911287584085, true)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 0.0003069198215320421, -3.5, 3.5}, 0.8425562127638513, true)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.2, 0.06}, 0.0003117156621997555, false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []float64{0.01, 3.5, 0.02, 0.03, 0.022911737757520884, 0.05}, 4.859769869019803, true)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []float64{0.01, 0.02, 0.03, 0.04}, 0.0007771726708529467, false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []float64{0.01, -0.6791689619001537, 0.02, 0.03, 0.04, 0.05, 0.06}, 0.06, true)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []float64{0.0001, 0.0003, 0.0004, 0.0005, 0.0005}, 4.5, true)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []float64{0.0001, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.4, true)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []float64{0.01, 0.02, 0.03, 0.7830519816499151, 0.04, 0.05, 0.06, 0.05, 0.01}, 6.628754599790156, true)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.7851321679403163, 0.05}, 0.0007771726708529467, true)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.05061822472212914, 0.06, 0.01}, 0.9236125030833611, true)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []float64{0.01, 0.03, 0.04}, 2.293054850153645, true)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 4.0, 3.0, 3.0, 7.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 1.0, true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 1.0784243887241944, true)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 5.2880862432816444, true)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []float64{0.01, 0.02, 3.1, 0.04, 0.05}, 0.055920116891141534, true)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []float64{5.8932460669743824e-05, 0.0002, 0.0003, 0.0004, 0.0005, 0.0005}, 0.1884230532937705, true)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []float64{0.01, 0.02, 0.03, 0.04, 2.121475900327617, 0.05, 0.06}, 12.782206302056885, true)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []float64{7.327698262552655e-05, 0.24915745094654063, -0.49573144003113767, 0.0003, 0.0004}, 0.0008183165574820457, true)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []float64{1.0, 0.06, 3.0, 4.0, 5.0, 7.0}, 4.193063041333624, true)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []float64{0.01, 0.02, 0.8648911287584085, 0.04, 0.05, 0.7851321679403163, 0.06, 0.8648911287584085}, 0.9737832702287503, true)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []float64{1.0, 3.4789370733342704, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 0.0129477300365736, false)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.04}, 0.0005172209537761298, true)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.10215110330888037, true)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 3.80230126436164, true)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []float64{2.0, 5.297027774100714, 4.0, 6.0, 8.0, 10.0, 2.0}, 0.4194505759272462, true)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []float64{0.8688009538391689, 0.0003, 0.24915745094654063, 0.0004, 0.0005}, 2.1338227658168414, true)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []float64{0.0001, 0.0003, 0.0003, 0.0004, 0.0005, 0.0005, 0.0001, 0.0003, 0.0003}, 1.4084871604544225e-05, true)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.3993502229658934, false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 3.610794371373272, 6.0, 7.0, 0.8688009538391689, 3.0, 3.2337339304353026, 6.0}, 4.554151651658612, true)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 3.0, 3.0, 4.0}, 3.4789370733342704, true)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []float64{0.0, -1.0, 1.0, 2.0, 0.5, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.9164049075273353, true)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []float64{0.01, 0.02, 0.0, 3.1, 0.04, 4.320267231190421}, 0.4489610242046808, true)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []float64{2.9, 0.0002, 0.0004}, 0.06551718965331986, true)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []float64{0.0001, 0.0002, 0.0003, 0.0004, 3.0, 0.0003}, 5.932113294381724, true)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []float64{0.027058224311019348, 0.0001, 0.0002, 0.0003, 4.320267231190421, 0.0004, 0.0005, 0.0005, 0.0004}, 0.05, true)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.9236125030833611, 0.0005, 0.0005}, 0.34173466739005054, true)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []float64{0.01, 0.03, 0.04, 0.05, 0.06}, 1.9255680498201777, true)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 0.7923707008984809, true)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []float64{0.01, 0.03, 0.04, 0.05, 0.06, 0.04, 0.01}, 0.24915745094654063, true)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0, 4.831203365732389, 1.0}, 0.1, true)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []float64{0.01, 0.03, 0.04, 0.05}, 0.7083071514757247, true)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.6732530490080072, true)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []float64{5.6316080215521163e-05, 0.0002, 0.0003, 10.360620825036374, 0.0004, 0.0005, 2.5, 0.0003, 10.360620825036374}, 0.000864368171540714, true)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5, 4.0}, 3.80230126436164, true)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []float64{0.0001, 0.0002, 0.0003, 0.0004, 0.0005}, 0.2366548975305903, true)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []float64{0.01, 0.02, 0.03, 0.04, 0.05, 0.06}, 3.80230126436164, true)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []float64{2.546056560331472, 1.5, 2.5, 3.5, 4.5}, 0.9748345950231323, true)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []float64{0.0001, 4.0, 0.0004, 0.0005, 0.0005}, 1.258526307128289e-05, true)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []float64{0.5, 1.5, 0.0004849742100830799, 2.5, 3.5, 4.5}, 0.05766460375946958, false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []float64{1.0, 2.0, 3.0, 4.0, 4.369218129512683, 6.0, 7.0, 4.0, 0.7690733466089933, 3.0}, 10.360620825036374, true)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []float64{1.0, 3.4789370733342704, 2.0, 3.0, 4.0, 5.0, 3.1, 6.0, 7.0}, 0.4721319649371413, true)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []float64{4.554151651658612, 0.02, 0.03, 0.04, 0.05}, 3.307663458004549, true)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 0.5803213720025598, true)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []float64{0.0, -1.0, 1.0, 2.0, 3.0, 4.0, 27.0, -3.5, 3.5}, 3.75736209595818, true)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []float64{0.5, 0.7830519816499151, 1.5, 2.5, 3.5, 4.5}, 2.9252594886571455, true)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []float64{1.0, 2.0, 3.0, 4.0, 5.0, 7.0, 4.0, 3.0, 3.0, 3.0, 4.0}, 4.35968221414135, true)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []float64{2.0, 3.0, 0.2366548975305903, 5.932113294381724, 7.0, 5.932113294381724}, 3.6353279062810095, true)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []float64{0.0001, 0.0003, 0.0004, 0.0005, 0.0005, 0.0001, 0.0003, 0.0003, 0.0003}, 1.4084871604544225e-05, true)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []float64{0.0001, 0.0002, -0.49573144003113767, 0.0003, 0.0004}, 0.008289598692317044, true)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []float64{0.01, 0.02, 0.03, 0.04, 3.0036344781111617, 0.05, -0.15838574353129323, 0.06}, 2.8139825387707576e-08, false)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []float64{6.0, 1.0, 2.0, 3.0, 5.0, 6.0}, 8.427615438201482, true)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, []float64{0.0001, 0.0002, 0.0003, 0.9236125030833611, 0.0005}, 0.10215110330888037, true)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
