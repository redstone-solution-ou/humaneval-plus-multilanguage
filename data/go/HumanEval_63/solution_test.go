package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := FibFib(n)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: FibFib(%d) = %v, expected %v", c, n, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 2, "1")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1, "0")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 5, "4")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 8, "24")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 10, "81")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 12, "274")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 14, "927")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 20, "35890")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 0, "0")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 15, "1705")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 23, "223317")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 21, "66012")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 25, "755476")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 13, "504")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 19, "19513")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 57, "222332455004452")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 22, "121415")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 24, "410744")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 56, "120879712950776")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 18, "10609")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 0, "0")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 1, "0")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 58, "408933139743937")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 11, "149")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 26, "1389537")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 60, "1383410902447554")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 4, "2")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 59, "752145307699165")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 16, "3136")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 27, "2555757")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 28, "4700770")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 3, "1")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 17, "5768")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 61, "2544489349890656")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 62, "4680045560037375")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 29, "8646064")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 30, "15902591")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 31, "29249425")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 32, "53798080")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 48, "922906855808")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 47, "501774317241")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 46, "272809183135")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 55, "65720971788709")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 49, "1697490356184")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 50, "3122171529233")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 51, "5742568741225")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 52, "10562230626642")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 53, "19426970897100")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 54, "35731770264967")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 33, "98950096")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 73, "3814116544533214284")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 34, "181997601")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 63, "8607945812375585")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 45, "148323355432")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 72, "2073693258389777176")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 98, "15762679542071167858843489")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 100, "53324762928098149064722658")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 97, "8569995677610263592944752")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 71, "1127444240280152749")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 43, "43844049029")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 9, "44")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 35, "334745777")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 44, "80641778674")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 99, "28992087708416717612934417")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 102, "180396380815100901214157639")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
}
