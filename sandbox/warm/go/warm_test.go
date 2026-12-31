package warm

import (
	"crypto/md5"
	"encoding/hex"
	"fmt"
	"maps"
	"math"
	"math/big"
	"reflect"
	"regexp"
	"slices"
	"sort"
	"strconv"
	"strings"
	"testing"
	"unicode"
	"unicode/utf8"
)

var _ = []any{md5.Sum, hex.EncodeToString, fmt.Sprint, maps.Keys[map[int]int], math.Abs, big.NewInt,
	reflect.DeepEqual, regexp.MustCompile, slices.Sort[[]int], sort.Ints, strconv.Itoa, strings.Fields,
	unicode.IsUpper, utf8.RuneCountInString}

func TestWarm(t *testing.T) {}
