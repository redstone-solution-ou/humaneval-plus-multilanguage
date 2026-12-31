package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, date string, expected bool) {
	t.Helper()
	result := ValidDate(date)
	if result != expected {
		t.Fatalf("case %d: ValidDate(%q) = %t, expected %t", c, date, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "03-11-2000", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "15-01-2012", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "04-0-2040", false)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "06-04-2020", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "01-01-2007", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "03-32-2011", false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "", false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "04-31-3000", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "06-06-2005", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "21-31-2000", false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "04-12-2003", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "04122003", false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "20030412", false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "2003-04", false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "2003-04-12", false)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "04-2003", false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "12-31-1999", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "02-29-2021", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "04-31-2022", false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "11-31-2023", false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "00-01-2000", false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "13-01-2000", false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "01-00-2000", false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "01-32-2000", false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "02-30-2000", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "06-04-202", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "01-000-2000", false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "04-31-022", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "04-2022", false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "01-00-20000", false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "01-32-20000", false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "13-01-20", false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "11-3104-202223", false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "01-32-01-000-200020000", false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "02-29-204-31-202221", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "044-2022", false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "11-11-31-20233104-213-01-2002223", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "02-230-2000", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "011-3104-2022231-32-01-000-200020000", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "11-43104-3202223", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "04-01-00-20001-20", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "192-31-1999", false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "01-32-01-0006-04-2020-200020000", false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "010-32-2000", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "002", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "13-031-20000", false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "02-29-204-31-202-29-202102221", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "11-311-2023", false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "0202", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "04-01-01-000-200000-20001-20", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "192-31--1999", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "192-31011-3104-2022231-32-01-000-200020000--19919", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "013-04-01-00-20001-20031-20000202", false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "-04-2022", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "11-31011-3104-2022231-32-01-000-2000200002223", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "04-01-32-2000031-2022", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "-11-431204-3202223", false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "13-031-2001-32-001-32-01-0006-04-2020-2000200001-0006-04-2020-200020000000", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "000-01-2000", false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "04-31022", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "11-3120212-31-19993", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "02-29-204-310-202-29-202102221", false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "04-01-032-2000031-2022", false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "192-1999", false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "11-31011-3104-2022231-32-01-000-2000200002212-31-199923", false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "11-02-230-20003120212-31-19993", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "11-13-01-202023", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "02-2330-2000", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "01-000-202-2330-2000", false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "01-04-2022-32-2000", false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "11-3101-32-200004-202223", false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "01-32-000", false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "11-311-3", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "02213-01-2000", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "011-431004-3044-202220192-1999222302", false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "11-02-230-20003120212-31-219993", false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "00-0113-01-20-2000", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "02-229-2021", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "04-01-01-0011-11-31-20233104-213-01-20022230-200000-20001-20", false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "013-04-01-00-20001-20031-2000020201-00-2000", false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "02-230-200", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "011-3104-2022231-32-01-000-202213-01-2000020000", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "101-00-20000", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "11-219993", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "00-0113-01-201-32-200002000", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "02-230-20000", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "11-11-31-2000-0113-01-20-20003-01-2002223", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "11-02-230-220003120212-31-19993", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "00202", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "-04-310222", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "02-29-204-31-11-311-302-29-202102221", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "04-01-01-0011-11-31-20233104-213-01-20022230-200000-20001-", false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "04-004-31-20221-32-2000031-2022", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "13-031-2000000-0113-01-201-32-200002000", false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "04-01-01-0011-11-31-20233104-213-0101-00-2000001-", false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "01-32-0000", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "11-31011-3104-2022231-32-01-000-", false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "04-31-20-22", false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "02-29-2020", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "13-01-2020", false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "04-31-2020", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "02-30-2020", false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "2020-06-04", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "06/04/2020", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "2020-06--04", false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "2020-06-042020-06--04", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "2020-04", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "02-30-06/04/20202020", false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "202020-06-042020-06--04201-00-20000-06--04", false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "04-02-29-202131-2020", false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "01-00-20002020-06--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "02-30-06/042/20202020", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "26020-06-042020-06--04", false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "04-313-01-20201-2020", false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "13-01-21020", false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "02-30-06/042/20202006/04/202020", false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "02-29-202-02-29-20201", false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "02-3004-02-29-202131-2020-06/04/20202020", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "02020-06-042020-06--041-00-2000", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "04-02-29-202020-06-042131-2020", false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "2020-0413-01-21020", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "20020-06-042020-06--04", false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "020-30-06/042/2002-29-2021202020", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "02020-06-042020-06-02-30-06/042/20202020-041-00-2000", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "26020-02020-0413-01-210204", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "04-02-29-2-2020", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "02-3004-02-29-202131-/20202002-30-06/042/20202006/04/20202006/04/20202020", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "260202-06-042020-06--04", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "01-00-20002020-0602-29-2020--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "04-04-02-29-202131-202020", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "02-30-06/04202020", false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "02-30-06/042/20020", false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "202-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020020-06--04", false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "26020-02020-04131-210204", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "WXDu", false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "20202-30-06/042020200-WXDu04", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "26020-06-0420206-06--04", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "02-30-06/2020", false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu", false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "02-2-202-02-29-20201", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "04-02-292-202131-2020", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "01-00-20002020-04-02-29-2-202006--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "20020-06-02-3004-02-29-20213104-04-02-29-202131-2020202020202042020-06--04", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "00-010-2000", false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "20020-06-042020-06-04-31-2020-04", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "20202-30-06/0420202000-WXDu04", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "020-30-06/042/20004-04-02-29-202131-202020020", false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "W02-30020202-30-06/0420202000-WXDu044-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "02-3004-02-29-2002131-2020-06/04/202020", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "2020-06-044", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "202020-06-042020-06--0420020-06-042020-06-04-31-2020-04201-00-20000-06--04", false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "02-30-026/042/20020", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "021-32-26020-06-042020-06--042000", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "2020-2020-06-042020-06--0404", false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "20202-30-06/04202WXDu04", false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "20020-04", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "01-00-20002020-0602-29-2020--02-30-06/024/2020202004", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "02-29-2020-0413-01-210200", false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "020-30-06/042/2002-2-2021202020", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "2020-2020-06-042020-06--00404", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "04-31-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "04-04-02-29-231-202020", false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "02-30-206/042/20020", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "02-30-06/202004-313-01-20201-2020", false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "04-31-2002-42/2002020", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "02-30-026/0420202-30-06/0420202000-WXDu042/20020", false)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "26020-06-04202001-00-20002020-0602-29-2020--02-30-06/04/20202020046-06--04", false)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "02020-2020-2020-06-042020-06--040402-30-06/042/20202020-041-00-2000", false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "06/04/20020", false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "02-29-202-020020-06-042020-06--042-29-20201", false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020", false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "04-31-200", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "02020-2020-2020-06-042020-06--040406-0422020-06-02-30-06/042/20202020-041-00-2000", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "020-30-062/042/2002-2-2021202020", false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/042/2002-29-202120202020", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "04-02-29-2-W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu2020", false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "02-230-206/042/20020", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "02-30-06/042/202020", false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/0020", false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "13-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/2002020", false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "02-30-06/042/2002", false)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "02-3004-02-29-202131-/20202002-30-06/042/20202000", false)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "04-02260202-06-042020-06--04-292-2021301-2020", false)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "20020-004-02260202-06-042020-06--04-292-2021301-20204", false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "01-00-2000/2020202004", false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "00-01-220020-06-042020-06--040000", false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "02-3004-02-29-202131-2020-06/004/2020202002-30-206/042/20020", false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "02-2020-30-06/042/20004-04-02-29-202131-2020200209-2020", false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "2020-06--13-01-2102004", false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "e", false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "04-02-292-20213104-02260202-06-042020-06--04-292-2021301-2020-2020", false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "2002020-06-042020-06--04201-00-20000-06--02-3004-02-29-202131-2020-06/04/2020202004", false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "02020-040-01-2000", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "02-02-29-20202-041WXDu3-01-21020029-2021", false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "202020-06-042020-06--0420020-06-042020-06-204-31-2020-04201-00-20000-06--04", false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "20020-06-042020--06-04-02-292-2020-06--04202131-2020-04", false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "04-02-29-2021302020-0409-01-20001-2020", false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "020020-06-02-3004-02-29-20213104-04-02-29-202131-2020202020202042020-06--040-01-220020-06-042020-06--040000", false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "00-01-220020-06-0420020-06--040000", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "01-00-20002020-04-02-29-2-202006--02-30-06/04/2020", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "04-026020-06-0420206-06--042260202-06-042020-06--04-292-2021301-2020", false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "02-30-206/042/2002-30-026/0420202-30-06/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "0020-30-062/042/2002-2-2001-00-20002020-0602-29-2020--02-30-06/024/202020200421202020", false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "020-30-062/042/2002-2-06/04/20202021202020", false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "06/004/20002-30-06/042/2020202020", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "020-30-062/042/2002-2-06/04/20202021200", false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "13-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/02-30-06/202004-313-01-20201-20202002020", false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "02-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "20202-30-06/0422020200-WXDu04", false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "202-3004-02-29-202131-26020-06-0420206-06--04", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020", false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "02-30-02/20020", false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "2020-06--133-01-2102004", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "04-02-2-2020", false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "0WXDu6/042/20020", false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "06020-30-062/042/2002-2-2021202020/04/2020", false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "20202-30-06/04202220020-040200-WXDu04", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "020-30-062/042/2002-2-06/04/2020202", false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "20020-06-042020-606--04", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "02-30-26020-02020-04131-21020406/04/20202020", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "2020-06020-30-062/042/2002-2-06/04/20202021202020-044", false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "13-01-22020", false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "W02-3004-02-29-202131-20021-32-26020-06-042020-06--042000202002-30-06/042/20202006/04/20202006/04/20202020XDu", false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "020-30-06/042020-06--13-01-210200420004-04-02-29-202131-202020020", false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "02-29-202-020020-06-042020-06--002-30-026/0420202-30-06/0420202000-WXDu042/2002042-29-20201", false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "02020-2020-2020-06-042020-06--040406-0422020-06-02-30-06/042/20202020-02-30-206/042/20020041-00-2000", false)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "202020-06-042020-06--0420020-06-042020-06-204-3-00-20000-06--04", false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "02-30-026/042/2002-30-06/042/202020200", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "04-0402-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-02-29-202131-202020", false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "01-32-200", false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "00-01-220020-06-04200200-06--040000", false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "020-30-062/042/2002-2-06/04/2020202202020", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "02-3004-02-29-202131-20/202002-30-06/042/20202006/04/20202006/04/20202020", false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "02-2020-30-06/042/20004-04-02-29-020-30-06/042/20004-04-02-29-202131-202020020202131-2020200209-2020", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "02-29-22020-0413-01-210200", false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "02-30-206/042/2002-30-026/0420202-30-002020-2020-2020-06-042020-06--040402-30-06/042/20202020-041-00-200006/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/20202020004-31-2002-30-026/042/20020202-30-206/042/20020-30-06/04020", false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "ee", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "13-01-202020-040-01-20001020", false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "02-30-206/042/2002-30-026/0420202-30-06/0420202000-WXDu040020020", false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "02-30-206/042/2002-30-026/04202020-06--0420", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "02-30-231-21020406/04/20202020", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "2020-06020-32/042/2002-2-06/04/20202021202020-044", false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "13-01-21020-30-062/042/2002-2-06/04/20202021200020", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "02-3004-02-29-2002131-04-31-2002-42/20020202020-06/04/202020", false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "06/004/20002-30-06/04/2/2020202020", false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "02-30-026/042/2-0020", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "06/004/20002-30-06/042/202/0202020", false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "040-3102-30-206/042/20020-20200", false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "20020", false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "202020-06-042020-06--04260202-06-042020-06--0400-06--04", false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "04-02-292-20213104-02260202-06-042020-0620", false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "26020-02020-0413-01-21020402-30-2020", false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "13-01-00-01-220020--06-042020-06--0400000", false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "2600-01-220020-06-042020-06--0402020-06-042020-06--041-00-20000000020-06-042020-06--04", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "240020-04", false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "02-30-2026/042/20020", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "04-313-02-29-202101-20201-2020", false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "202020-06-042020-0202-3004-02-29-202131-26020-06-0420206-06--046--0420020-06-042020-060000-06--04", false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "06/004/20002-30-06/042/202/20202020", false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "04-04000-01-220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-02-29-202131-202020", false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "020-30-062/042021202020", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "02-2-206/004/20002-30-06/042/202020202002-02-29-20201", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "02-3004-02-29-202102-30-06/20202006/04/20202020", false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "0202-30-2020-30-06/042/20202006/04/202020", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "0402020-2020-2020-06-042020-06--040402-30-06/042/20202020-041-00-2000-31-2020", false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "102-3004-02-29-202131-2020-06/04/2020202002-30-206/042/200203-01-21020", false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "04-04-02-229-202131-202020", false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "02-30-206/042/2002-30-026/0420202-30-0022020-2020-2020-06-042020-06--040402-30-06/042/20202020-041-00-200006/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "02-3004-02-29-202131-22020-06/04/2020202002-30-206/042/2/0020", false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "0WXDXu6/042/20020", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "0400-01-220020-06-0420020-0-6--040000-202101-20201-2020", false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "02-3001-32-200-206/042/20020202-30-06/042020200-WXDu0420", false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "13-01-2020202020-06-042020-06-02-30-06/042/20202020-041-00-20000-040-01-20001020", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "04-02-2-20020", false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "02-2313-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/02-30-06/202004-313-01-20201-202020020200-06/042/2", false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "202020-06-042020-06--0420020-06-042020-06-204-3-00-200000-06--04", false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "0WXDXu6/04/2/20020", false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "02-30-206/042/2002-30-026/0420202-30-002020-2020-2020-06-042020-06--040402-340-06/042/20202020-041-00-200006/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "2020-040-3102-30-206/042/-20020-202004", false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "00-020-30-062/042/2002-2-06/04/2020202120202001-220020-06-04200200-06--040000", false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "021-32-26020-06-0422020-06--042000", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "02-30-06/042/202023020", false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "26020-2600-01-220020-06-042020-06--0402020-06-042020-06--041-00-20000000020-06-042020-06--042020-06-042020-06--00404", false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "02-30-026/0420202-30-06/042020200X0-WXDu042/220020", false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "0202-3006/04/202020", false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "2020-0604", false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "002-3004-02-29-202131-/20202002-30-06/042/202020006/04/202020", false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "02-2-202-02-2901-00-20002020-0602-29-2020--02-30-06/04/2020202004-20201", false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "01-9-2020--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "020-30-062/042/2002-2-02021202020", false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "20202-32220020-040200-WXDu04", false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "02-2020-30-06/042/20004-04-02-29-020-30-06/042/26020-02020-04131-21020420004-04-02-29-202131-202020020202131-2020200209-2020", false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "00WXDu6/042/20020", false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "13-01-00-01-220020--202020-06-042020-06--0420020-06-042020-06-204-3-00-200000-06--0406-042020-06--0400000", false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "404-02-29-2-W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu2020", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "26020-2600-01-220020-06-042020-06--02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020--041-000-20000000020-06-042020-06--042020-06-042020-06--00404", false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "04-3102-30-06/042/2001-00-20002020-06--02-30-06/06/004/20002-30-06/042/202/020202004/2020202004202006/04/202020-2020", false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "02-3004-02-29-202131-2020-06/04/2020202002-30-2060/042/20020", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "02-30-06/-2020", false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "04-3102-30-06/042/2001-004-04-02-29-231-2020200-20002020-06--02-30-06/06/004/20002-30-06/042/202/020202004/2020202004202006/04/202020-2020", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "04-0202-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-2-2020", false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "02020-2020-2020-06-042020-06--040406-0422020-06-02-30-06/042/20020-06-042020-606--041-00-2000", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "202020-06-042020-06--000-20000-06--04", false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "2020-06--133-031-2102004", false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "13-002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/200201-220020", false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "04-02-22-2020", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "20020-06-04202--04", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "26020-02020-0413-01-21020020", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "13-01-202020-0040-01-2000102W02-3004-02-29-202131-20021-32-26020-06-042020-06--042000202002-30-06/042/20202006/04/20202006/04/20202020XDu0", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "2020-021-32-26020-06-0422020-06--0420006-044", false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "02-2020-30-06/042/20004-04-02-29-020-30-06/042/0WXDu6/042/2002020004-04-02-29-202131-202020020202131-2020200209-2020", false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "026020-2600-01-220020-06-042020-06--02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020--041-000-20000000020-06-042020-06--042020-06-042020-06--0040421-32-26020-06-042020-06--042000", false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "20202-30-006/04202WXDu04", false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "102-3004-02-29-202131-22020-06/04/2020202002-30-206/042/200203-01-21020", false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "06/004/2002-30-02-30-06/202004-W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu313-01-20201-202020202020", false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "04-312020-06020-30-062/042/2002-2-004-02-29-202131-20206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "02-2-202-02-2901-00-20002020-0602-29-2020--02-30-06/04/202002-30-06/202004-313-01-20201-2020202004-20201", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "13-01-21020-30-062/0242/2002-2-06/04/20202021200020", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "ffyBM02-3001-32-200-206/042/20020202-30-06/042020200-WXDu0420W", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "26020-06-020-30-062/042021202020042020-06--04", false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "02-30-026/02420202-30-06/0420202000-WXDu042/20020", false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "202020-06-042020-06--0420020-06-042020-06-204-3-00-2404-02-29-2-W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu202000000-06--04", false)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "13-002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/002020", false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "2002020-06-042020-06--04201-00-20000-06--02--202131-2020-06/04/2020202004", false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "04-312020-06020-30-062/042/2002-2-004-02-29-202131-202013-01-202020-040-01-200010206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "01-00-20002020-04-02-29-2-202006--002-30-231-21020406/04/2020202004/2020", false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "20020-06-042020--06-04--02-292-2020-06--04202131-2020-04", false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "0102-3004-02-29-202131-2020-06/04/2020202002-30-206/042/200203-01-210202-30-026/042/20020", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "0226020-2600-01-220020-06-042020-06--0402020-06-042020-06--041-00-20000000020-06-042020-06--042020-06-042020-06--00404-3004-02-29-202131-2020-06/004/2020202002-30-206/042/20020", false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "404-02-29-2-W02-3004-02-29-202131-2-30-06/042/202002020XDu2020", false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "02-3004-02-29-202131-/20202002-30-06/042/20202006/04/2004-313-01-20201-202006/04/20202020", false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "02020-040-004-04-02-29-231-2020201-2000", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "2020-2020-06-042020-06--4", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "2-30-06/2020", false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "2020-210202020-04", false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "26020-0020-0413-01-210204", false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "02-300-206/042/2002-30-026/0420202-30-06/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "04-02-2-20", false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "026020-2600-01-220020-06-042020-06--02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020--041-000-20000000020-06-042020-06--042020-06-0420200202-3006/04/202020-06--0040421-32-26020-06-042020-06--042000", false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "13-01-00-20002020-04-02-29-2-202006--02-30-06/04/202020200401-21020", false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "0202/0-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/042/2002-29-202120202020", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "202020-06-042020-026--04260202-06-042020-06--0400-06--04", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "260202-06--042020-06--04", false)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "00WXDu6//042/20020", false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "020020-06-02-3004-02-29-20213104-04-02-29-202131-20202020202020420220020-06-042020-606--040-06--040-01-220020-06-042020-06--040000", false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/042/2002-02-30-026/042/2-002020202020", false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "13-01-2102", false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "20202-06--04", false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "26020-06-046--04", false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "02-230-206/00-010-2000042/20020", false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "04-312020-06020-30-062/042/2002-2-004-02-29-202131-202013-01-2020202-30-06/20200-040-01-200010206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "206020-06-042020601-00-20002020-06--02-30-06/04/2020202004--04", false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "WX2020-06--133-01-2104u", false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "06/004/2002-30-02-30-06/201-00-200002004-W02-3004-02-29-202131-20202002-30-06/042/20202006/04/20202006/04/20202020XDu313-01-20201-202020202020", false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "04-02-02-302-06/042/2002029-2021302020-0409-02020-06020-32/042/2002-2-06/04/20202021202020-0441-20001-2020", false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "ui", false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "00WXDu6/042/2026020-06-0420206-06--042", false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "020202-322200-29-2-202006--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "06020-30-062/042/200W02-3004-02-29-202202020/04/2020", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "0202-3006/04/2020220", false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "02-30-06/4042/20020", false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "020-30-062/042/22002-2-06/04/2020202202020", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "02-30-026/0420202-202020-06-042020-026--04260202-06-042020-06--0400-06--0400X0-WXDu042/220020", false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "021-32-26020-06-042020-06--0420020020-06-02-3004-02-29-20213104-04-02-29-202131-2020202020202042020-06--040", false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "02-300-06/4042/20020", false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "02-30-206/042/2002-30-026/042002000-WXDu040020020", false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "02020-0413-01-21020-30-026/042/20200202-30-026/2042/20020-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/042/2002-02-30-0206/042/2-002020202020", false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "20202-06-04", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "0WXDXu6/0426020-02020-0413-01-2102042/20020", false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "04-04-04000-01-220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-02-29-202131-20202002-2-20020", false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "0102-3004-02-29-202131-2020-06/04/2020202002-30-206/042/200203-04-04-04000-01-220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-00-210202-30-026/042/20020", false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "02-30-06/04/2020202000WXDu6//042/20020", false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "004-31-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "00-020-30-062/042/2002-2-0602020-06-042020-06--041-00-20000000", false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "00WXDu6/042/200420", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "13-002-3004-02-29-202131-2020-06/04/2020202002-30-2046/042/02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/002020", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "002-3004-02-29-202131-/20202002-30-06/04-02-22-2020042/202020006/04/202020", false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "04-04-04000-01-220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-006/04202020000-WXDu042/20020020-02-29-202131-20202002-2-20020", false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "01-00-20002020-0602-29-2020--02-30-06/024/202020204-313-02-29-202101-20201-2020", false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "02-30-06/002-300-06/4042/200204202020", false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "021-32-26020-06-0422020-06--0-42000", false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "04-022-2-20", false)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "2020-06020-30-062/042/2002-2-062020-044", false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "02-30-026/0420202-020202-322200-29-2-202006--02-30-06/04/202020200430-06/0420202000-WXDu042/20020", false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "00WXDu6//042/2600-01-220020-06-042020-06--0402020-06-042020-06--041-00-20000000020-06-042020-06--04", false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "00WXDu6/042/2026020-06-60420206-06--042", false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "0200WXDu6/042/2026020-06-60420206-06--042-300-206/042/2002-30-026/0420202-30-06/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "02-2313-01-21002-3004-02-0202-3006/04/202022029-202131-2020-06/04/2020202002-30-206/0/-02-30-06/202004-313-01-20201-202020020200-06/042/2", false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "00-01-2002-302020", false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "02-29-202-02-W02-3004-02-29-202131-20021-32-26020-06-042020-06--042000202002-30-06/042/20202006/04/20202006/04/20202020XDu29-20201", false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "QkNn", false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "04-02-02-302-06/042/2002029-2021302020-0409-02020-06020-32/042/2002-2-06/04/20202021202-3004-02-29-202131-26020-06-0420206-06--04202020-0441-20001-2020", false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "04-04000-01-2220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-02-29-202131-202020", false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "02-300-206/042/2002-30-026/0420202-30-06/04202020000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "004-31-20", false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "20020-06-0042020--06-04-02-292-2020-06--04202131-2020-04", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "020-30-062/042/20002020", false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "20020-06-042020-006-04-31-2020-04", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "02-30-06/042/220", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "000-01-220020-06-0420020-06--040000", false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "0200WXDu6/042/20026020-06-60420206-06--042-300-206/042/2002-30-026/0420202-30-06/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "000-01-2200206--040000", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "13-002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/002020202020-06-042020-06--04260202-06-042020-06--0400-06--04", false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "00WX0Du6/042/2026020-06-0420206-06--042", false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "04-02-292-20213104-02260202-06-042020-013-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/20020200", false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "02-30-06/042/2020023020", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "02-20220020202131-2020200209-2020", false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "2-30-202020-06-042020-06--0420020-06-042020-06-204-3-00-200000-06--0406/2020", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "260202-06-042020-06--26020-02020-0413-01-21020404", false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "260-20-06-042020-06--04", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "02-30-06/004-02-22-202042/2020023020", false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "02-2-206/004/20002-30-06/042/202020202002-30-06/002-300-06/4042/20020420202002-02-29-20201", false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "404-26020-06-020-30-062/042021202020042020-06--0402-29-2-W02-3004-02-29-202131-2-30-06/042/202002020XDu2020", false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "13-01-202020-040-01-20001020202-3006/04/2020220/0", false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "020-30-06/0420/2002-2-2021202020", false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "004-3106020-30-062/042/2002-2-2021202020/04/2020-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "04-02-29--2021302020-0409-01-20001-2020", false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "04-0402-30-206/042/2002-30-026/042020202-2-206/004/20002-30-06/042/202020202002-02-29-20201-30-006/0420202000-WXDu042/20020020-02-29-2021301-202020", false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "13-01-202020-040-01-20004-02-29-202020-06-042131-202001020202-3006/04/2020220/0", false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "ffyBM02-3001-32-200-206/042/2002020200-WXDu0420W", false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "06/04/02020", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "404-26020-06-020-30-062/042021202020042020-06-4-0402-29-2-W02-3004-02-29-202131-2-30-06/042/202002020XDu2020", false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "04-0202-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/200420020-2-2020", false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "04-02-292-20213104-02260202-06-042020-06--04-2922020-06--1303-01-2102004-2021301-2020-2020", false)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "04-04-02-229-2004-31-2002-30-026/042/20020202131-202020", false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "ffyBM02-3001-32-200-206/042/20002020200-WXDu0420W", false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "20020-06-042020-002-30-06/042/2206--04", false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "020-30-062/042/2002-20-06/04/2020202202020", false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "0102-3004-02-29-202102020-040-01-200031-2020-06/04/2020202002-30-206/042/200203-04-04-04000-01-220020-06-04200200-06--0400002-30-206/042/2002-30-026/0420202-30-00-210202-30-026/042/20020", false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "zGm", false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "z", false)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "13-01-202020-040-01-2000120", false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "2020-040-3102-30-0-202004", false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "04-020202-32220020-040200-WXDu042-2-20020", false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "W02-3004-02-29-202131-20202002-3002-2313-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/02-30-06/202004-313-01-20201-202020020200-06/042/2-06/042/20202006/04/20202006/04/20202020XDu", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "04-0402-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/200020020-02-29-202131-202020", false)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "2013-01-00-01-220020--202020-06-0420202-06--0420020-06-042020-06-204-3-00-200000-06--0406-042020-06--040000020-040-3102-30-0-202004", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "206020-06-042020601-00-20002020-06--02-30-06/042020-210202020-044", false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "04-312020-06020-30-062/042/2002-2-004-02-29-2021321-20206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "20201-00-20002020-0602-29-2020--02-30-06/024/202020204-313-02-29-202101-20201-20200-2020-06-042020-06--00404", false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "04-312020-06020-30-062/042/2002-2-004-02026020-2600-01-220020-06-042020-06--02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020--041-000-20000000020-06-042020-06--042020-06-0420200202-30026020-06-042020-06--042000-29-202131-202013-01-202020-040-01-200010206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "01-00-20002020-06--02-30-06/04/20202022004", false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "20002020-06-042020-06--04201-00-20000-06---02--202131-2020-06/04/2020202004", false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "13-01-202020-0040-01-2000102W02-3004-02-29-202131-20021-32-26020-06-042020-06--042000202002-30-06/042/20202006/04/20202006/04/20204-02-02-302-06/042/2002029-2021302020-0409-02020-06020-32/042/2002-2-06/04/20202021202-3004-02-29-202131-26020-06-0420206-06--04202020-0441-20001-202002020XDu0", false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "021-32-26020-06-042020-06--0420020020-06-02-3004-02-29-202131-04-04-02-29-202131-20020202020202042020-06--040", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "02020-004013-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/042/2002-02-30-026/042/2-0020202032020", false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "020-30-06/042/2002-2-202120202-0", false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "260-20-06-042020--06--04", false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "02-3002-30-20202020002-2-202-02-29-202012-30-06/042/20202006/04/20202006/04/20202020", false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "04-0402-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/200020020-02-29-2021310-202020", false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "JDungnRcpt", false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "W02-3004-02-29-202131-20202002-30-06/042/20202006/04/2020200-6/04/20202020XDu", false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "04-02-29-20213202020-0409-01-20001-2020", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "20020-06-0420", false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "20020-06-042020--06-04-02-292-2020-06--020020-06-04202--04-04", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "113-002-3004-0220202-30-06/0422020200-WXDu041-2020-06/04/2020202002-30-206/042/200201-2200203-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/2002020", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "200020-04", false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "020020-06-02-30013-01-21024-02-29-20213104-04-02-29-202131-20202020202020420220020-06-042020-606--040-0604-0402-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/200020020-02-29-2021310-202020--040-01-220020-06-042020-06--040000", false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "021-32-26020-06-04204-02-29-20213202020-0409-01-20001-20202020-06--042000", false)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "02-29-2026--042-29-20201", false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "020-30-062/042/2020", false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "BLTJEXD", false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "13-01-202020-040-01-20001020202-3-006/04/2020220/0", false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "02-2020-30-06/0420/20004-04-02-29-202131-20202002209-2020", false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "00020-30-062/042/2002-2-020212020202-3004-02-29-202131-/20202002-30-06/04-02-22-2020042/202020006/04/202020", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "01022-2020-30-06/042/20004-04-02-29-020-30-06/042/20004-04-02-29-202131-202020020202131-2020200209-2020-00-20002020-0602-29-2020--02-30-06/04/2020202004", false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "04-3102-30-06/042/2001-004-04-02-29-231-2020200-20002020-06--02-30-06/06/004/200202-30-06/042/202/020202004/2020202004202006/04/202020-2020", false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "04-0202-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/2020-30-062/042/2002-20-06/04/202020220202000420020-2-2020", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "004-02-292-20213104-02260202-06-042020-06206/04/02020", false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "020-30-062/042/2000202", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "26020-02020-0413-01-21020020002-3004-02-29-202131-/20202002-30-06/04-02-22-2020042/202020006/04/202020", false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "Intxyk", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "13-01-202020-040-01-200042-02-29-2020020-06-042131-202001020202-3006/04/2020220/0", false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "13-01202002-30-206/0/2002020", false)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "02-320-026/0420202-020202-322200-29-2-202006--02-30-06/04/202020200430-06/0420202000-WXDu042/", false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "00-01-2002-3020020", false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "04-0-4-02-29-202131-202020", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "04-312020-06020-30-062/042/2002-2-004-02-29-202131-202013-01-204-04-02-229-202131-202020020202-30-06/20200-040-01-200010206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "06/004/20002-30-06/042/20202-30-026/0420202-020202-322200-29-2-202006--02-30-06/04/202020200430-06/0420202000-WXDu042/20020/20202020", false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "004-31-200z2-30-026/042/2002020", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "04-310-2-30-06/042/2001-004-04-02-29-231-2020200-20002020-06--02-30-06/063/004/20002-30-062020-06-044/042/202/020202004/2020202004202006/04/202020-2020", false)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "02-030-06/4042/20020", false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "02-2-206/004/20002-30-06/042/202020202002-30-06/002-300-06/4020201", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "10-01-2000120", false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "02-29-220202-29-22020-0413-01-2102000-0413-01-210200", false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "04-312020-06020-30-062/042/2002-2-004-02-29-202131-202013-01-2020202-30-06/20200-040--01-200010206/04/20202021202020-044-2002-30-026/042/2002020", false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "W02-3004-02-29-202131-20206/042/20202006/04/20202006/04/20202020XDu", false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "01-00-20002-020-04-02-29-2-202006--002-30-231-21020406/04/2020202004/2020", false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "04-0202-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/2020-30-062/042/2002-20-06/04/20202020020-06-02-3004-02-29-20213104-04-02-29-202131-2020202020202042020-06--040-01-220020-06-042020-06--0400000220202000420020-2-2020", false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "02-30-202-6/042/20020", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "04-02-29-2-20201-00-20002020-0602-29-2020--02-30-06/024/20202020040", false)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "02-30-026/0420202-30-06/04202-0200X0-WXDu042/220020", false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "26020-020020-0413-01-21020402-30-2020", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "404-02-29-2-W02-3004-02-29-202131-2-30-06/-042/202002020XDu2020", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "02-30-06/004/2020202000WXDu6//042/20020", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "10-020202-32220020-040200-WXDu04", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "02-330-026/042/2002-30-06/042/202020200", false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "0WXDXu6/064/2/20020", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "02-3004-002-29-202131-2020-06/04/2020202002-30-2060/042/20020", false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "04-04000-01-220020-06-04200200-06--0400002-30-0206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-02-29-202131-202020", false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "004-31-200z2-30-026/042/20020020", false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "02020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/0042/20020-30-06/042/2002-29-202120202020", false)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "00WXDXu6/042/20020", false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "20020-06-04", false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "02-30-06/202004-313-01-2020-06020-32/042/2002-2-06/04/20202021202020-0440", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "2/-30-06/2020", false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "01-00-20002020-0602-29-20202-30-06/042/20200230200--02-30-06/04/20202020020-30-06/0420/2002-2-202120202004", false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "01-00-20002-02004-04-02-229-2004-31-2002-30-026/042/20020202131-202020-04-02-29-2-202006--002-30-231-21020406/04/2020202004/2020", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "1302-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-01-204-0202-30-206/042/2002-30-026/0420202-30-006/0420202000-WXDu042/20020020-2-20201020", false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "04-02260202-06-042020-06--04-292-20201301-2020", false)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "02-3004-02-29-202131-/20202002-30-06/042/2020200201-202006/04/20202020", false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "13-0104-02-29-20213202020-0409-01-20001-2020-12020", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "02-2020-30-06/042/20004-044-02-29-202131-2020200209-2020", false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "01-00-20002020-04-02-29-e2-202006--02-30-06/04/2020", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "2020-06--133-02-3004-02-29-202131-2020-06/004/2020202002-30-206/042/20020031-2102004", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "02-2020-30-06/0420/20004-04-02-29-21-20202002209-20020", false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "02-30-206/042/2002-30-026/02-30-06/042/202020-30-06/0420202000-WXDu042/20020020", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "202020-06-042020-06--0420020-06-020202-06-0442020-06-204-3-00-200000-06--04", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "002-020-30-062/042/2002-2-0602020-06-042020-06--041-00-20000000", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "02-2313-01-21002-3004-02-29-202131-2020-06/04/2020202002-30-206/0/0213-002-3004-02-29-2021311-2020-06/04/2020202002-30-206/042/02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/002020-30-06/202004-313-01-20201-202020020200-06/042/2", false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "2002020-06-042020-06--04201-00-20000-06-BLTJEXD-02-3004-02-29-202131-2020-06/04/2020202004", false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "002-3004-02-29-202131-/20202002-3002020-0413-01-21020-30-026/042/202002-3004-02-29-202131-2020-06/04/2020202002-30-206/042/20020-30-06/04020-06/042/202020006/04/202020", false)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "02-30-06/004-02-22-202042/2020-2020-06-042020-06--04042020023020", false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "20202-u30-06/04202WXDu04", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "2/-3-06/2020", false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "04-0402-30-206/042/2002-30-026/042020202-2-206/004/20002-30-06/042/202020202002-02-29-20201-30-006/04202902000-WXDu042/20020020-02-29-2021301-202020", false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "02-30-06/042/2020202-29-202-02-29-20201", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "00WXDu626020-0020-0413-01-210204/042/20020", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "02-2-206/004/20002-30-06/042/26020-02020-0413-01-210204202020202002-30-06/002-300-06/4020201", false)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "0202-3006/004/202020", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "040-320-20200", false)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "02-30", false)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "04-0402-30-206/042/2002-30-026/0202002-02-29-20201-30-006/04202902000-WXDu042/20020020-02-29-2021301-202020", false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "0226020-2600-01-220020-06-042020-06--0402020-06-042020-06--041-00-20000000020-06-042020-06--042020-06-042020-0600-01-220020-06-042020-06--040000--00404-3004-02-29-202131-2020-06/004/2020202002-30-206/042/20020", false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "13-01-2020226020-06-04202001-00-20002020-0602-29-2020--02-30-06/04/20202020046-06--0402020-06-042020-06-02-30-06/042/20202020-041-00-20000-040-01-20001020", false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "13-0022-3004-02-29-202131-2020-06/04/2020202002-30-2046/042/02-3004-02-29-202131-2020-06/04/2020202002-30-206/042/2/002020", false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "2020-0400020-30-062/042/2002-2-020212020202-3004-02-29-202131-/20202002-30-06/04-02-22-2020042/202020006/04/2020200-3102-30-206/042/-20020-202004", false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "00-01-2002-302020-06020-30-062/042/2002-2-062020-0442020", false)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "02-2020-30-06/042/20004-04-02-29-2021331-20202200209-2020", false)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "02020-2022/-30-06/20200-2020-06-042020-06--040406-0422020-06-02-30-06/042/20202020-041-00-2000", false)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "00WXDu6/042/2002020-30-062/042/2002-2-06/04/20202020", false)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "2-29-2001", false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "04-31-2000", false)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "06-04-2020 ", false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "06- 04-2020", false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "06-04-2020\n", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "13-04-2020", false)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "02-29-1900", true)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "00-01-2020", false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "01-00-2020", false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "001-00-20002-29-2021", false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "01-00-20001-00-20002-29-20210", false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "00-011-204-31-2020", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "00-011-2004-31-2020", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "01-32-200002-29-201", false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "13-01--0", false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "04-31-22020", false)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "02-3013-01-2020-2020", false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "04-032020", false)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "02020-04-0320202020", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "020-01-2000", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "0", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "02-30-00-01-20002020", false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "01-3-2-2000", false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "01-2020", false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "06/01-00-200004/2020", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "00", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "002-29-2021", false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "20206/04/20200-06-04", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "0010-900-20002-29-2021", false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "01--3-2-2000", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "01-00-2000-1-00-20002-29-20210", false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "01-00-200010-00-20002-29-20210", false)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "RXyRlBL", false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "01-32-2000-01-200000", false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "010", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "01-3-2-21000", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "01-001-20000-1-00-20002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "01-3-2-20020-01-200000", false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "13-020", false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "01-00-2000-1-00-20002-29-202100", false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "001-00-20002-29-202100-011-204-31-2020", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "01-323-2000", false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "04-020206/04/20200-06-0432020", false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "13-02", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "00-0011-2004-31-2020", false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "01-0010-900-20002-29-202100-200010-00-20002-29-20210", false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "113-020", false)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "04-03020", false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "01-00-2000-1-00-200000", false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "00-1-00-20002-291", false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "02-29-20200-01-20000", false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "06/04/20202-29-20200-01-200000", false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "13-01---0", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "suMUVJWuK", false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "suMUVJWu01-00-2000-1-00-20002-29-20210K", false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "01-00-2000-1-00-20002-29-202010", false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "002-13-01-2020-2021", false)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "06/01-0004-31-22010020-200004/2020", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "13-001-32-200001--0", false)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "suMUV04-032020JWuK", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "113-0001-00-20002-29-202100-011-204-31-202020", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "113-0001-00-20002-29-202100-011-06/01-0004-31-22010020-200004/2020204-31-202020", false)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "201-0010-900-20002-29-202100-2000101-00-20002020-06-04-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "04-03200-01-2000020", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "01-3-2-20001-3-2-2000-01-200000", false)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "01-00-2000-1-00-200002-29-202100", false)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "02-29-20921", false)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "1133-020", false)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "113-0001-00-20002-29-202100-011-2004-31-202020", false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "301-3-2-20001-3-2-2000-01-20002-29-20210000", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "01-3-2-20020-01-2000000", false)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "06", false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "01--3-2-12000", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "113301-00-2000-020", false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "00-1-00-2004-03020002-291", false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "04-31-2202", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "1002-29-2021", false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "061002-29-2021", false)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "01-200-2000-1-00-20002-29-202100", false)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "01-001-20-000-1-00-20002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "02-01-32-200029-20921", false)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29-20210", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "1002-29-20221", false)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "aUq", false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "004-31-2202", false)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "02-30-00-01-200022020", false)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "00-0011-201-32-2000-01-200000004-31-2020", false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "113-0001-00-20002-29-202100-011-113-0001-00-20002-29-202100-011-2004-31-2020202004-31-202020", false)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "00-011-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "04-31-01-001-20000-1-00-20002-29-2001-00-20002100", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "113-0020", false)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "00-000-011-204-31-202001-3-2-200011-204-", false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "13-01002-29-2021-0", false)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "0610202-29-2021", false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "001-001-20-000-1-00-20002-29-2001-00-200", false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "0-1-3-2-20020-01-200000", false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "6", false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "00-011061002-29-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "13-001--0", false)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "1113-0001-00-20002-29-202100-011-113-0001-00-20002-29-202100-011-2004-31-2020202004-31-202020-020", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "04-0220206/04/20200-020", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "00-1-00-20014-03020002-291", false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "02-29-20206/04/20202-29-20200-01-2000000", false)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "13-001-32-2000001--0", false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "01-000-2000-1-00-200000", false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "04-31-01-001-20000-1-00-20002-29-21001-00-20002100", false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "11313-020", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "02-01-32-2000221", false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "01-001-20", false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "02-30-00--200022020", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "113301-00-2000-02", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "06/01-001-2004/20202-29-20200-01-200000", false)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "01-00-2000-1-0061002-29-20210-20002-29-202010", false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "02-01-32-2001-00-20001-00-20002-29-202100029-20921", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "113301-00-2000-0suMUV04-032020JWuK", false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "0010-9000-20002-29-2021", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "02-201-32-200002-29-2019-2020", false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "020-013-01--01-2000", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "11", false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "001-00-20002-29-202100-0-11-204-31-2020", false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "06/01-0004-31-22010020-200004/02020", false)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "001-00-20002-29-202100-0-11-201-00-200004-31-2020", false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "01-00-20001-00-2000-1-00-20002-29-202010", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "00-01-20001-00-20001-00-2000-1-00-20002-29-2020100", false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "02-201-32-2002019-2020", false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "066", false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "01-3-2-20001-3-20-2000-01-200000", false)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "01-00-200010-00-20002--29-20210", false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "0010-9000-20002-29-22021", false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "00-0101-3-2-20020-01-2000000-2000", false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "0610202-221", false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "00-2004-31-2020", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "0610202-29-20221", false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "00113-001--0-00-20002-29-2021", false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "001-001-20000-1-00-20002-29-2001-00-20002100-000-011-204-31-202001-3-2-200011-204-", false)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "04-020206/04/20200-06-043200", false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "1133-0020", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "13", false)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "1113-0020", false)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "01-002010", false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "0610202-2121", false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "01-3-2-20001-3-2-2000", false)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "00-000-011-204-31-202001-3-20011-204-", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "2000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "13-01-2001-00-20002-29-202100-0-11-204-31-2020020", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "02-3113-0020013-01-2020-2020", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "01-0020110", false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "06/01-00-2000004/2020", false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "0004-31-22021-00-2000-1-00-20002-29-202010", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "AAwP", false)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "02-30-20200-0101-3-2-20020-01-2000000-20000", false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "113301-00-02000-0suMUV04-032020JWuK", false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "00-0006/01-00-2000004/202031-2020", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "04-02-229-20921020", false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "20200-06--04", false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "02-3013-01-2020-020", false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "13-01-2001-00-20002-29-2021suMUV04-032020JWuK31-2020020", false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "suMU3V04-032020JWuK", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "zTzOoYWSE", false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "0013-01---2004-31-2020", false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "01-001-20-0000-1-00-20002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "01-00-2001-001-20000-1-00-20002-29-2001-00-200021000-1-0061002-29-20210-20002-29-202010", false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "13-01-13-011---0", false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "1002-29-201", false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210001-00-200", false)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "020-013-01-3-01-2000", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "01-00220110", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "01-001-20000-1-00-20002-29-2001-00-20001-3-2-20001-3-2-20000210", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "02-3113-02000-01-20002020", false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "04-20", false)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "0606/01-00-2000004/2020/04/2020", false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "02-29-20221", false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "02-201-312-2002019-2020", false)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "20200-06-0-04", false)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "010-001-20", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "113301-00-2000-006/01-00-200004/1133-02020202", false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "022113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-20210Uq2000", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "002-2-9-2021", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "02-29-20206/29-20200-01-2000000", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "13-01-20202-01-32-20002210", false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "01-00-20001--00-20002-29-20210", false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "-02-3013-01-2020-020", false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "00-011061002-113-02029-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-20210210", false)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "113-0001-00-20002-29-202100-011-06/01-0004-31-2200", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "04-20020-01-2000", false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "04-02-229-02-01-32-200022120921020", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "06/01-00-201-00201104", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "02-30-00-01-200002020", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "113-00210", false)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "004-3-1-2202", false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "OzTzOoYWSE", false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "2000-011-204-31-20201-0010-900-20002-29-2022100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "04-000-011-2004-31-202032020", false)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "201-0010-900-20002-29-202100-2000101-00-200022020-606-04-1-00-20002-29-20210210", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "2020-000-011-204-31-20206--04", false)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "113300-0101-3-2-20020-01-2000000-200001-00-suMUV04-032020JWuK2000-02", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "04/2020", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "aUqsuMUVJWu01-00-2000-1-00-20002-29-20210K", false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "02-29-20206/04/20202-29-20200-01-200000000-011061002-29-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "02-302113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-20210-00-01-20002020", false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "01-002-0110", false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "00102-9000-20002-29-2021", false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "1", false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "13-001-32-2000001-01-0010-900-20002-29-202100-200010-00-20002-29-20210-0", false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "01-3323-2000", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "00-0011-201-32-2000-01-20006000004-31-2020", false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "0001-000-2000-1-00-2000002-1", false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "04-31-01-00101-00-2000-1-00-20002-29-002-29-2001-00-20002100", false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "301-3-2-200091-3-2-2000-01-20002-29-20210000", false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "00-011-2004-431-2020", false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "006/01-00-200004/20202020", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-2-0013-01-13-011---0210", false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "00100-9000-20002-29-2021", false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "01-200020", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "01-00-2000-1-00--200000", false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "01-0201-20-000-1113-0001-00-20002-29-202100-011-204-31-202020-00-20002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "106/01-00-2000004/2020", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "2000-011-204-31-20201-0010-900-20002-29-2022100-20001012-00-200022020-06-0401-3-2-21000-1-00-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "101-002010", false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "OzTzOoY020-013-01--01-2000WSE", false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010202100-20210001-00-200", false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "020-013-01--01-200", false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "01-3-2-20020-201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-2021001-2000000", false)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "00100-9000-20002-29-20", false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "suMUV13-001-32-200001--0JWuuK", false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "00-011-201-3-2-200004-31-202000-0011-201-32-2000-01-20006000004-31-2020", false)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "313", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "01-00-220001-00-20002-29-20210", false)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "02-302113-0001-00-20002-29-202100-011-204-31-2020230200022020-06-04-1-00-20002-29-202100-20210-00-01-20002020", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "suMU3V04-03K", false)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "04-03200-01-2001-00-2000-1-00-20002-29-20210000020", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "02-229-221", false)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-002-13-01-2020-202106-04--1-00-20002-02-29-2021-00-200", false)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "00-011-00-01-20001-00-20001-00-2000-1-00-20002-29-20201002004-31-2020", false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "01-2000210", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "33", false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010-900-20002-29-20010-9000-20002-29-20210-200022020-06-04-1-00-20002-29-202100-20210001-00-200", false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "020-000", false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "02-004-3-1-220201-32-2000221", false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "0010-9000-20002-29-22021010", false)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "201-0010-900-20002-29-202100-2000101-00-2020-06-04-20210", false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "1113-020", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "00-1-00-20013-01-2001-00-20002-29-202100-0-11-204-31-20200204-03020002-291", false)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-2002100-20210", false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "2020-06-0404-03200-01-2001-00-2000-1-000-20002-29-20210000020", false)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "02-30-22020", false)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "01-302-01-32-20002212-200002-29-201", false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "00-000-011-204-31-202001-3-2-200011-2001-00-200010-00-20002-29-202104-", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "02-29-20206/04/20202-29-20200-01-21133-020000000", false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "01-32-2", false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "04-31-01-00101-00-2000-1-00-420002-29-002-29-2001-00-20002100", false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "1133-102001-00-20002-29-202100-0011-204-31-20200", false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "06/01-001-2004/20202-29-20200-00", false)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "100", false)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "02-29-20206/290-20200-01-2000000", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "02-30-00-1133-02001-200002020", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "01-0201-20-000-1113-0001-00-20002-29-202100-011-204-31-202020-00-20001-00-2000-1-00-20000002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-00-20210", false)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "-13-001--0", false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "20200-06-0-0404-020206/04/20200-06-0432020", false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "00-000-011-204-331-202001-3-2-200011-204-", false)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "13-02000-011061002-113-02029-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "pHzhiNtf", false)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "2020-06-204", false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "024-31-22020", false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "04-20020-01-200-01-2000000", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "02-004-3001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-202104-31-20200221", false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "04-03200-001-20000020", false)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "01-3-2-20020-201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100--2021001-2000000", false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "113301-0001-32-2000-2000-0suMUV04-032020JWuK", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "004-31-01-001-20000-1-00-20002-29-21001-00-200021001-000-2000-1-00-200000", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "001-00-20002-29-202100610202-29-20210-0-11-204-31-2020", false)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "-13-001--001-001-20", false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "113301-00-2000", false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "00-0006/01-00-2000004/202031-2020suMU3V04-03K", false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "02-29-20206/04/20202-29-20200-01-200000000-011061002-29-2021-202-3013-01-2020-02001-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "00-0011-2004-231-2020", false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "00-000-011-204-31-202001-3-2-002-13-01-2020-2021200011-2001-00-200010-00-20002-29-202104-", false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "06/01-00-2000004/2000-000-011-204-331-202001-3-2-200011-204-20", false)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "04-31-2200", false)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "02229-221", false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "0113-001-32-2000001-01-0010-900-20002-29-2-02100-200010-00-20002-29-20210-0-00-2000", false)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "01-3-2-200013-01--0", false)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "20200-022113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-20210Uq200004", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "001-001-20-000-1-00-20002-29-22000-011-2204-31-20201-0010202100-20210001-00-200", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "001-001-20-000-1-00-200021-29-22000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210001-00-200", false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "OzTzOoY002-13-01-2020-2021WSE", false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "02-004-3-1-2200201-32-2000221", false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "113-000210", false)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "00-011-2004-001-001-20-000-1-00-20002-29-22000-011-2204-31-20201-0010202100-20210001-00-20031-2020", false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "04-31-01-00101-00-2000-1-00-420002-290-002-29-2001-00-200", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "4-2002", false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "01-00-200000-20002-29-20210", false)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "01-32-suMU3V04-03K00002-29-201", false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "01002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29-20210-002010", false)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "02-29-20206/29-20200-01-20000000", false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "04-20020-011-200-01-2000000", false)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "pcZIsiN", false)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "1113-002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29-202100020", false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "0113-0002210", false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "00-000-011-204-31-202001-3-210011-204-", false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "1113-002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "13-01-06/01-0004-31-22010020-200004/20202020", false)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "01-000-2000-1-00-20001004-2002", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "01-2-020", false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "02-29-2020001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010202100-20210001-00-200", false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "OzTTzOoYWSE", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "1113-002-13-01-2020-202101-0010-900-20002-29-2021000-200010-00-200-02-29", false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "01-13-001-32-200001--000-2000", false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "04-020206/0413-01-2020/20200-06-043200", false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "13-01-20202-01-z322OzTzOoY002-13-01-2020-2021WSE-20002210", false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "00-011061002-29-2021-201-3-2-200004-331-2020", false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "02020-04-032020202004-31-01-001-20000-1-00-20002-29-21001-00-20002100", false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "1301-00-2000-1-00-20002-29-202010-01002-29-2021-0", false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "01-001-20-000-1-00-20002-aUq29-2001-00-2000210", false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "013-01---06", false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "02-302113-0001-00-20002-29-202100004-31-01-001-20000-1-00-20002-29-21001-00-200021001-000-2000-1-00-2000000-20210-00-01-20002020", false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "001-001-20-000-1-00-20002-29-22000-011-2204-31-20201-00161-00-200", false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "113301-00-2000-0suMUV04-032020JWu0K", false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "1133101-00-2000-0suMUV0402-30-00-01-200002020-33032020JWuK", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "02-01-32-200024-200221", false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "13-001-32-2000001-01-0010-900-20002-29-202100-200010106/01-00-2000004/202020210-0", false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "2020-06-13-01-20202-01-32-20002210204", false)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "02-29-20200-01-20001-001-20-000-1-00-20002-29-2001-00-20002100", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "011-001-20", false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "020-29-20206/04/20202-29-20200-01-200000000-011061002-29-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "00--000-011-204-31-202001-3-2-002-13-01-2020-2021200011-2001-00-200010-00-20002-29-202104-", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "04-022-229-02-01-32-200022120921020", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "10", false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "1113-002-13-01-2020-202101-0010-900-20002-29-201000-200010-00-200-02-2", false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "02020-04-03202020200", false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "4-22002", false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "00-00121-2004-231-2020", false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "00-000-011-204-31-202001-3-2-200011-2002104-", false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "01-3-2-2002-302113-0001-00-20002-29-202100004-31-01-001-20000-1-00-20002-29-21001-00-200021001-000-2000-1-00-2000000-20210-00-01-20002020001-3-2-2000-01-200000", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "02000-011-204-31-20201-0010-900-20002-29-2022100-20001012-00-200022020-06-040101-001-20-000-1-00-20002-29-2001-00-200021020210", false)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "0102-3013-01-2020-02013-0001-00-20002-29-202100-1011-113-0001-00-20002-29-202100-011--2020202004-31-2020201-000-2000-1-00-200000", false)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "OQrNs", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "01-001-22020-06-0404-03200-01-2001-00-2000-1-000-20002-29-202100000200", false)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "02-3013-01-020-013-01--01-2002020", false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "0606/01-00-2000004/2020/204/2020", false)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "002-13-01-20201113-020-2021", false)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "04-31-01-00101-00-2000-1-00-420002-290-002-29-2001-00-2200", false)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "00-011-201-3-2-200004-31-202000-0011-201-32-2000-01-20OzTzOoY002-13-01-2020-2021WSE006000004-31-2020", false)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "0113-001-32-2000001-01-0010-900-20002-29-2-02100-200010-1113-002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29-20210002000-20002-29-20210-0-00-2000", false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "02-29-202006/2900-20200-01-2000000", false)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "suMUVVJWuK", false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "02-30OzTzOoYWSE-00-01-200022020", false)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "00-2000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "13-001-32-2000001-01-0010-900-20002-29-202100-2001-32-2000-01-2000000010-00-20002-29-20210-0", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "01-001-22020-06-0404-03200-01-2001-00-20200-1-000-20002-29-202100000200", false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "00-000-011-204-31-20-200214-", false)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "13002-2-9-2021-01002-29-2021-0", false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "01-00-2000-1-00-200002-29-201-3-2-2002-302113-0001-00-20002-29-202100004-31-01-001-20000-1-00-20002-29-21001-00-200021001-000-2000-1-00-2000000-20210-00-01-20002020001-3-2-2000-01-20000002100", false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "00-011--2004-31-2020", false)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "02-01-32-200-024-200221", false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "000-2004-31-2020", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "1000", false)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "06/01-0004-31-220010020-200004/02020", false)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "01-13-001-32-2000000", false)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "01-001-20-0000001-001-20-000-1-00-20002-29-22000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210001-00-200-1-00-20002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "06/04/20202-29-220200-01-200000", false)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-00-0011-2004-231-20201-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "02113-0020-004-3001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-202104-31-20200221", false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "pc02-004-3001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-202104-31-20200221", false)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "00-0300-011-204-31-202001-3-20011-204-", false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "00-000-0011-2004-231-2020011-2004-00-011-2004-31-202031-2020", false)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "13-01-13-0101---0", false)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "001-001-20-000-1-00-20002-29-22000-011-2204-31-20201-00161-00-2000", false)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "00-0011-20002-29-20200-01-20001-001-20-000-1-00-20002-29-2001-00-200021004-231-2020", false)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "02-004-3001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-20002-29-202100-202104-0200221", false)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "001-001-20-000-1-00-200021-29-22000-011-204-31-20201-0010-900-20002-29-2021000-2000101-00-200022020-06-04-1-00-20002-29-2021100-20210001-00-200", false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "0610202-29-2021133-102001-00-20002-29-202100-0011-204-31-2020021", false)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "06/01-001-2004/20202-29-20200-01-2000013-001-32-2000001-01-0010-900-2000220210-0", false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "201-0010-900-20002-29-20210002-3013-01-020-013-01--01-2002020-2000101-00-2020-06-04-20210", false)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "02-30-22013-01-202020", false)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "301-2-2000-01-20002-29-20210000", false)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "004-3101-00-20001-900-2000-1-00-20002-29-202010-2202", false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "0113-001-32-2000001-01-0010-900-20002-29-2-02100-200010-1113-002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-929-20210002000-20002-29-20210-0-00-2000", false)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "1133-20", false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "001-001-20-000-1-00-200021-29-22000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-20210001-00-200101-002010", false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "00-1-00-020013-01-2001-00-20002-29-202100-0-11-204-31-20200204-03020002-291", false)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "04-0202060/04/20200-06-043200", false)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "13-001-3200-000-011-204-31-202001-3-210011-204-0001-01-0010-900-20002-29-202100-2001-32-2000-01-2000000010-00-20002-29-20210-0", false)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "02-229-221113-0201", false)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-200004-03200-001-20000020100-20210", false)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "101-3-2-20001-3-2-20003-001-32-200001--0", false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "00-0011-2004-431-2020", false)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "pc02-004-3001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-0401-00-2000-1-00--2000001-20200221", false)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "01-3-2-2002-302113-0001-00-20002-29-202100004-31-01-001-20000-1-00-20002-29-21001-00-200021001-000-2000-1-00-2000000-20210-00-01-200002020001-3-2-2000-01-200000", false)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "04-20020-01004-31-2202-2000", false)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "001-00-20013-01---002-29-202100610202-29-20210-0-11-204-31-2020", false)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "suMU3V04-0322020JWuK", false)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "0102-3013-01-2020-02013-0001-0002-29-20206/04/20202-29-200200-01-200000000-011061002-29-2021-202-3013-01-2020-02001-3-2-200004-31-2020-20002-29-202100-1011-113-0001-00-20002-29-202100-011--2020202004-31-2020201-000-2000-1-00-200000", false)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "2000-011-204-31-20201-0010-900-20002-29-2022100-2000010101-00-200022020-06-04-1-000-20002-29-202100-20210", false)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "01-3-2-20020-01-2100000", false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "061002-29-01-00-220001-00-20002-29-202102021", false)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "OzTzOoYWSE04-31-01-00101-00-2000-1-00-420002-290-002-29-2001-00-200", false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "04-20020-001004-31-2202-2000", false)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "000", false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "02-01-32-200-024-2-00221", false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "04-000-011-2004-431-202032", false)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-04-1-00-200042-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "044-03200-001-2000020", false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "04-31-01-00101-00-2000-1-00-2-29-2001-00-20002100", false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "01010-9000-20002-29-22021", false)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "02-229-22", false)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "02-30-00-01-20022020", false)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "13-01-2001-00-200000-2000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-06-04-1-00-20002-29-202100-202104-31-20202-29-2021suMUV04-032020JWuK31020020", false)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "02-2901-2020-20200-01-20000", false)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "1301-00-2000-12-00-20002-29-202010-01002-29-2021-0", false)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "00-0104-31-22020-2000", false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "02--201-32-2002019-2020", false)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "00-1-00-020013-0101002-13-01-2020-202101-0010-900-20002-29-202100-200010-00-200-02-29-20210-0020102-291", false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "101-001-20", false)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "-02-301304-31-01-00101-00-2000-1-00-420002-290-002-29-2001-00-200-01-2020-020", false)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "00-011-2004-001-001-20-000-1-00-20002-29-22000-011-2204-31-20201-000-20210001-00-20031-2020", false)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "001-2113-0001-00-20002-29-202100-011-204-31-202020200022020-06-01-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "004-3-1-222020-000-011-204-31-20206--04", false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "02-2291-221113-0201", false)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "20", false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "06001-00-20002-29-2022020", false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "002-29-202", false)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "02-3013-01-02-0-013-01--01-2002020", false)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "04-02020060/04/20200-06-043200", false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "01-000-2000-1-00-2000000", false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "01-00-200000-20002-29-202106/01-001-2004/20202-29-20200-01-2000000", false)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "04-31-01-00101-00-2000-1-00-420001-202002-290-002-29-2001-00-200", false)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "01-0201-20-000-1113-0001-00-20002-29-202100-011-204-31-202020-00-20001-00-2000-1-00-2OzTzOoYWSE04-31-01-00101-00-2000-1-00-420002-290-002-29-2001-00-2000000002-29-2001-00-2000210", false)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "02-302113-0001-00-20002-02100-0102-30-00-01-2000220201-204-31-2020230200022020-06-04-1-00-20002-29-202100-20210-00-01-20002020", false)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "00-2000-011-204-31-20201-0010-900-20002-29-202100-2000101-00-200022020-001-32-suMU3V04-03K00002-29-2016-04-1-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "001-00-20002-29-202100610201-0010-900-20002-29-202100-2000101-00-2020-06-04-20210202-29-20210-0-11-204-31-2020", false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "00-000-011-20-204-", false)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "suMU3V04-032J2020JWuK", false)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "001-001-20000-1-00-20002-29-2001-00--20002100-000-011-204-31-202001-3-2-200011-204-", false)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "01-3-2-20-001-3-2-2000-01-200000", false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "13-001-3200-000-011-204-31-202001-3-210011-204-0001-01-0010-900-20002-29-202100-20011-32-2000-01-2000000010-00-20002-29-20210-0", false)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "02-209-20200-01-20000", false)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "02-3013-01-020-013-01--01-200202002-201-312-2002019-2020", false)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "113-0001-00-200020-011-204-31-202020", false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "01-3200000", false)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "01-00-2000-29-20210", false)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "001-2113-0001-00-20002-29-202100-011-204-31-202020200-022020-06-04-1-00-20002-29-202100-202104-31-2020", false)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "001-00-202-29-202100610201-0010-900-20002-29-202100-2000101-00-2020-06-031-2020", false)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "00-000-011-204-331-202001--3-2-200011-204-", false)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "00-0110610301-3-2-20001-3-2-2000-01-20002-29-2021000002-113-02029-2021-201-3-2-200004-31-2020", false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "02-29-2020001-001-20-000-1-00-20002-29-22000-011-204-31-20201-01010202100-20210001-00-200", false)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "00000", false)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "113301-00-2000-0suMUV04-032020JuuK", false)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "101-001-206", false)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "uYvOcbMv", false)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "1133-", false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "101-3-2-20001-3-2-20003-001-32-20-0002-29-20206/04/20202-29-20200-01-200000000-011061002-29-2021-202-3013-01-2020-02001-3-2-200004-31-202001--0", false)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}
