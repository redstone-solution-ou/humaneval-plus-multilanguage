package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, dict map[string]any, expected bool) {
	t.Helper()
	result := CheckDictCase(dict)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, map[string]any{"p": "pineapple", "b": "banana"}, true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, map[string]any{"p": "pineapple", "A": "banana", "B": "banana"}, false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, map[string]any{"p": "pineapple", "5": "banana", "a": "apple"}, false)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, map[string]any{"Name": "John", "Age": "36", "City": "Houston"}, false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, map[string]any{"STATE": "NC", "ZIP": "12345"}, true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, map[string]any{"fruit": "Orange", "taste": "Sweet"}, true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, map[string]any{}, false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "NEW YORK", "INCOME": "$50,000"}, true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New York", "income": "$50,000"}, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new york", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, map[string]any{"1": "apple", "2": "banana", "3": "cherry"}, false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, map[string]any{"orange": "fruit"}, true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, map[string]any{"8": "banana"}, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, map[string]any{"yellow": "color"}, true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, map[string]any{"2019": "year"}, false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, map[string]any{"PI": 3.14159}, true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New York", "FIRST_NAME": "cherry"}, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, map[string]any{"2019": "yeyar"}, false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, map[string]any{"1": "apple", "2": "banana", "3": "cherry", "Income": "chINCEOMEerry"}, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "NK", "INCOME": "$50,000"}, true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new york", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "NEW YORK", "INCOME": "$50,000", "COME": "$50,0000"}, true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, map[string]any{"1": "apple", "2": "banana", "3": "cherry", "Income": "New York"}, false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, map[string]any{"yellow": "color", "yell": "clor"}, true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorok", "Income": "$50,000", "cItIY": 36}, false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "INCOME": "$50,000"}, true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, map[string]any{"2": "banana", "3": "cherry", "Income": "New York", "$50,000": "chrerry", "Inconme": "bana"}, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New York", "income": "$50,000", "ageage": "Dooe"}, true)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "NK", "INCOME": "$50,000", "1": 35}, false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "LASTNAE": "new yorAgeIncIomek"}, false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, map[string]any{"2": "banana", "3": "cherry", "Income": "New York"}, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New York", "income": "$50,000", "ageage": "Dooe", "new yorok": "8"}, true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LASTENAME": "Anew yorAgek"}, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New YorNk", "income": "$50,000"}, true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New Yoincomerk", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000"}, true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, map[string]any{"firstName": "John", "Age": 35, "Income": "$50,000", "Incomeyeyar": "JoDooehn"}, false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "8": "$0,000"}, false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, map[string]any{"firstName": "Johageage", "Age": 35, "cItY": "new york", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 2.9360614575298136, "JohaJgeage": 3.14159}, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00"}, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, map[string]any{"orange": "fruuit", "or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, map[string]any{"first_name": "oJohn", "Last_Name": "Doe", "city": "New York"}, false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "IPI", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, map[string]any{"firstName": "John", "Age": "bana", "cItY": "new yorAgek", "Income": "$50,000", "LASTNAE": "new yorAgeIncIomek"}, false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, map[string]any{"first_name": "John", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, map[string]any{"PI": 1.7300435058060522}, true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "chge": "New YorkLAST_NAME", "New York": "new york"}, false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Age": "D", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, map[string]any{"firstName": "John", "LASTNAME": "DOlast_nameE", "Age": 35, "cItY": "new yorok", "Income": "$50,000", "cItIY": 36}, false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New York"}, false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, map[string]any{"2019": "firstName", "YorNk": "firstNam$50,0000e", "NEW YORK": "fDOlast_nameEirstName"}, false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, map[string]any{"orange": "JoDooehn", "Dooe": "JoDooehhn"}, false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000", "YORK": "$50,00000"}, true)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgekcolor", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "oNew YorNk", "income": "$50,000", "Newage": "2,000"}, false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "income": "$50,000", "ageage": "Dooe", "new yorok": "8"}, true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "YORK"}, false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, map[string]any{"yellow": "orange"}, true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000", "John": "year"}, false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, map[string]any{"orange": "JoDooehn", "Dooe": "JoDooehhn", "LAST_NAME": "NK"}, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897}, false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, map[string]any{"yellow": "oDDOErange"}, true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "orange": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "": 35, "fruuit": 34}, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, map[string]any{"orange": "ruuit", "or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgekcolor", "Income": "$50,000", "firstN": "JohaJgeage", "cItAGEY": "JJoDooehhnohaJgeage"}, false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00"}, false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 2.9360614575298136, "JohaJgeage": 3.14159, "PPI": 2.9360614575298136}, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "IP", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit"}, false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, map[string]any{"first_name": "John", "last_name": "Doe", "age": 36, "city": "New YorNk", "income": "bana"}, true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124}, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, map[string]any{"first_name": "JIncomeyeyarohn", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, map[string]any{"FIRST_NAME": "John", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000", "John": "year"}, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "INCOME": "$50,000", "Age": 35}, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, map[string]any{"PI": 1.7300435058060522, "new yorrk": 2.2762868739904514}, false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, map[string]any{"first_name": "John", "Age": 35, "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, map[string]any{"first_name": "John", "last_name": "Doe", "age": 36, "income": "bana"}, true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, map[string]any{"Age": 35}, false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "_FIRST_NAME": "JNew YorNke", "new yorAgeIncIomekIncome": "1"}, false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "I": 2.7107068449059466}, false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, map[string]any{"firstName": "Joohn", "LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, map[string]any{"orange": "fruurit", "or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LASTENAME": "Anew yorAgek", "IncYorkLASTcity_NAMEPIIome": "Anenew yorAgeIncIomekw yorAgek", "ageage": "cItYnew yorAgek"}, false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, map[string]any{"orange": "fruurit", "or$50,00ange": "fruui", "orYoincomerk$50,00ange": "fruuritt"}, false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "NNew YorkLASTcity_NAMEPIew York", "tfirst_name": "JohJIncomeyeyarohnn"}, false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, map[string]any{"PI": 1.9949170779000351}, true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRfirstNam$50,0000eST_NAME"}, false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, map[string]any{"firstName": "John", "LASTNAME": "1DOE", "Age": "D", "Income": "YorkLASTcity_NAMEPI"}, false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, map[string]any{"first_name": "John", "Last_Name": "DYorNkoe", "city": "New York", "FIRST_NAME": "cherry"}, false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI": 0.8622214662877261}, false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, map[string]any{"firstName": "Joohn", "LASTNAME": "DOE", "cItY": "2", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, map[string]any{"firstName": "John", "LASTNAME": "clor", "Age": "D", "Income": "YORK"}, false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, map[string]any{"2": "banana", "3": "cherry", "Income": "NewYork"}, false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00"}, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124, "NNew YorkLASTcity_NAMEPIew York": 2.2786871475765835}, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, map[string]any{"first_name": "John", "last_name": "Doe", "income": "$50,000", "ageage": "Dooe", "new yorok": "8"}, true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, map[string]any{"2": "banana", "3": "cherry", "Income": "New Yk", "$50,000": "chrerry", "Inconme": "bana"}, false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "$0,000"}, false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "I": 2.9360614575298136, "8PI": 2.2268929884240265, "JohJIncomeyeyarohnn": 1.9949170779000351}, false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, map[string]any{"firstName": "Jooohn", "LASTNAME": "DOE", "cItY": "2", "IncIome": "FIRST_NAME", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, map[string]any{"first_name": "John", "Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit"}, false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "$0,000", "firslast_nametName": "cherry"}, false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, map[string]any{"1": "apple", "2": "banana", "3": "cherry", "Income": "chINCEOMEerry", "CITY3": "cherr"}, false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, map[string]any{"orange": "oDDOErange", "or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, map[string]any{"2": "banana", "3": "cherry", "$50,000": "chrerry", "Inconme": "bana"}, false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, map[string]any{"1": "apple", "2": "orange", "3": "cherry", "Income": "chINCEOMEerry"}, false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, map[string]any{"1": "apple", "2": "orange", "3": "cherry", "Income": "chINCEOMEOerry"}, false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, map[string]any{"Dooe": "fruuritt", "LAST_NAAME": "JNew YorNkeJoDooehn"}, false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, map[string]any{"PI": 1.7300435058060522, "cItIY": 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI": 0.8622214662877261}, false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, map[string]any{"first_name": "John", "Age": 35, "FIRST_NAME": "Jane", "AAge": "Jcherrohn"}, false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "Newor$50,00ange York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incoome": "oJohn"}, false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke": "CITY3"}, false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "Newor$50,00ange York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incoome": "oJohn", "": "oJoh"}, false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, map[string]any{"first_name": "John", "Last_Name": "DYorNkoe", "FIRST_NAME": "cherry"}, false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.1459305021091426, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124}, false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, map[string]any{"LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, map[string]any{"first_name": "John", "Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit", "fDOlast_nameEirstName": "NNewYork"}, false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "COME": "$50,0000", "YORK": "Anenew", "Jcherrohn": "chINCEOMEerryAnenew"}, false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, map[string]any{"Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit", "fDOlast_nameEirstName": "NNewYork"}, false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "IPI", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LAST_NAME": "$$50,000"}, false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New YorNk", "income": "$50,000", "New Yk": "$5fruuritt0,000"}, false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "nenew yorAgeIncIomekw yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, map[string]any{"FIRST_NAME": "John", "AGE": 35, "INCOME": "$50,000"}, true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorrk", "CITY": "DOfDOlast_nameEirstNameE", "CITTY": 35}, false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, map[string]any{"first_name": "John", "last_name": "yorAgeIncIomek", "age": 35, "city": "New York", "income": "$50,000", "New Yk": 34}, false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, map[string]any{"PI": 1.7300435058060522, "new yorrk": 2.2762868739904514, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897}, false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "IPI", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "firsnew yorAgektName": "new yogrAgek", "ccItAGEYItY": "new yogrAgekk"}, false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, map[string]any{"LAST_NAME": "DOE", "AGE": 36, "INCOME": "$50,000", "Age": 35}, false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incoome": "kNew York"}, false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek"}, false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, map[string]any{"2019": "", "20new yorrk19": "Newor$50,00ange"}, false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, map[string]any{"2": "banana", "3": "cherry", "Income": "chINCEOMEerry"}, false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New York", "income": "$50,000", "ageage": "Inconme"}, true)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, map[string]any{"first_name": "John", "Last_Name": "DYorNkoe", "city": "New York", "FIRST_NAME": "cherry", "Last_Namme": "yeyar"}, false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 2.9360614575298136, "JohaJgeage": 3.14159, "IIPI": 1.690316164828218}, false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, map[string]any{"firstName": "Joohn", "LASTNAME": "DOE", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, map[string]any{"firstName": "John", "Age": 36, "Income": "$50,000", "8": "$0,000"}, false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Newor$50,00ange": "NNewYork"}, false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$0,000", "FIRST_NAME": "Jane", "1": 37, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek"}, false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, map[string]any{"yellow": "oraNewnge"}, true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$0,000", "FIRST_NAME": "Jane", "1": 37, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "IncIncYorkLASJanelowome": "New"}, false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new york"}, false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "NewNEWor$50,00ange York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incoome": "oJohn", "Agee": "$50,0oNew YorNk00"}, false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, map[string]any{"firstName": "hJohn", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "8": "$0,000"}, false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "INCOME": "$50,000", "IfDOlast_nameEirstNameNCOME": 35}, false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, map[string]any{"LAST_NAME": "oJoh", "AGE": 35, "CITY": "NK", "INCOME": "$50,000", "1": 35}, false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, map[string]any{"or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000"}, true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "FIRST_NAME", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "Anenew": "INCOMEJJohn"}, false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "firsnew yorAgektName": "new yorAgeIncIomekIncome"}, false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, map[string]any{"PI": 1.7300435058060522, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897}, false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "INCOME": "$50,000", "new yorAgek": "DOYorkLAST_NAMEPI"}, false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, map[string]any{"yelelow": "CyellOME", "yelew": "New YorkLAST_NAMEPI"}, true)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "IncIome": "FIRfirstNam$50,0000eST_NAME", "InceIome": "Last_Namme"}, false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "new yorAgek", "Income": "$50,,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, map[string]any{"Dooe": "fruuritt", "LAST_NAAME": "JNew YorNkeJoDooehn", "Age": "ffruuritt"}, false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "_FIRST_NAME": "JNew YorNke", "new yorAgeIncIomekIncome": "1"}, false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, map[string]any{"PI": 1.7300435058060522, "new yorrk": 2.2762868739904514, "new yrk": 1.6108425454874835}, false)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "DDOEIncome": "$50,00"}, false)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, map[string]any{"yelelow": "CyellOME", "yelew": "NewT_NAMEPI"}, true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "firsnew yorAgektName": "new yorAgeIncIomekIncome", "citty": "Jon"}, false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, map[string]any{"first_name": "John", "Age": 35, "city": "NewY York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incom2019e": "Joh2,000n"}, false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, map[string]any{"3": "cherry", "$50,000": "chrerry"}, false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "YorNk00", "CITY": "Doe", "yogrAgekk": "Do$$50,000e"}, false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "cItY": "new yorok", "Income": "$50,000", "cItIY": 36}, false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124, "New YorkLAST_NPAMEPI": 1.3462361524091344}, false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn", "first_namme": "$50,0last_name00"}, false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, map[string]any{"PI": 1.7300435058060522, "cItIY": 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI": 0.17904925194593924}, false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, map[string]any{"FIRST_NAME": "2019n", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000"}, true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, map[string]any{"last_name": "Doe", "income": "$50,000"}, true)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "firsnew yorAgektName": "new yogrAgek", "ccItAGEYItY": "new yogrAgekk"}, false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, map[string]any{"last_name": "Doe", "age": 35, "city": "New York", "ageage": "Inconme"}, true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, map[string]any{"Age": 35, "cItY": "new york", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yrk"}, false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$500,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, map[string]any{"LAST_NAME": "oJoh", "AGE": 35, "CITY": "NK", "1": 35, "AE": "new"}, false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, map[string]any{"first_name": "John", "Age": 35, "city": "new yorAgek", "Income": "$50,,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME", "year": "first_name"}, false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME", "Do": "EDOE"}, false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, map[string]any{"firstName": "Joohn", "LASTNAME": "DOE", "cItY": "2", "IncIome": "FIRST_NAME", "Jon": "Joohnn"}, false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, map[string]any{"firstName": "Joohn", "LASTNAME": "DOE", "Income": "$50,000", "IncIome": "FIRST_NAME", "LANewY YorkSTNAME": "OE"}, false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Income": "$50,0000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "firsnew", "firstsName": "YoincomerkD"}, false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE", "NEW": "1"}, false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "LASTNAE": "new yorAgeIncIomek"}, false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgekcolor", "yorok": "Jooohn"}, false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$500,000", "IncIome": "FIRST_NAME", "Incomeyeyar": "AAge"}, false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, map[string]any{"firstName": "John", "Age": "bana", "cItY": "new yorAgek", "Income": "$00", "LASTNAE": "new yorAgeIncIomek", "Inc": "JNew"}, false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "FIRST_NAME": 36}, false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, map[string]any{"FIRST_NAME": "John", "COME": "$50,0000", "John": "year", "yorrk19": "yellow", "income": "yelelow"}, false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "I": 2.7107068449059466, "CyellOME": 1.6243371737850312}, false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, map[string]any{"Dooe": "JoDooehhn"}, false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LASTENAME": "Anew yorAgek", "cItcY": "DD"}, false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "nenew yorAgeIncIomekw yorAgek", "Income": "$50,000NNewYork", "IncIome": "FIRST_NAME", "eAge": "Yoincomerk"}, false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, map[string]any{"first_name": "oJohn", "Last_Name": "DLAST_NAJohnMEe", "city": "New York"}, false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, map[string]any{"LAST_NAME": "oJoh", "AGE": 35, "CITY": "NK", "1": 34, "AE": "new"}, false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50eAge,000", "IncIome": "Anenew yorAgeIncIomekw yorAgek", "Do": "EDOE"}, false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, map[string]any{"PI": 1.8117899160754405}, true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, map[string]any{"2019": "firstName", "YorNk": "firstNe", "NEW YORK": "fDOlast_nameEirstName"}, false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "I": 2.7107068449059466, "CyellOME": 1.6243371737850312}, false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, map[string]any{"PI": 2.7107068449059466}, true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, map[string]any{"first_name": "John", "Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit", "citiy": "8PI"}, false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000", "YORK": "$50,00000", "FIRFIRSTNAMEAME": "$ryorLast_Namerk50,00000"}, true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, map[string]any{"LASTNAME": "DOcitiyE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, map[string]any{"firstName": "John", "LASTNAME": "DODE", "Age": "D", "cItY": "new york"}, false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "CITY": "Doe", "yogrAgekk": "Do$$50,000e", "Last_eName": "JanLast_Namee", "cItIY": "JafirstsNamee"}, false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, map[string]any{"PI": 2.2762868739904514}, true)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 1.6108425454874835, "JohaJgeage": 3.14159, "PPI": 2.9360614575298136}, false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, map[string]any{"firstName": "John", "Age": "D", "Income": "KYORK"}, false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlasNew Yoincomerkt_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, map[string]any{"first_name": "IncIomNNew", "Last_Name": "DYorNkoe", "city": "New York", "FIRST_NAME": "OE"}, false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, map[string]any{"firstName": "hJoohhn", "LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME", "IncIomme": "DOfDOlasNew Yoincomerkt_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, map[string]any{"firstName": "JoDo$$50,000ehageage", "Age": 35, "cItY": "new york", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New York", "Income": "$hJoohhn50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, map[string]any{"3": "cherrfirstNy", "$50,000": "chrerry"}, false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, map[string]any{"firstName": "Johhn", "LASTNAME": "DOE", "Age": "D"}, false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke": "CITY3", "fruuit": "2,000", "hJoohhn": "Johhn"}, false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, map[string]any{"firstName": "hJon", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "8": "$0,000", "IP": 36}, false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, map[string]any{"firstName": "John", "Age": "IPI", "cItY": "$50,,000", "Income": "$50,000", "IncIome": "FIRST_NAME", "firsnew yorAgektName": "new yogrAgek", "ccItAGEYItY": "new yogrAgekk"}, false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, map[string]any{"firstName": "Johhn", "Age": "D"}, false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, map[string]any{"2": "banana", "3": "first_name", "2$0,000": "chery"}, false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, map[string]any{"LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "$0,000", "firslast_nametName": "cherry"}, false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, map[string]any{"firstName": "John", "LASTNAME": "DOlast_nameE", "Age": 35, "cItY": "new yorok", "Income": "$50,000", "cItIY": 37}, false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, map[string]any{"LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "IncIome": "FIRST_NAME", "Joohn": "DcItYnewOE"}, false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, map[string]any{"LASTNAME": "JNew YorNkeJoDooehn", "Age": "IPI", "cItY": "2", "Income": "$500,000", "IncIome": "FIRST_NAME", "Incomeyeyar": "AAge"}, false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, map[string]any{"LASTNAME": "DOE", "Age": "I", "cItY": "2", "InceIome": "Last_Namme"}, false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, map[string]any{"first_name": "oJohn", "Last_Name": "DLAST_NAJohnMEe"}, false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, map[string]any{"first_name": "IncIomNNew", "city": "New York", "FIRST_NAME": "OE"}, false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, map[string]any{"firstName": "John", "Age": "D", "Income": "firsnew"}, false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, map[string]any{"firstName": "John", "LASTNAME": "DOlast_nameOE", "Age": 35, "cItY": "new yochrrerryrok", "Income": "$50,000", "cItIY": 37}, false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, map[string]any{"PI": 2.2762868739904514, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897}, false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, map[string]any{"firstName": "Johon", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek"}, false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, map[string]any{"LASTNAME": "DOE", "Income": "$50,000", "IncIome": "FIRST_NAME", "cItAgee": "DOEnew yorAgeIncIomekIncome"}, false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, map[string]any{"firstName": "John", "LASTNAME": "DODE", "cItY": "new york"}, false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "FIRST_NAME": "Jane", "CITY": "Doe", "yogrAgekk": "Do$$50,000e", "Last_eName": "JanLast_Namee", "cItIY": "JafirstsNamee"}, false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, map[string]any{"firstName": "John", "LASTNAME": "1DOE", "Age": "D", "Income": "YorkLASTcity_NAMEPI", "AoraNewngege": "JNew YorkLAST_NAMEPIohn"}, false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "FIRSTNAME", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, map[string]any{"LASTNAME": "DOE", "Age": "DIncIome", "cItY": "FIRSTNAME", "Income": "$5DcItYnewOE0", "IencIome": "FINew YorkLAST_NALast_NammeMEPIRSTNAME"}, false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Income": "$50,000", "8": "$0,000", "$50,,000": "0$50,000"}, false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "LASTNAE": "new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek", "IncomNew YorkLAST_NAMEe": "new yorA$0,000geIncIomrek"}, false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "FIRST_NAME", "Anew yorAgek": "FIRSTNNAME"}, false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, map[string]any{"Age": 35, "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, map[string]any{"firstName": "Johnew yorAgekhn", "Age": "D"}, false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, map[string]any{"firstName": "John", "LASTNAME": "D", "Age": "D", "Income": "YORK"}, false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, map[string]any{"first_name": "John", "Last_Name": "DYorNkoe", "FIRST_NAME": "cherry", "Income": "cyherry"}, false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "IncIome": "FIRfirstNam$50,0000eST_NAME"}, false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "nenew yorAgeIncIomekw 2$0,000yorAgek", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "FIRST_NAME": 36, "cItAGEY": 36}, false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, map[string]any{"FIRST_NAME": "John", "AGE": 35, "CITY": "NEW YORK", "YORK": "$50,00000"}, true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, map[string]any{"LASTNAME": "DOE", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, map[string]any{"first_name": "John", "last_name": "Doe", "age": 36, "city": "New YorNk", "income": "bana", "year": 37}, true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, map[string]any{"33.803989620075356": "D", "20.960571956786623": "I", "-98.15414377148647": "DOYorkLAST_NAMEPI", "0.8622214662877261": "Zxdvjbw", "-48.45477875780888": "yorAgeIncIomek", "2.6189164796316335": "CqvytR", "2.1459305021091426": "JafirstsNamee", "-21.558299894752437": "DOE", "28.79129205112295": "BEIHSKizc", "1.690316164828218": "FXwMCxaHo"}, false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, map[string]any{"first_name": "John", "Last_Name": "color", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "": 35, "fruuit": 34}, false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "1chery": "$50,1DOE000"}, false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, map[string]any{"LASTNAME": "DOE", "Income": "$50,000", "IncIome": "FIRST_NAME", "new yorok": "2019n"}, false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, map[string]any{"firstName": "hJon", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "8": 36, "IP": 36}, false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, map[string]any{"PI": 2.9360614575298136, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk": 1.7300435058060522}, false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "FIRST_NAME": 36, "cItAGEY": 36, "ageage": 36}, false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, map[string]any{"orange": "JoDooehn", "LAST_NAME": "NK"}, false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, map[string]any{"first_name": "Jonew yorAgekcolorhn", "Last_Name": "Doe", "Age": 35, "city": "New York", "Income": "$50,000", "Incoome": "kNew York"}, false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, map[string]any{"LAST_NAME": "oJoh", "CITY": "NK", "1": 35}, false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "FIRST_NAME", "IncI$50,0000ome": "222"}, false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, map[string]any{"firstName": "Jooohn", "LASTNAME": "DOE", "cItY": "city", "IncIome": "FIRST_NAME", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "IncIome": "FIRfirstNam$500,0000eST_NAME"}, false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, map[string]any{"first_name": "John", "last_name": "Doe", "age": 36, "city": "New YorNk", "income": "bana", "year": 38}, true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, map[string]any{"first_name": "John", "Last_Name": "Doe"}, false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, map[string]any{"first_name": "John", "Age": 35, "city": "new yorAgek", "Income": "$50,,000"}, false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "New York", "income": "$50,000", "ageage": "Dooe", "new yorok": "8", "Last_Name": "chge"}, false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Income": "$50,000", "IncIome": "FIRST_NAME", "I": "yorAgeIncIomekw"}, false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, map[string]any{"LAST_NAME": "DOE", "INCOME": "$50,000", "Age": 37}, false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, map[string]any{"city": "N8ew York", "FIRST_NAME": "OE"}, false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, map[string]any{"last_name": "Doe", "age": 35, "city": "New York", "income": "$5Yoincomerkt_nameEirstNameEcIomek0,000", "ageage": "Inconme"}, true)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "NewYork", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, map[string]any{"first_name": "John", "Last_Name": "color", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "": 34, "fruuit": 34}, false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "nJane", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "cItAGEY", "LASTENAME": "Anew yorAgek"}, false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, map[string]any{"1": "apple", "2": "banana", "3": "cherry", "Income": "hJohn", "22": "Johhn"}, false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, map[string]any{"first_name": "John", "Age": 35, "city": "new yorAgek", "Income": "$50,,000", "FIRST_NAME": "Jane", "Anenew": "oJohn"}, false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, map[string]any{"firstName": "JohaInconmege", "Age": 35, "cItY": "new york", "Incom": "Yoincomerkt_nameEirstNameEcIomek"}, false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, map[string]any{"firstName": "John", "Age": "D", "Income": "YORK", "Aege": "nenew yorAgeIncIomekw yorAgek"}, false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, map[string]any{"PI": 2.9360614575298136, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk": 1.7300435058060522, "IPI": 1.9949170779000351}, false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "Dooe": "firstNam$50,0000e"}, false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, map[string]any{"3": "cherry", "Income": "New York", "33": "8PI"}, false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, map[string]any{"firstName": "Jhohn", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgekcolor", "firstN": "JohaJgeage", "cItAGEY": "JJoDooehhnohaJgeage"}, false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, map[string]any{"firstName": "John", "LASTNAME": "clor", "Age": "D", "Income": "YORK", "year": "Johnew yorAgekhn"}, false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "income": "$50,000", "new yorok": "8", "DOcitiyE": 35}, false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, map[string]any{"Age": 35, "FIRST_NAME": "yorAgeIncIomekw", "yorok": "yyorAgeIncIomekw"}, false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "chery", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "chge": "New YorkLAST_NAME", "New York": "new york", "Incomge": "citty", "Last_eName": "AGE"}, false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$0,000", "FIRST_NAME": "Jane", "1": 37, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "IncIncYorkLASJanelowome": "New", "first_rname": "Nehw YoJohageagek", "FIRS222T_NAME": "INCOMEJNohn"}, false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, map[string]any{"city": "N8ew York", "FIRST_NAME": "OE", "citty": "ONKE"}, false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "FIRST_NAME": 36, "cItAGEY": 36, "firrstName": "chINCEOMEerryAnenew"}, false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, map[string]any{"3": "cherrfirstNy", "$50,000": "chrerry", "$50,00NewNEWor$50,00ange0": "age"}, false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, map[string]any{"PI": 2.9360614575298136, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk": 1.7300435058060522, "IPI": 1.9949170779000351, "firstNe": 3.14159}, false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Incyelllowome": "$5YorNke0,000"}, false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, map[string]any{"2": "banana", "3": "cherry", "Income": "chINCEOMEerry", "or$50,00ange": "bananAGEa"}, false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn", "FIRSMT_NAME": "Jan2,000e"}, false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, map[string]any{"Dooe": "fruuritt", "Age": "ffruuritt", "Anew yorrk": "1"}, false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, map[string]any{"orange": "Jon", "or$50,00ange": "fruui"}, true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, map[string]any{"first_name": "John", "Age": 35, "city": "YORKNewY York", "Income": "$50,000", "FIRST_NAME": "Jane", "Incom2019e": "Joh2,000n"}, false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, map[string]any{"1": "apple", "2": "banana", "3": "Johhn"}, false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, map[string]any{"first_name": "John", "Age": 35, "city": "new chINCEOMEOerryyorAgek", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, map[string]any{"FIRST_NAME": "Jane", "AAge": "Jcherrohn"}, false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, map[string]any{"first_name": "John", "Last_Name": "Dooe", "city": "NK", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00"}, false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "INCOME", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE", "NEW": "1"}, false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, map[string]any{"first_name": "John", "Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit", "citiy": "8PI", "FIRSTNAME": 38}, false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, map[string]any{"Age": 35, "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 2.9360614575298136, "PPI": 2.9360614575298136}, false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "COME": "$50,0000", "YORK": "Anenew", "Jcherrohn": "chINCEOMEerryAnenew", "chrerry": "Anennew"}, false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, map[string]any{"1": "apple", "2": "banana", "3": "Johhn", "Jonew yorAgekcolorhn": "JohaInconmege"}, false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, map[string]any{"firstName": "Jhohn", "LASTNAME": "DOE", "Age": "D", "cItY": "YorNk", "cItAGEY": "JJoDooehhZxdvjbwnohaJgeage"}, false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yyork", "fcityirstName": "nAgeeew york"}, false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "FIRST_NAME": 36, "LASTE": "cItY"}, false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, map[string]any{"LASTNAME": "DOE", "cItY": "2", "IncIome": "FIRST_NAME", "LASTNAMTE": "Jonohn", "N8ew York": "Jocyherrynohn"}, false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, map[string]any{"first_name": "IncIomNNew", "Last_Name": "DYorNkoe", "FIRST_NAME": "OE"}, false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, map[string]any{"LASTNAME": "DOE", "Age": "D", "cItY": "nenew yorAgeIncIomekw yorAgek", "IncIome": "FIRST_NAME", "eAge": "$50,000NNewYorkYoincomerk", "AJan2,000ege": "DD"}, false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, map[string]any{"first_name": "John", "Age": 35, "Income": "$50,,000"}, false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, map[string]any{"LASTNAME": "DOE", "Age": "D22", "cItY": "nenew yorAgeIncIomekw yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, map[string]any{"LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "IncIome": "FIRST_NAME", "IncIom": "FINew YorkLAST_NALast_NammeMEPIRSTNAME"}, false)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, map[string]any{"LASTNAME": "DOE", "Age": "I2", "cItY": "2", "InceIome": "Last_Namme"}, false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "LASTN": "DD"}, false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, map[string]any{"2": "banana", "2$0,000": "chery"}, false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, map[string]any{"Age": 35, "city": "New York", "FIRST_NAME": "nJane", "1": 36, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke": "yorAgek"}, false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, map[string]any{"LASTNAME": "DOE", "Age": "D"}, false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME", "Do": "EDOE", "cItYJocyherrynohn": "Joohn"}, false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "ONKE", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "cItY": "2", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME", "cIttY": "JooohyorAgeIncIomekn"}, false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2"}, false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, map[string]any{"first_name": "John", "Age": 36, "city": "new chINCEOMEOerryyorAgek", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, map[string]any{"LASTNAME": "YorNke", "cItY": "2", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME", "cIttY": "JooohyorAgeIncIomekn"}, false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, map[string]any{"first_name": "John", "last_name": "Doe", "age": 37, "city": "New YorNk", "income": "bana"}, true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "Ag": "new y"}, false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "Last_e": "Yoincomerk"}, false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, map[string]any{"Last_Name": "DYorNkoe", "FIRST_NAME": "cherry", "Income": "cyherry"}, false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124, "New YorkLAST_NPAMEPI": 1.3462361524091344, "$$50,000": 2.79480680351591}, false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, map[string]any{"city": "New York", "FIRST_NAME": "nJane", "1": 38, "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, map[string]any{"LAST_NAME": "oJoh", "CITY": "Anew yorrk", "1": 35}, false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new yorrk", "CITY": "DOfDOlast_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, map[string]any{"LASTNAME": "DOE", "IncIome": "FIRST_NAMIE", "new yorok": "2019n"}, false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "IncIome": "Anenew yorAgeIncIomekw yorAgek", "Do": "EDOE"}, false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, map[string]any{"LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "IncIome": "FIRST_NAME", "IncomJohhne": "DEOE"}, false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorok", "Income": "$50,000", "cItIY": 36, "2": "Yk", "cItIYY": 35}, false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, map[string]any{"FIRST_NAME": "2019n", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "COME": "$50,0000", "LASTNAECOME": 37}, true)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorok", "Income": "$50,000", "cItIY": 36, "2": "Yk", "cItIYY": 35, "cItIYYnew ryorrk": "Yk2,000"}, false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, map[string]any{"LASTNAME": "DOE", "Age": "D22", "cItY": "nenew yorAgeIncIomekw yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "CyellOMEcItY": "chge", "cIctY": "DOE33"}, false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New Yrork", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, map[string]any{"last_name": "Doe", "age": 35, "city": "AoraNewngegeNew York", "income": "$5Yoincomerkt_nameEirstNameEcIomek0,000", "ageage": "Inconme", "LASTENAMEage": "$5Yoincomerkt_nameEirsttNameEcIomek0,000"}, false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "1chery": "$50,1DOE000", "DOEnew yorAgeIncIomekIncome": "ONKE"}, false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, map[string]any{"2": "banana", "3": "cherry", "Income": "chINCEOMEerry", "Incomge": "new yorAgeIncIomek"}, false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$50,000", "1": 36, "Incyellowome": "INCOMEJohn", "cityyorA$0,000geIncIomrek": "JJohn"}, false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, map[string]any{"Age": "IPI", "IncIome": "FIRfirstNam$500,0000eST_NAME"}, false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, map[string]any{"firstName": "JohnoNew YorNk", "LASTNAME": "DDOE", "Income": "$50,000", "IncIome": "FIRST_NAME", "DIncome": "YorkLASTcity_NAMEPIew"}, false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, map[string]any{"LASTNAME": "DOE", "IncIome": "FIRST_NAME", "cItAgee": "DOEnew yorAgeIncIomekIncome"}, false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, map[string]any{"firstName": "John", "LASTNAME": "DOlast_nameOE", "Age": 35, "cItY": "new yochrrerryrok", "cItIY": 37}, false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, map[string]any{"first_name": "John", "Age": 36, "Income": "$50,,000"}, false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, map[string]any{"PI": 3.14159, "Johageage": 2.9360614575298136, "JohaJgeage": 3.14159}, false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, map[string]any{"firstName": "Johhn"}, false)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "DDOEIncome": "$50,00"}, false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, map[string]any{"first_name": "John", "Age": 35, "city": "new chINCEOMEOerryyorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "Jonew": "new chINCEOMEOeoDDOErangerryyorAgek"}, false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jacityne", "Incyellowome": "INCOMEJohn"}, false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, map[string]any{"firstName": "Johnbana", "Age": "D", "Income": "KYORK"}, false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "DDOEIncome": "$50,00", "citcy": "$50,00New YorkLAST_NALast_NammeMEPI0"}, false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, map[string]any{"first_name": "Yk2,000", "Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "0$50,00", "Last_Namme": "fruit", "citiy": "8PI"}, false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 1.2679847915686973, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124}, false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, map[string]any{"Last_Name": "Doe", "Age": 36, "city": "New York", "Income": "$50,000", "Incoome": "kNew York", "AAge": "cIttY"}, false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, map[string]any{"orange": "JoDooehn", "okNewrange": "INCOMEJJohn", "orangae": "YorkLAST_NALast_NammeMEPI0JoDooehn"}, false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,$00", "Last_Namme": "fruit"}, false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "2", "yogrAgek": "YorkSTNAME"}, false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, map[string]any{"first_name": "IncIomNNew", "Last_Name": "DYorNkoe", "city": "NewCyellOME York", "FIRST_NAME": "ODOlast_nameOEE"}, false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "New York", "FIRST_NAME": "cherry", "ryorrk": "Jnohn"}, false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, map[string]any{"LASTNAME": "DOE", "Age": "yorAgeIncIomekw", "Income": "$500,000", "IncIome": "FIRST_NAME", "Incomeyeyar": "AAge"}, false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, map[string]any{"last_name": "Doe", "age": 35, "city": "New York", "income": "$5Yoincomerkt_namAneneweEirstNameEcIomek0,000", "ageage": "Inconme"}, true)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "Last_e": "Yoincomerk"}, false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "new yorAgek", "Income": "$5Yoincomerkt_nameEirstNameEcIomek0,000", "FIRST_NAME": "Jane", "Dooe": "firstNam$50,0000e"}, false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, map[string]any{"$50,000": "chrerry", "Inconme": "bana"}, false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "new yorAgek", "Income": "$50,000", "FIRST_NAME": "Jane", "DDOEIncome": "$50,00", "citty": 38}, false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, map[string]any{"2": "banana", "3": "cherry"}, false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "IencIome", "Income": "$50,00FIRSTNNAME0", "CITY": "DOfDOlast_nameEirstNambananAGEaeE"}, false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, map[string]any{"first_name": "John", "Last_Name": "Doe", "new yorrk": "8"}, false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, map[string]any{"2": "banana", "2$0,000": "chery", "orYoincomerk$50,00ange": "yochrrerryrok"}, false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, map[string]any{"PI": 2.9360614575298136, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": -21.558299894752437, "new ryorLast$50,000NNewYork_Namerk": 1.7300435058060522, "IPI": 1.9949170779000351}, false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new yorAgek", "Income": "$50,000"}, false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, map[string]any{"LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "FIRST_NAME": 36, "cItAGEY": 36, "firrstName": "w"}, false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, map[string]any{"first_name": "John", "Last_Name": "Doe", "city": "NNew YorkLASTcity_NAMEPIew York", "tfirst_name": "2JohJIncomeyeyarohnn", "Last_Naeme": "DoYorke"}, false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, map[string]any{"firstName": "yorAgekcolorhnJohhn"}, false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "Last_eName": "JanLast_Namee", "cItIY": "JafirstsNamee"}, false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, map[string]any{"firstName": "hJon", "LASTNAME": "DOE", "Age": 35, "8": 36, "IP": 36}, false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, map[string]any{"firstName": "Jooohn", "LASTNAME": "YorNke", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME"}, false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "I": 2.496132463875833, "CyellOME": 1.6243371737850312}, false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, map[string]any{"1": "aple", "2": "banana", "Income": "chINCEOMEerry", "CITY3": "cherr"}, false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, map[string]any{"orange": "fruurit", "or$50,00ange": "fruui", "orYoincomerk$50,00ange": "fruYoincomerkuritt"}, false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "cItAGEY"}, false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "I": 1.4713856995958976, "CyellOME": 1.6243371737850312}, false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, map[string]any{"PI": 1.7300435058060522, "cItIY": 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI": 0.17904925194593924, "New YorkLALASTENAMEageST_NALast_NammeMEPI": 2.2786871475765835}, false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, map[string]any{"FIRST_NAME": "John", "AGE": 35, "YORK": "$50,00000"}, true)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "OE", "AGE": 35, "CITY": "NEW YORK", "YORK": "$50,00000", "FIRFIRSTNAMEAME": "$ryorLast_Namerk50,00000"}, true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, map[string]any{"orange": "JoDooehn"}, true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, map[string]any{"firstName": "John", "Age": "0$50,00", "Income": "YORK", "Aege": "nenew yorAgeIncIomekw yorAgek"}, false)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, map[string]any{"3": "cherry", "Income": "chINCEOMEerry", "Inncome": "chINCffruurittEOMEerry"}, false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, map[string]any{"firstName": "John", "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlasNew Yoincomerkt_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, map[string]any{"LASTNAME": "YorNke", "cItY": "2", "IncIome": "FIRST_NAME", "IncI$50,0000ome": "222"}, false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, map[string]any{"PI": 0.9299554777703931, "cItIY": 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI": 0.17904925194593924, "New YorkLALASTENAMEageST_NALast_NammeMEPI": 2.2786871475765835}, false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, map[string]any{"first_name": "John", "Last_Name": "Doe", "Income": "color", "Dooe": "firstNam$50,0000e"}, false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, map[string]any{"first_name": "John", "Age": 36, "Income": "$50,,000", "Aege": 35}, false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, map[string]any{"first_name": "Johnn", "Last_Name": "Doe", "Income": "color"}, false)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, map[string]any{"first_name": "John", "Last_Name": "DYorNkoe", "FIRST_NAME": "cherry", "Last_Namme": "yeyar", "LasYorkLAST_NALast_NammeMEPI0t_Namme": "yer"}, false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, map[string]any{"-27.654576852346665": "uYc", "41.671200125445324": "orange", "12.66919465416403": "VNxJOt", "-42.16356333079692": "new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek", "46.77667061964502": "Last_Naeme", "-29.856800477994057": "DIncIome", "1.9949170779000351": "QxxTRMjexO"}, false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, map[string]any{"FIRST_NAME": "John", "AGE": 35, "CITY": "NEW YcIctYORK", "YORK": "$50,00000"}, true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new yorAgek", "Income": "$50,000", "firstNfame": "new yorAgekcolor"}, false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, map[string]any{"first_name": "Jonew yorAgekcolorhn", "Last_Name": "Doe", "Age": 35, "city": "New York", "Incoome": "kNew York"}, false)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "oNNew YorNk", "income": "DD", "Newage": "2,000"}, false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, map[string]any{"first_name": "John", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "YorNk00", "CITY": "Doe", "yogrAgekk": "Do$$50,000e"}, false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, map[string]any{"Last_Name": "Doe"}, false)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "IP", "Income": "$50,000", "IncIome": "FIRST_NAME", "eAge": "FIRSJhohnT_NAME"}, false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, map[string]any{"last_name": "Doe", "age": 35, "city": "New YorNk", "income": "$50,000", "chINCffruurittEOMEerry": "$5Yoincomerkt_nameEirstNameEcIomek0,000"}, false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 1.4094949772734846, "I": 2.7107068449059466}, false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, map[string]any{"firstName": "John", "LASTNAME": "DDOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LASTENAME": "Anew yorAgek", "IncYorkLASTcity_NAMEPIIome": "Anenew yorAgeIncIomekw yorAgek", "ageage": "cItYnew yorAgek", "2019n": "IPI", "12019n": "DJohnew yorAgekhn"}, false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "$0,000", "FIRST_NAME": "Jane", "1": 37, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek"}, false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, map[string]any{"first_name": "John", "Age": 35, "city": "new chINCEOMEOerryyorAgek", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "chINCEOMEOerryyorAgek", "firslast_nametName": "cherry", "": "apple"}, false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, map[string]any{"Age": "D", "cItY": "nenew yorAgeIncIomekw 2$0,000yorAgek"}, false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, map[string]any{"1": "apple", "2": "tfirst_name", "Income": "hJohn", "22": "Johhn"}, false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, map[string]any{"LASTNAME": "DOE", "Age": "IPI", "cItY": "new yorAgek", "Income": "$5Yoincomerkt_nameEirstNameEcIomek0,000", "IncIome": "FIRST_NAME", "firsnew yorAgektName": "new yogrAgek", "ccItAGEYItY": "new yogrAgekk"}, false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, map[string]any{"PI": 1.7300435058060522, "New YorkLAST_NAMEPI": 2.6189164796316335, "cItIY": 2.6443947966293897, "New YorkLASTcity_NAMEPI": 2.3210819853008124, "ccItIY": 2.9039294830493683}, false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "CITY": "33K", "INCOME": "$50,000", "1": 35, "INOECOME": "$$50,000"}, false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, map[string]any{"first_name": "John", "Last_Name": "INCOMEJNohn", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Newor$50,00ange": "NNewYork"}, false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, map[string]any{"FIRST_NAME": "John", "LAST_NAME": "DOE", "AGE": 35, "INCOME": "$50,000", "LAScItIYYnewT_NAME": "cyherry"}, false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, map[string]any{"Age": 35, "FIRST_NAME": "Jane", "firstNam$50,0000e": 38, "DOfDOlast_nameEirstNambananAGEaeE": 35}, false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, map[string]any{"Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00"}, false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, map[string]any{"LAST_NAME": "oJoh", "AGE": 35, "CITY": "NK", "1": 34, "AE": ""}, false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, map[string]any{"first_name": "John", "city": "new yorAgek", "Income": "$50,,000", "ncome": 35}, false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, map[string]any{"firstName": "John", "LASTNAME": "DOE", "cItY": "new york"}, false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "$0,000", "222": "$york"}, false)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "JohaJgeage": 3.14159, "PPI": 2.9360614575298136, "PPDDOEI": 1.8117899160754405}, false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, map[string]any{"FIRST_NAME": "John", "COME": "$50,0000", "John": "year", "yorrk19": "yellow", "income": "yelelow", "yorrk1": "orangae"}, false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, map[string]any{"FIRST_NAME": "Jane", "AAge": "Jchenrrohn"}, false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, map[string]any{"first_name": "John", "Age": 35, "Income": "$50,000", "1": 36, "Incyellowome": "INCOMEJohn", "cityyorA$0,000geIncIomrek": "JJohn"}, false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, map[string]any{"firstName": "$50,000NNewYorkYoincomerkyorAgekkcolorhnJohhn"}, false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, map[string]any{"PI": 3.14159, "IPI": 2.6443947966293897, "Johageage": 3.7806371669520606, "JohaJgeage": 3.14159}, false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, map[string]any{"3": "cheryrfirstNy", "$50,000": "chrerry", "$50,00NewNEWor$50,00ange0": "age"}, false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, map[string]any{"orange": "fruurit", "or$50,00ange": "fruui", "orYoincomerk$50,00ange": "fruuritt", "or$50,00ang": "frageuui"}, false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "Newor$50,00ange York", "Income": "nenew yorAgeIncIomekw 2$0,000yorAgek", "FIRST_NAME": "Jane", "Incoome": "oJohn", "": "oJoh"}, false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, map[string]any{"PI": 2.2762868739904514, "new ryorrk": 1.7300435058060522, "new ryorLast_Namerk": 2.6443947966293897, "new ryYrorkorLast_Namerk": -48.45477875780888}, false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, map[string]any{"FIRST_NAME": "Jane", "AAge": "Jcherrohn", "$50,000NNewYorkYoincomerk": "IencIome", "new yogrAgekk": "JcherrocItYJocyherrynohnhn"}, false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, map[string]any{"first_name": "John", "Last_Name": "Dooee", "Age": 35, "Income": "tfirst_name", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn", "first_namme": "$50,0last_name00"}, false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 36, "Income": "$50,000", "8": "$0,000", "IncoDDOErangeome": "$550,000"}, false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, map[string]any{"Agee": 35}, false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, map[string]any{"2": "VNxJOt", "Income": "New York"}, false)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, map[string]any{"firstName": "hJohn", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "8": "$0,000", "LASTNAAME": "citcy"}, false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, map[string]any{"first_name": "John", "Age": 35, "city": "New York", "Income": "Dooe", "FIRST_NAME": "Jane", "1": 37, "Incyellowome": "INCkNew YorkOMEJohn", "chINCEOMEerryAge": "$50,00", "firsnew yorAgektName": "new yorAgeIncIomekIncome", "citty": "Jon"}, false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "Last_e": "Yoincomerk", "Incyellowe": "Jancherre"}, false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, map[string]any{"3": "cherry"}, false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, map[string]any{"LASTNAME": "DOE", "Age": "D", "IncIome": "FIRST_NAME", "IncomJohhne": "DEOE"}, false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "Income": "$50,000", "Ag": "new y", "firstJohJIncomeyeyarohnnName": "JYORKNewYohn"}, false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, map[string]any{"AGE": 36, "INCOME": "$50,000", "Age": 35}, false)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, map[string]any{"first_name": "John", "Age": 36, "city": "new yorAgek", "FIRST_NAME": "33K", "Anenew": "oJohn", "Inme": "oJoJhn"}, false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "firAEst_name": "JaJne"}, false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, map[string]any{"first_name": "John", "Age": 35, "city": "new yorAgek", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, map[string]any{"first_name": "John", "Age": 35, "Income": "$50,000", "FIRST_NAME": "Jane", "Incyellowome": "YorNk00", "CITY": "Doe", "yogrAgekk": "Do$$50,000e", "AyorAgek": 35}, false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, map[string]any{"first_name": "John", "Last_Name": "Dooe", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome": "New YoJohageagek", "Last_e": "Yoincomerk", "Incyellowe": "JYORKNewYohn"}, false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, map[string]any{"IncIome": "FIRST_NAMIE", "new yorok": "2019n"}, false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, map[string]any{"Last_Name": "Do", "Age": 35, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Anew", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "Last_Namme": "fruit", "fDOlast_nameEirstName": "NNewYork", "Nehw": "PPnew chINCEOMEOerryyorAgekI"}, false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, map[string]any{"yellow": "color", "yell": "clor", "yellowAnenew": "YorNk"}, false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, map[string]any{"firstName": "Jooohn", "Anew yorAgek": "FNIRSTNAME"}, false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, map[string]any{"last_name": "Doe", "age": 35, "city": "New York", "cit": 35}, true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, map[string]any{"first_name": "John", "Last_Name": "Dooee", "Age": 35, "Income": "tfirst_name", "FIRST_NAME": "Jane", "Incyellowome": "INCOMEJohn", "first_namme": "$50,0last_name00", "Aclor": "INCOMEJLANewYohn"}, false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, map[string]any{"1": "apple", "2": "orange", "3": "cherry", "Income": "chINCEOMEerry", "banana2": "chINCEEOMEerry"}, false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, map[string]any{"LASTNAME": "8PI", "cItY": "2", "IncIome": "yorAgeIncIomek", "Anew yorAgek": "FIRSTNAME", "cIttY": "JooohyorAgeIncIomekn", "IncIocme": "JoDooehhn"}, false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, map[string]any{"first_name": "IncIomNNew", "FIRST_NAME": "OE"}, false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, map[string]any{"LAST_NAME": "oJoh", "AGE": 35, "CITY": "NK", "1": 34, "AE": "new", "QxxTRMjexO": "oJhoh", "TCITY": 34}, false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": "D", "cItY": "new yorAgek", "Income": "$50,000", "IncIome": "FIRST_NAME", "LASTENAME": "Anew yorAgek", "cItcY": "DD"}, false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, map[string]any{"FIRST_NAME": "John", "AGE": 35, "CITY": "NEW YORK", "INCOME": "$50,000", "INCNewT_NAMEPIOME": "NEW"}, false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, map[string]any{"Last_Name": "Dooe", "Age": 35, "city": "chery", "Income": "$50,000", "FIRST_NAME": "Jane", "1": 36, "Incyellowome": "INCOMEJohn", "chINCEOMEerryAge": "$50,00", "chge": "New YorkLAST_NAME", "New York": "new york", "Incomge": "citty", "Last_eName": "AGE"}, false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, map[string]any{"firstName": "yorAgekcoJoDo$$50,000ehageagelorhnJohhn"}, false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, map[string]any{"LASTNAME": "DOE", "cItY": "2", "Income": "$50,000", "IncIome": "FIRST_NAME", "Do": "EDOE"}, false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, map[string]any{"Income": "$50,000"}, false)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, map[string]any{"or$50,00ange": "fruui", "orYoincomerk$50,00ange": "fruuritt"}, false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, map[string]any{"firstName": "JohDOE33", "LASTNAME": "DDOE", "Income": "$50,0000"}, false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, map[string]any{"first_name": "John", "Last_Name": "Doe", "Age": 35, "city": "NewNEWor$50,00ange York", "Income": "$50,000", "FIRST_NAME": "eJane", "Incoome": "oJohn", "Agee": "$50,0oNew YorNk00"}, false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "Income": "$50,000", "FIRST_NAME": 36, "LASTNASME": "oJohn"}, false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, map[string]any{"first_name": "John", "city": "New York", "Income": "$50,000", "1": 36, "Incyellowome": "2$0,000", "cityyorA$0,000geIncIomrek": "JJohn"}, false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, map[string]any{"firstName": "NNew", "LASTNAME": "DDOE", "Income": "$50,0000", "IncIome": "FIRST_NAME"}, false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, map[string]any{"firstName": "John", "LASTNAME": "DOE", "Age": 35, "cItY": "new yorrk", "Income": "$50,000", "CITY": "DOfDOlast_nameEirstNameE", "NEW": "1", "ge": "nNew YorkLAST_NPAMEPIew yorrk"}, false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, map[string]any{"last_name": "new yorrkoe", "age": 36, "city": "New YorNk", "income": "bana", "year": 37}, true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, map[string]any{"first_name": "John", "city": "new yorAgek", "ncome": 35}, true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, map[string]any{"first_name": "John", "last_name": "Doe", "age": 35, "city": "oNew YorNk", "income": "$50,000", "Newage": "2,000", "first_nam": "JohnDOfDOlasNew Yoincomerkt_nameEirstNameE"}, false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, map[string]any{"first_name": "John", "Age": 36, "city": "New York", "Income": "$50,000", "FIRST_NAME": "Jane"}, false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, map[string]any{"first_name": "John", "Age": 36, "city": "new yorAgek", "FIRST_NAME": "33K", "Anenew": "oJohn", "Inme": "oJoJhn", "Yrork": "oJoJhkNewn"}, false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
}
