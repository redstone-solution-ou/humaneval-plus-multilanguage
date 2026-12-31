module Test

open System
open Solution

let check (c: int) (dictionary: Map<string, obj>) (expected: bool) : unit =
    let result = checkDictCase dictionary
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected

let chunk0000 () =
    check 0 (Map.ofList [("p", box ("pineapple")); ("b", box ("banana"))]) true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (Map.ofList [("p", box ("pineapple")); ("A", box ("banana")); ("B", box ("banana"))]) false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (Map.ofList [("p", box ("pineapple")); ("5", box ("banana")); ("a", box ("apple"))]) false
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (Map.ofList [("Name", box ("John")); ("Age", box ("36")); ("City", box ("Houston"))]) false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (Map.ofList [("STATE", box ("NC")); ("ZIP", box ("12345"))]) true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (Map.ofList [("fruit", box ("Orange")); ("taste", box ("Sweet"))]) true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (Map.ofList []) false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("INCOME", box ("$50,000"))]) true
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000"))]) true
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new york")); ("Income", box ("$50,000"))]) false
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("cherry"))]) false
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (Map.ofList [("orange", box ("fruit"))]) true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (Map.ofList [("8", box ("banana"))]) false
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (Map.ofList [("yellow", box ("color"))]) true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (Map.ofList [("2019", box ("year"))]) false
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (Map.ofList [("PI", box (3.14159))]) true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000"))]) false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New York")); ("FIRST_NAME", box ("cherry"))]) false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (Map.ofList [("2019", box ("yeyar"))]) false
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry"))]) false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("NK")); ("INCOME", box ("$50,000"))]) true
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new york")); ("Income", box ("$50,000"))]) false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("INCOME", box ("$50,000")); ("COME", box ("$50,0000"))]) true
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("New York"))]) false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (Map.ofList [("yellow", box ("color")); ("yell", box ("clor"))]) true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (36L))]) false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000"))]) false
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("INCOME", box ("$50,000"))]) true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("New York")); ("$50,000", box ("chrerry")); ("Inconme", box ("bana"))]) false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000")); ("ageage", box ("Dooe"))]) true
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("NK")); ("INCOME", box ("$50,000")); ("1", box (35L))]) false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("LASTNAE", box ("new yorAgeIncIomek"))]) false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("New York"))]) false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000")); ("ageage", box ("Dooe")); ("new yorok", box ("8"))]) true
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LASTENAME", box ("Anew yorAgek"))]) false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New YorNk")); ("income", box ("$50,000"))]) true
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New Yoincomerk")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000"))]) true
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (Map.ofList [("firstName", box ("John")); ("Age", box (35L)); ("Income", box ("$50,000")); ("Incomeyeyar", box ("JoDooehn"))]) false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("8", box ("$0,000"))]) false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (Map.ofList [("firstName", box ("Johageage")); ("Age", box (35L)); ("cItY", box ("new york")); ("Income", box ("$50,000"))]) false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (2.9360614575298136)); ("JohaJgeage", box (3.14159))]) false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00"))]) false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (Map.ofList [("orange", box ("fruuit")); ("or$50,00ange", box ("fruui"))]) true
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (Map.ofList [("first_name", box ("oJohn")); ("Last_Name", box ("Doe")); ("city", box ("New York"))]) false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000"))]) false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (Map.ofList [("firstName", box ("John")); ("Age", box ("bana")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("LASTNAE", box ("new yorAgeIncIomek"))]) false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (Map.ofList [("PI", box (1.7300435058060522))]) true
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("chge", box ("New YorkLAST_NAME")); ("New York", box ("new york"))]) false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOlast_nameE")); ("Age", box (35L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (36L))]) false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New York"))]) false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (Map.ofList [("2019", box ("firstName")); ("YorNk", box ("firstNam$50,0000e")); ("NEW YORK", box ("fDOlast_nameEirstName"))]) false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (Map.ofList [("orange", box ("JoDooehn")); ("Dooe", box ("JoDooehhn"))]) false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000")); ("YORK", box ("$50,00000"))]) true
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgekcolor")); ("Income", box ("$50,000"))]) false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("oNew YorNk")); ("income", box ("$50,000")); ("Newage", box ("2,000"))]) false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("income", box ("$50,000")); ("ageage", box ("Dooe")); ("new yorok", box ("8"))]) true
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("YORK"))]) false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (Map.ofList [("yellow", box ("orange"))]) true
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000")); ("John", box ("year"))]) false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (Map.ofList [("orange", box ("JoDooehn")); ("Dooe", box ("JoDooehhn")); ("LAST_NAME", box ("NK"))]) false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897))]) false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (Map.ofList [("yellow", box ("oDDOErange"))]) true
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE"))]) false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("orange", box ("INCOMEJohn"))]) false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("", box (35L)); ("fruuit", box (34L))]) false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (Map.ofList [("orange", box ("ruuit")); ("or$50,00ange", box ("fruui"))]) true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgekcolor")); ("Income", box ("$50,000")); ("firstN", box ("JohaJgeage")); ("cItAGEY", box ("JJoDooehhnohaJgeage"))]) false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00"))]) false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (2.9360614575298136)); ("JohaJgeage", box (3.14159)); ("PPI", box (2.9360614575298136))]) false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("IP")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit"))]) false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (36L)); ("city", box ("New YorNk")); ("income", box ("bana"))]) true
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124))]) false
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (Map.ofList [("first_name", box ("JIncomeyeyarohn")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000")); ("John", box ("year"))]) false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("INCOME", box ("$50,000")); ("Age", box (35L))]) false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (Map.ofList [("PI", box (1.7300435058060522)); ("new yorrk", box (2.2762868739904514))]) false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (36L)); ("income", box ("bana"))]) true
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (Map.ofList [("Age", box (35L))]) false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("_FIRST_NAME", box ("JNew YorNke")); ("new yorAgeIncIomekIncome", box ("1"))]) false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("I", box (2.7107068449059466))]) false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (Map.ofList [("firstName", box ("Joohn")); ("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (Map.ofList [("orange", box ("fruurit")); ("or$50,00ange", box ("fruui"))]) true
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LASTENAME", box ("Anew yorAgek")); ("IncYorkLASTcity_NAMEPIIome", box ("Anenew yorAgeIncIomekw yorAgek")); ("ageage", box ("cItYnew yorAgek"))]) false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (Map.ofList [("orange", box ("fruurit")); ("or$50,00ange", box ("fruui")); ("orYoincomerk$50,00ange", box ("fruuritt"))]) false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("NNew YorkLASTcity_NAMEPIew York")); ("tfirst_name", box ("JohJIncomeyeyarohnn"))]) false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (Map.ofList [("PI", box (1.9949170779000351))]) true
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRfirstNam$50,0000eST_NAME"))]) false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("1DOE")); ("Age", box ("D")); ("Income", box ("YorkLASTcity_NAMEPI"))]) false
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("DYorNkoe")); ("city", box ("New York")); ("FIRST_NAME", box ("cherry"))]) false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLAST_NALast_NammeMEPI", box (0.8622214662877261))]) false
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (Map.ofList [("firstName", box ("Joohn")); ("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("clor")); ("Age", box ("D")); ("Income", box ("YORK"))]) false
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("NewYork"))]) false
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00"))]) false
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124)); ("NNew YorkLASTcity_NAMEPIew York", box (2.2786871475765835))]) false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("income", box ("$50,000")); ("ageage", box ("Dooe")); ("new yorok", box ("8"))]) true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("New Yk")); ("$50,000", box ("chrerry")); ("Inconme", box ("bana"))]) false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000"))]) false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("I", box (2.9360614575298136)); ("8PI", box (2.2268929884240265)); ("JohJIncomeyeyarohnn", box (1.9949170779000351))]) false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit"))]) false
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("firslast_nametName", box ("cherry"))]) false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry")); ("CITY3", box ("cherr"))]) false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (Map.ofList [("orange", box ("oDDOErange")); ("or$50,00ange", box ("fruui"))]) true
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("$50,000", box ("chrerry")); ("Inconme", box ("bana"))]) false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (Map.ofList [("1", box ("apple")); ("2", box ("orange")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry"))]) false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (Map.ofList [("1", box ("apple")); ("2", box ("orange")); ("3", box ("cherry")); ("Income", box ("chINCEOMEOerry"))]) false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (Map.ofList [("Dooe", box ("fruuritt")); ("LAST_NAAME", box ("JNew YorNkeJoDooehn"))]) false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (Map.ofList [("PI", box (1.7300435058060522)); ("cItIY", box (2.6443947966293897)); ("New YorkLAST_NALast_NammeMEPI", box (0.8622214662877261))]) false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("FIRST_NAME", box ("Jane")); ("AAge", box ("Jcherrohn"))]) false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("Newor$50,00ange York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incoome", box ("oJohn"))]) false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", box ("CITY3"))]) false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("Newor$50,00ange York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incoome", box ("oJohn")); ("", box ("oJoh"))]) false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("DYorNkoe")); ("FIRST_NAME", box ("cherry"))]) false
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.1459305021091426)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124))]) false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE"))]) false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit")); ("fDOlast_nameEirstName", box ("NNewYork"))]) false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("COME", box ("$50,0000")); ("YORK", box ("Anenew")); ("Jcherrohn", box ("chINCEOMEerryAnenew"))]) false
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (Map.ofList [("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit")); ("fDOlast_nameEirstName", box ("NNewYork"))]) false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LAST_NAME", box ("$$50,000"))]) false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New YorNk")); ("income", box ("$50,000")); ("New Yk", box ("$5fruuritt0,000"))]) false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("nenew yorAgeIncIomekw yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("INCOME", box ("$50,000"))]) true
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorrk")); ("CITY", box ("DOfDOlast_nameEirstNameE")); ("CITTY", box (35L))]) false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (Map.ofList [("first_name", box ("John")); ("last_name", box ("yorAgeIncIomek")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000")); ("New Yk", box (34L))]) false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (Map.ofList [("PI", box (1.7300435058060522)); ("new yorrk", box (2.2762868739904514)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897))]) false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("firsnew yorAgektName", box ("new yogrAgek")); ("ccItAGEYItY", box ("new yogrAgekk"))]) false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (Map.ofList [("LAST_NAME", box ("DOE")); ("AGE", box (36L)); ("INCOME", box ("$50,000")); ("Age", box (35L))]) false
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incoome", box ("kNew York"))]) false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek"))]) false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (Map.ofList [("2019", box ("")); ("20new yorrk19", box ("Newor$50,00ange"))]) false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry"))]) false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000")); ("ageage", box ("Inconme"))]) true
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("DYorNkoe")); ("city", box ("New York")); ("FIRST_NAME", box ("cherry")); ("Last_Namme", box ("yeyar"))]) false
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (2.9360614575298136)); ("JohaJgeage", box (3.14159)); ("IIPI", box (1.690316164828218))]) false
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (Map.ofList [("firstName", box ("Joohn")); ("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (Map.ofList [("firstName", box ("John")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000"))]) false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Newor$50,00ange", box ("NNewYork"))]) false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$0,000")); ("FIRST_NAME", box ("Jane")); ("1", box (37L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek"))]) false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (Map.ofList [("yellow", box ("oraNewnge"))]) true
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$0,000")); ("FIRST_NAME", box ("Jane")); ("1", box (37L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("IncIncYorkLASJanelowome", box ("New"))]) false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new york"))]) false
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("NewNEWor$50,00ange York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incoome", box ("oJohn")); ("Agee", box ("$50,0oNew YorNk00"))]) false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (Map.ofList [("firstName", box ("hJohn")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("8", box ("$0,000"))]) false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("INCOME", box ("$50,000")); ("IfDOlast_nameEirstNameNCOME", box (35L))]) false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (Map.ofList [("LAST_NAME", box ("oJoh")); ("AGE", box (35L)); ("CITY", box ("NK")); ("INCOME", box ("$50,000")); ("1", box (35L))]) false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (Map.ofList [("or$50,00ange", box ("fruui"))]) true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000"))]) true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("Anenew", box ("INCOMEJJohn"))]) false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("firsnew yorAgektName", box ("new yorAgeIncIomekIncome"))]) false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (Map.ofList [("PI", box (1.7300435058060522)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897))]) false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("INCOME", box ("$50,000")); ("new yorAgek", box ("DOYorkLAST_NAMEPI"))]) false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (Map.ofList [("yelelow", box ("CyellOME")); ("yelew", box ("New YorkLAST_NAMEPI"))]) true
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("IncIome", box ("FIRfirstNam$50,0000eST_NAME")); ("InceIome", box ("Last_Namme"))]) false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (Map.ofList [("Dooe", box ("fruuritt")); ("LAST_NAAME", box ("JNew YorNkeJoDooehn")); ("Age", box ("ffruuritt"))]) false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("_FIRST_NAME", box ("JNew YorNke")); ("new yorAgeIncIomekIncome", box ("1"))]) false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (Map.ofList [("PI", box (1.7300435058060522)); ("new yorrk", box (2.2762868739904514)); ("new yrk", box (1.6108425454874835))]) false
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("DDOEIncome", box ("$50,00"))]) false
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (Map.ofList [("yelelow", box ("CyellOME")); ("yelew", box ("NewT_NAMEPI"))]) true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("firsnew yorAgektName", box ("new yorAgeIncIomekIncome")); ("citty", box ("Jon"))]) false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("NewY York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incom2019e", box ("Joh2,000n"))]) false
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (Map.ofList [("3", box ("cherry")); ("$50,000", box ("chrerry"))]) false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("YorNk00")); ("CITY", box ("Doe")); ("yogrAgekk", box ("Do$$50,000e"))]) false
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (36L))]) false
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124)); ("New YorkLAST_NPAMEPI", box (1.3462361524091344))]) false
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn")); ("first_namme", box ("$50,0last_name00"))]) false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (Map.ofList [("PI", box (1.7300435058060522)); ("cItIY", box (2.6443947966293897)); ("New YorkLAST_NALast_NammeMEPI", box (0.17904925194593924))]) false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (Map.ofList [("FIRST_NAME", box ("2019n")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000"))]) true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (Map.ofList [("last_name", box ("Doe")); ("income", box ("$50,000"))]) true
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("firsnew yorAgektName", box ("new yogrAgek")); ("ccItAGEYItY", box ("new yogrAgekk"))]) false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("ageage", box ("Inconme"))]) true
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (Map.ofList [("Age", box (35L)); ("cItY", box ("new york")); ("Income", box ("$50,000"))]) false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yrk"))]) false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$500,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (Map.ofList [("LAST_NAME", box ("oJoh")); ("AGE", box (35L)); ("CITY", box ("NK")); ("1", box (35L)); ("AE", box ("new"))]) false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME")); ("year", box ("first_name"))]) false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("Do", box ("EDOE"))]) false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (Map.ofList [("firstName", box ("Joohn")); ("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("Jon", box ("Joohnn"))]) false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (Map.ofList [("firstName", box ("Joohn")); ("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LANewY YorkSTNAME", box ("OE"))]) false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Income", box ("$50,0000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("firsnew")); ("firstsName", box ("YoincomerkD"))]) false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE")); ("NEW", box ("1"))]) false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("LASTNAE", box ("new yorAgeIncIomek"))]) false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgekcolor")); ("yorok", box ("Jooohn"))]) false
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$500,000")); ("IncIome", box ("FIRST_NAME")); ("Incomeyeyar", box ("AAge"))]) false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (Map.ofList [("firstName", box ("John")); ("Age", box ("bana")); ("cItY", box ("new yorAgek")); ("Income", box ("$00")); ("LASTNAE", box ("new yorAgeIncIomek")); ("Inc", box ("JNew"))]) false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box (36L))]) false
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (Map.ofList [("FIRST_NAME", box ("John")); ("COME", box ("$50,0000")); ("John", box ("year")); ("yorrk19", box ("yellow")); ("income", box ("yelelow"))]) false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("I", box (2.7107068449059466)); ("CyellOME", box (1.6243371737850312))]) false
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (Map.ofList [("Dooe", box ("JoDooehhn"))]) false
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LASTENAME", box ("Anew yorAgek")); ("cItcY", box ("DD"))]) false
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("nenew yorAgeIncIomekw yorAgek")); ("Income", box ("$50,000NNewYork")); ("IncIome", box ("FIRST_NAME")); ("eAge", box ("Yoincomerk"))]) false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (Map.ofList [("first_name", box ("oJohn")); ("Last_Name", box ("DLAST_NAJohnMEe")); ("city", box ("New York"))]) false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (Map.ofList [("LAST_NAME", box ("oJoh")); ("AGE", box (35L)); ("CITY", box ("NK")); ("1", box (34L)); ("AE", box ("new"))]) false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50eAge,000")); ("IncIome", box ("Anenew yorAgeIncIomekw yorAgek")); ("Do", box ("EDOE"))]) false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (Map.ofList [("PI", box (1.8117899160754405))]) true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (Map.ofList [("2019", box ("firstName")); ("YorNk", box ("firstNe")); ("NEW YORK", box ("fDOlast_nameEirstName"))]) false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("I", box (2.7107068449059466)); ("CyellOME", box (1.6243371737850312))]) false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (Map.ofList [("PI", box (2.7107068449059466))]) true
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit")); ("citiy", box ("8PI"))]) false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000")); ("YORK", box ("$50,00000")); ("FIRFIRSTNAMEAME", box ("$ryorLast_Namerk50,00000"))]) true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (Map.ofList [("LASTNAME", box ("DOcitiyE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000"))]) false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DODE")); ("Age", box ("D")); ("cItY", box ("new york"))]) false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("CITY", box ("Doe")); ("yogrAgekk", box ("Do$$50,000e")); ("Last_eName", box ("JanLast_Namee")); ("cItIY", box ("JafirstsNamee"))]) false
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (Map.ofList [("PI", box (2.2762868739904514))]) true
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (1.6108425454874835)); ("JohaJgeage", box (3.14159)); ("PPI", box (2.9360614575298136))]) false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (Map.ofList [("firstName", box ("John")); ("Age", box ("D")); ("Income", box ("KYORK"))]) false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (Map.ofList [("first_name", box ("IncIomNNew")); ("Last_Name", box ("DYorNkoe")); ("city", box ("New York")); ("FIRST_NAME", box ("OE"))]) false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (Map.ofList [("firstName", box ("hJoohhn")); ("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("IncIomme", box ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (Map.ofList [("firstName", box ("JoDo$$50,000ehageage")); ("Age", box (35L)); ("cItY", box ("new york")); ("Income", box ("$50,000"))]) false
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New York")); ("Income", box ("$hJoohhn50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (Map.ofList [("3", box ("cherrfirstNy")); ("$50,000", box ("chrerry"))]) false
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (Map.ofList [("firstName", box ("Johhn")); ("LASTNAME", box ("DOE")); ("Age", box ("D"))]) false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", box ("CITY3")); ("fruuit", box ("2,000")); ("hJoohhn", box ("Johhn"))]) false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (Map.ofList [("firstName", box ("hJon")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("IP", box (36L))]) false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (Map.ofList [("firstName", box ("John")); ("Age", box ("IPI")); ("cItY", box ("$50,,000")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("firsnew yorAgektName", box ("new yogrAgek")); ("ccItAGEYItY", box ("new yogrAgekk"))]) false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (Map.ofList [("firstName", box ("Johhn")); ("Age", box ("D"))]) false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (Map.ofList [("2", box ("banana")); ("3", box ("first_name")); ("2$0,000", box ("chery"))]) false
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("firslast_nametName", box ("cherry"))]) false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOlast_nameE")); ("Age", box (35L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (37L))]) false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("Joohn", box ("DcItYnewOE"))]) false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (Map.ofList [("LASTNAME", box ("JNew YorNkeJoDooehn")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$500,000")); ("IncIome", box ("FIRST_NAME")); ("Incomeyeyar", box ("AAge"))]) false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("I")); ("cItY", box ("2")); ("InceIome", box ("Last_Namme"))]) false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (Map.ofList [("first_name", box ("oJohn")); ("Last_Name", box ("DLAST_NAJohnMEe"))]) false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (Map.ofList [("first_name", box ("IncIomNNew")); ("city", box ("New York")); ("FIRST_NAME", box ("OE"))]) false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (Map.ofList [("firstName", box ("John")); ("Age", box ("D")); ("Income", box ("firsnew"))]) false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOlast_nameOE")); ("Age", box (35L)); ("cItY", box ("new yochrrerryrok")); ("Income", box ("$50,000")); ("cItIY", box (37L))]) false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (Map.ofList [("PI", box (2.2762868739904514)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897))]) false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (Map.ofList [("firstName", box ("Johon")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek"))]) false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (Map.ofList [("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("cItAgee", box ("DOEnew yorAgeIncIomekIncome"))]) false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DODE")); ("cItY", box ("new york"))]) false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("FIRST_NAME", box ("Jane")); ("CITY", box ("Doe")); ("yogrAgekk", box ("Do$$50,000e")); ("Last_eName", box ("JanLast_Namee")); ("cItIY", box ("JafirstsNamee"))]) false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("1DOE")); ("Age", box ("D")); ("Income", box ("YorkLASTcity_NAMEPI")); ("AoraNewngege", box ("JNew YorkLAST_NAMEPIohn"))]) false
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("FIRSTNAME")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("DIncIome")); ("cItY", box ("FIRSTNAME")); ("Income", box ("$5DcItYnewOE0")); ("IencIome", box ("FINew YorkLAST_NALast_NammeMEPIRSTNAME"))]) false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("$50,,000", box ("0$50,000"))]) false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("LASTNAE", box ("new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek")); ("IncomNew YorkLAST_NAMEe", box ("new yorA$0,000geIncIomrek"))]) false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("Anew yorAgek", box ("FIRSTNNAME"))]) false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (Map.ofList [("Age", box (35L)); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (Map.ofList [("firstName", box ("Johnew yorAgekhn")); ("Age", box ("D"))]) false
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("D")); ("Age", box ("D")); ("Income", box ("YORK"))]) false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("DYorNkoe")); ("FIRST_NAME", box ("cherry")); ("Income", box ("cyherry"))]) false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("IncIome", box ("FIRfirstNam$50,0000eST_NAME"))]) false
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("nenew yorAgeIncIomekw 2$0,000yorAgek")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box (36L)); ("cItAGEY", box (36L))]) false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("YORK", box ("$50,00000"))]) true
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (Map.ofList [("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (36L)); ("city", box ("New YorNk")); ("income", box ("bana")); ("year", box (37L))]) true
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (Map.ofList [("33.803989620075356", box ("D")); ("20.960571956786623", box ("I")); ("-98.15414377148647", box ("DOYorkLAST_NAMEPI")); ("0.8622214662877261", box ("Zxdvjbw")); ("-48.45477875780888", box ("yorAgeIncIomek")); ("2.6189164796316335", box ("CqvytR")); ("2.1459305021091426", box ("JafirstsNamee")); ("-21.558299894752437", box ("DOE")); ("28.79129205112295", box ("BEIHSKizc")); ("1.690316164828218", box ("FXwMCxaHo"))]) false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("color")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("", box (35L)); ("fruuit", box (34L))]) false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("1chery", box ("$50,1DOE000"))]) false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (Map.ofList [("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("new yorok", box ("2019n"))]) false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (Map.ofList [("firstName", box ("hJon")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("8", box (36L)); ("IP", box (36L))]) false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (Map.ofList [("PI", box (2.9360614575298136)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897)); ("new ryorLast$50,000NNewYork_Namerk", box (1.7300435058060522))]) false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("FIRST_NAME", box (36L)); ("cItAGEY", box (36L)); ("ageage", box (36L))]) false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (Map.ofList [("orange", box ("JoDooehn")); ("LAST_NAME", box ("NK"))]) false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (Map.ofList [("first_name", box ("Jonew yorAgekcolorhn")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("Incoome", box ("kNew York"))]) false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (Map.ofList [("LAST_NAME", box ("oJoh")); ("CITY", box ("NK")); ("1", box (35L))]) false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("IncI$50,0000ome", box ("222"))]) false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("DOE")); ("cItY", box ("city")); ("IncIome", box ("FIRST_NAME")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("IncIome", box ("FIRfirstNam$500,0000eST_NAME"))]) false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (36L)); ("city", box ("New YorNk")); ("income", box ("bana")); ("year", box (38L))]) true
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe"))]) false
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,,000"))]) false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$50,000")); ("ageage", box ("Dooe")); ("new yorok", box ("8")); ("Last_Name", box ("chge"))]) false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("I", box ("yorAgeIncIomekw"))]) false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (Map.ofList [("LAST_NAME", box ("DOE")); ("INCOME", box ("$50,000")); ("Age", box (37L))]) false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (Map.ofList [("city", box ("N8ew York")); ("FIRST_NAME", box ("OE"))]) false
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$5Yoincomerkt_nameEirstNameEcIomek0,000")); ("ageage", box ("Inconme"))]) true
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("NewYork")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("color")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("", box (34L)); ("fruuit", box (34L))]) false
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("nJane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("cItAGEY")); ("LASTENAME", box ("Anew yorAgek"))]) false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("hJohn")); ("22", box ("Johhn"))]) false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,,000")); ("FIRST_NAME", box ("Jane")); ("Anenew", box ("oJohn"))]) false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (Map.ofList [("firstName", box ("JohaInconmege")); ("Age", box (35L)); ("cItY", box ("new york")); ("Incom", box ("Yoincomerkt_nameEirstNameEcIomek"))]) false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (Map.ofList [("firstName", box ("John")); ("Age", box ("D")); ("Income", box ("YORK")); ("Aege", box ("nenew yorAgeIncIomekw yorAgek"))]) false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (Map.ofList [("PI", box (2.9360614575298136)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897)); ("new ryorLast$50,000NNewYork_Namerk", box (1.7300435058060522)); ("IPI", box (1.9949170779000351))]) false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Dooe", box ("firstNam$50,0000e"))]) false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (Map.ofList [("3", box ("cherry")); ("Income", box ("New York")); ("33", box ("8PI"))]) false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (Map.ofList [("firstName", box ("Jhohn")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgekcolor")); ("firstN", box ("JohaJgeage")); ("cItAGEY", box ("JJoDooehhnohaJgeage"))]) false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("clor")); ("Age", box ("D")); ("Income", box ("YORK")); ("year", box ("Johnew yorAgekhn"))]) false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE"))]) false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("income", box ("$50,000")); ("new yorok", box ("8")); ("DOcitiyE", box (35L))]) false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (Map.ofList [("Age", box (35L)); ("FIRST_NAME", box ("yorAgeIncIomekw")); ("yorok", box ("yyorAgeIncIomekw"))]) false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("chery")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("chge", box ("New YorkLAST_NAME")); ("New York", box ("new york")); ("Incomge", box ("citty")); ("Last_eName", box ("AGE"))]) false
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$0,000")); ("FIRST_NAME", box ("Jane")); ("1", box (37L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("IncIncYorkLASJanelowome", box ("New")); ("first_rname", box ("Nehw YoJohageagek")); ("FIRS222T_NAME", box ("INCOMEJNohn"))]) false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (Map.ofList [("city", box ("N8ew York")); ("FIRST_NAME", box ("OE")); ("citty", box ("ONKE"))]) false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box (36L)); ("cItAGEY", box (36L)); ("firrstName", box ("chINCEOMEerryAnenew"))]) false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (Map.ofList [("3", box ("cherrfirstNy")); ("$50,000", box ("chrerry")); ("$50,00NewNEWor$50,00ange0", box ("age"))]) false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (Map.ofList [("PI", box (2.9360614575298136)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897)); ("new ryorLast$50,000NNewYork_Namerk", box (1.7300435058060522)); ("IPI", box (1.9949170779000351)); ("firstNe", box (3.14159))]) false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Incyelllowome", box ("$5YorNke0,000"))]) false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry")); ("or$50,00ange", box ("bananAGEa"))]) false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn")); ("FIRSMT_NAME", box ("Jan2,000e"))]) false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (Map.ofList [("Dooe", box ("fruuritt")); ("Age", box ("ffruuritt")); ("Anew yorrk", box ("1"))]) false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (Map.ofList [("orange", box ("Jon")); ("or$50,00ange", box ("fruui"))]) true
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("YORKNewY York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incom2019e", box ("Joh2,000n"))]) false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("Johhn"))]) false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new chINCEOMEOerryyorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (Map.ofList [("FIRST_NAME", box ("Jane")); ("AAge", box ("Jcherrohn"))]) false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("city", box ("NK")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00"))]) false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("INCOME")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE")); ("NEW", box ("1"))]) false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit")); ("citiy", box ("8PI")); ("FIRSTNAME", box (38L))]) false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (Map.ofList [("Age", box (35L)); ("Income", box ("$50,000"))]) false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (2.9360614575298136)); ("PPI", box (2.9360614575298136))]) false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("COME", box ("$50,0000")); ("YORK", box ("Anenew")); ("Jcherrohn", box ("chINCEOMEerryAnenew")); ("chrerry", box ("Anennew"))]) false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (Map.ofList [("1", box ("apple")); ("2", box ("banana")); ("3", box ("Johhn")); ("Jonew yorAgekcolorhn", box ("JohaInconmege"))]) false
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (Map.ofList [("firstName", box ("Jhohn")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("YorNk")); ("cItAGEY", box ("JJoDooehhZxdvjbwnohaJgeage"))]) false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yyork")); ("fcityirstName", box ("nAgeeew york"))]) false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("FIRST_NAME", box (36L)); ("LASTE", box ("cItY"))]) false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (Map.ofList [("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("LASTNAMTE", box ("Jonohn")); ("N8ew York", box ("Jocyherrynohn"))]) false
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (Map.ofList [("first_name", box ("IncIomNNew")); ("Last_Name", box ("DYorNkoe")); ("FIRST_NAME", box ("OE"))]) false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("nenew yorAgeIncIomekw yorAgek")); ("IncIome", box ("FIRST_NAME")); ("eAge", box ("$50,000NNewYorkYoincomerk")); ("AJan2,000ege", box ("DD"))]) false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("Income", box ("$50,,000"))]) false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D22")); ("cItY", box ("nenew yorAgeIncIomekw yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("IncIom", box ("FINew YorkLAST_NALast_NammeMEPIRSTNAME"))]) false
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("I2")); ("cItY", box ("2")); ("InceIome", box ("Last_Namme"))]) false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("LASTN", box ("DD"))]) false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (Map.ofList [("2", box ("banana")); ("2$0,000", box ("chery"))]) false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (Map.ofList [("Age", box (35L)); ("city", box ("New York")); ("FIRST_NAME", box ("nJane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", box ("yorAgek"))]) false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D"))]) false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("Do", box ("EDOE")); ("cItYJocyherrynohn", box ("Joohn"))]) false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("ONKE")); ("Income", box ("$50,000"))]) false
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME")); ("cIttY", box ("JooohyorAgeIncIomekn"))]) false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2"))]) false
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("city", box ("new chINCEOMEOerryyorAgek")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (Map.ofList [("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME")); ("cIttY", box ("JooohyorAgeIncIomekn"))]) false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (37L)); ("city", box ("New YorNk")); ("income", box ("bana"))]) true
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("Ag", box ("new y"))]) false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("Last_e", box ("Yoincomerk"))]) false
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (Map.ofList [("Last_Name", box ("DYorNkoe")); ("FIRST_NAME", box ("cherry")); ("Income", box ("cyherry"))]) false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124)); ("New YorkLAST_NPAMEPI", box (1.3462361524091344)); ("$$50,000", box (2.79480680351591))]) false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (Map.ofList [("city", box ("New York")); ("FIRST_NAME", box ("nJane")); ("1", box (38L)); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (Map.ofList [("LAST_NAME", box ("oJoh")); ("CITY", box ("Anew yorrk")); ("1", box (35L))]) false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new yorrk")); ("CITY", box ("DOfDOlast_nameEirstNameE"))]) false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (Map.ofList [("LASTNAME", box ("DOE")); ("IncIome", box ("FIRST_NAMIE")); ("new yorok", box ("2019n"))]) false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("IncIome", box ("Anenew yorAgeIncIomekw yorAgek")); ("Do", box ("EDOE"))]) false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("IncomJohhne", box ("DEOE"))]) false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (36L)); ("2", box ("Yk")); ("cItIYY", box (35L))]) false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (Map.ofList [("FIRST_NAME", box ("2019n")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("COME", box ("$50,0000")); ("LASTNAECOME", box (37L))]) true
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorok")); ("Income", box ("$50,000")); ("cItIY", box (36L)); ("2", box ("Yk")); ("cItIYY", box (35L)); ("cItIYYnew ryorrk", box ("Yk2,000"))]) false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D22")); ("cItY", box ("nenew yorAgeIncIomekw yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("CyellOMEcItY", box ("chge")); ("cIctY", box ("DOE33"))]) false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New Yrork")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("AoraNewngegeNew York")); ("income", box ("$5Yoincomerkt_nameEirstNameEcIomek0,000")); ("ageage", box ("Inconme")); ("LASTENAMEage", box ("$5Yoincomerkt_nameEirsttNameEcIomek0,000"))]) false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("1chery", box ("$50,1DOE000")); ("DOEnew yorAgeIncIomekIncome", box ("ONKE"))]) false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (Map.ofList [("2", box ("banana")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry")); ("Incomge", box ("new yorAgeIncIomek"))]) false
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("cityyorA$0,000geIncIomrek", box ("JJohn"))]) false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (Map.ofList [("Age", box ("IPI")); ("IncIome", box ("FIRfirstNam$500,0000eST_NAME"))]) false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (Map.ofList [("firstName", box ("JohnoNew YorNk")); ("LASTNAME", box ("DDOE")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("DIncome", box ("YorkLASTcity_NAMEPIew"))]) false
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (Map.ofList [("LASTNAME", box ("DOE")); ("IncIome", box ("FIRST_NAME")); ("cItAgee", box ("DOEnew yorAgeIncIomekIncome"))]) false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOlast_nameOE")); ("Age", box (35L)); ("cItY", box ("new yochrrerryrok")); ("cItIY", box (37L))]) false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("Income", box ("$50,,000"))]) false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 (Map.ofList [("PI", box (3.14159)); ("Johageage", box (2.9360614575298136)); ("JohaJgeage", box (3.14159))]) false
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (Map.ofList [("firstName", box ("Johhn"))]) false
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("DDOEIncome", box ("$50,00"))]) false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new chINCEOMEOerryyorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Jonew", box ("new chINCEOMEOeoDDOErangerryyorAgek"))]) false
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jacityne")); ("Incyellowome", box ("INCOMEJohn"))]) false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (Map.ofList [("firstName", box ("Johnbana")); ("Age", box ("D")); ("Income", box ("KYORK"))]) false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("DDOEIncome", box ("$50,00")); ("citcy", box ("$50,00New YorkLAST_NALast_NammeMEPI0"))]) false
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (Map.ofList [("first_name", box ("Yk2,000")); ("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("0$50,00")); ("Last_Namme", box ("fruit")); ("citiy", box ("8PI"))]) false
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (1.2679847915686973)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124))]) false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (Map.ofList [("Last_Name", box ("Doe")); ("Age", box (36L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("Incoome", box ("kNew York")); ("AAge", box ("cIttY"))]) false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (Map.ofList [("orange", box ("JoDooehn")); ("okNewrange", box ("INCOMEJJohn")); ("orangae", box ("YorkLAST_NALast_NammeMEPI0JoDooehn"))]) false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,$00")); ("Last_Namme", box ("fruit"))]) false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("2")); ("yogrAgek", box ("YorkSTNAME"))]) false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (Map.ofList [("first_name", box ("IncIomNNew")); ("Last_Name", box ("DYorNkoe")); ("city", box ("NewCyellOME York")); ("FIRST_NAME", box ("ODOlast_nameOEE"))]) false
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("New York")); ("FIRST_NAME", box ("cherry")); ("ryorrk", box ("Jnohn"))]) false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("yorAgeIncIomekw")); ("Income", box ("$500,000")); ("IncIome", box ("FIRST_NAME")); ("Incomeyeyar", box ("AAge"))]) false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("income", box ("$5Yoincomerkt_namAneneweEirstNameEcIomek0,000")); ("ageage", box ("Inconme"))]) true
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("Last_e", box ("Yoincomerk"))]) false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("new yorAgek")); ("Income", box ("$5Yoincomerkt_nameEirstNameEcIomek0,000")); ("FIRST_NAME", box ("Jane")); ("Dooe", box ("firstNam$50,0000e"))]) false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (Map.ofList [("$50,000", box ("chrerry")); ("Inconme", box ("bana"))]) false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("DDOEIncome", box ("$50,00")); ("citty", box (38L))]) false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (Map.ofList [("2", box ("banana")); ("3", box ("cherry"))]) false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("IencIome")); ("Income", box ("$50,00FIRSTNNAME0")); ("CITY", box ("DOfDOlast_nameEirstNambananAGEaeE"))]) false
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("new yorrk", box ("8"))]) false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (Map.ofList [("2", box ("banana")); ("2$0,000", box ("chery")); ("orYoincomerk$50,00ange", box ("yochrrerryrok"))]) false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (Map.ofList [("PI", box (2.9360614575298136)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box ((-21.558299894752437))); ("new ryorLast$50,000NNewYork_Namerk", box (1.7300435058060522)); ("IPI", box (1.9949170779000351))]) false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000"))]) false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box (36L)); ("cItAGEY", box (36L)); ("firrstName", box ("w"))]) false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("city", box ("NNew YorkLASTcity_NAMEPIew York")); ("tfirst_name", box ("2JohJIncomeyeyarohnn")); ("Last_Naeme", box ("DoYorke"))]) false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (Map.ofList [("firstName", box ("yorAgekcolorhnJohhn"))]) false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("Last_eName", box ("JanLast_Namee")); ("cItIY", box ("JafirstsNamee"))]) false
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (Map.ofList [("firstName", box ("hJon")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("8", box (36L)); ("IP", box (36L))]) false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (Map.ofList [("firstName", box ("Jooohn")); ("LASTNAME", box ("YorNke")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME"))]) false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("I", box (2.496132463875833)); ("CyellOME", box (1.6243371737850312))]) false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (Map.ofList [("1", box ("aple")); ("2", box ("banana")); ("Income", box ("chINCEOMEerry")); ("CITY3", box ("cherr"))]) false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (Map.ofList [("orange", box ("fruurit")); ("or$50,00ange", box ("fruui")); ("orYoincomerk$50,00ange", box ("fruYoincomerkuritt"))]) false
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("cItAGEY"))]) false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("I", box (1.4713856995958976)); ("CyellOME", box (1.6243371737850312))]) false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (Map.ofList [("PI", box (1.7300435058060522)); ("cItIY", box (2.6443947966293897)); ("New YorkLAST_NALast_NammeMEPI", box (0.17904925194593924)); ("New YorkLALASTENAMEageST_NALast_NammeMEPI", box (2.2786871475765835))]) false
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("YORK", box ("$50,00000"))]) true
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("OE")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("YORK", box ("$50,00000")); ("FIRFIRSTNAMEAME", box ("$ryorLast_Namerk50,00000"))]) true
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (Map.ofList [("orange", box ("JoDooehn"))]) true
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (Map.ofList [("firstName", box ("John")); ("Age", box ("0$50,00")); ("Income", box ("YORK")); ("Aege", box ("nenew yorAgeIncIomekw yorAgek"))]) false
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (Map.ofList [("3", box ("cherry")); ("Income", box ("chINCEOMEerry")); ("Inncome", box ("chINCffruurittEOMEerry"))]) false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (Map.ofList [("firstName", box ("John")); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (Map.ofList [("LASTNAME", box ("YorNke")); ("cItY", box ("2")); ("IncIome", box ("FIRST_NAME")); ("IncI$50,0000ome", box ("222"))]) false
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (Map.ofList [("PI", box (0.9299554777703931)); ("cItIY", box (2.6443947966293897)); ("New YorkLAST_NALast_NammeMEPI", box (0.17904925194593924)); ("New YorkLALASTENAMEageST_NALast_NammeMEPI", box (2.2786871475765835))]) false
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Income", box ("color")); ("Dooe", box ("firstNam$50,0000e"))]) false
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("Income", box ("$50,,000")); ("Aege", box (35L))]) false
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (Map.ofList [("first_name", box ("Johnn")); ("Last_Name", box ("Doe")); ("Income", box ("color"))]) false
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("DYorNkoe")); ("FIRST_NAME", box ("cherry")); ("Last_Namme", box ("yeyar")); ("LasYorkLAST_NALast_NammeMEPI0t_Namme", box ("yer"))]) false
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (Map.ofList [("-27.654576852346665", box ("uYc")); ("41.671200125445324", box ("orange")); ("12.66919465416403", box ("VNxJOt")); ("-42.16356333079692", box ("new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek")); ("46.77667061964502", box ("Last_Naeme")); ("-29.856800477994057", box ("DIncIome")); ("1.9949170779000351", box ("QxxTRMjexO"))]) false
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("CITY", box ("NEW YcIctYORK")); ("YORK", box ("$50,00000"))]) true
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("firstNfame", box ("new yorAgekcolor"))]) false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 (Map.ofList [("first_name", box ("Jonew yorAgekcolorhn")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("New York")); ("Incoome", box ("kNew York"))]) false
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("oNNew YorNk")); ("income", box ("DD")); ("Newage", box ("2,000"))]) false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("YorNk00")); ("CITY", box ("Doe")); ("yogrAgekk", box ("Do$$50,000e"))]) false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (Map.ofList [("Last_Name", box ("Doe"))]) false
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("IP")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("eAge", box ("FIRSJhohnT_NAME"))]) false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New YorNk")); ("income", box ("$50,000")); ("chINCffruurittEOMEerry", box ("$5Yoincomerkt_nameEirstNameEcIomek0,000"))]) false
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (1.4094949772734846)); ("I", box (2.7107068449059466))]) false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DDOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LASTENAME", box ("Anew yorAgek")); ("IncYorkLASTcity_NAMEPIIome", box ("Anenew yorAgeIncIomekw yorAgek")); ("ageage", box ("cItYnew yorAgek")); ("2019n", box ("IPI")); ("12019n", box ("DJohnew yorAgekhn"))]) false
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$0,000")); ("FIRST_NAME", box ("Jane")); ("1", box (37L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek"))]) false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new chINCEOMEOerryyorAgek")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("chINCEOMEOerryyorAgek")); ("firslast_nametName", box ("cherry")); ("", box ("apple"))]) false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (Map.ofList [("Age", box ("D")); ("cItY", box ("nenew yorAgeIncIomekw 2$0,000yorAgek"))]) false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (Map.ofList [("1", box ("apple")); ("2", box ("tfirst_name")); ("Income", box ("hJohn")); ("22", box ("Johhn"))]) false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("IPI")); ("cItY", box ("new yorAgek")); ("Income", box ("$5Yoincomerkt_nameEirstNameEcIomek0,000")); ("IncIome", box ("FIRST_NAME")); ("firsnew yorAgektName", box ("new yogrAgek")); ("ccItAGEYItY", box ("new yogrAgekk"))]) false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (Map.ofList [("PI", box (1.7300435058060522)); ("New YorkLAST_NAMEPI", box (2.6189164796316335)); ("cItIY", box (2.6443947966293897)); ("New YorkLASTcity_NAMEPI", box (2.3210819853008124)); ("ccItIY", box (2.9039294830493683))]) false
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("CITY", box ("33K")); ("INCOME", box ("$50,000")); ("1", box (35L)); ("INOECOME", box ("$$50,000"))]) false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("INCOMEJNohn")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Newor$50,00ange", box ("NNewYork"))]) false
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (Map.ofList [("FIRST_NAME", box ("John")); ("LAST_NAME", box ("DOE")); ("AGE", box (35L)); ("INCOME", box ("$50,000")); ("LAScItIYYnewT_NAME", box ("cyherry"))]) false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (Map.ofList [("Age", box (35L)); ("FIRST_NAME", box ("Jane")); ("firstNam$50,0000e", box (38L)); ("DOfDOlast_nameEirstNambananAGEaeE", box (35L))]) false
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (Map.ofList [("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00"))]) false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (Map.ofList [("LAST_NAME", box ("oJoh")); ("AGE", box (35L)); ("CITY", box ("NK")); ("1", box (34L)); ("AE", box (""))]) false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (Map.ofList [("first_name", box ("John")); ("city", box ("new yorAgek")); ("Income", box ("$50,,000")); ("ncome", box (35L))]) false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("cItY", box ("new york"))]) false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("222", box ("$york"))]) false
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("JohaJgeage", box (3.14159)); ("PPI", box (2.9360614575298136)); ("PPDDOEI", box (1.8117899160754405))]) false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (Map.ofList [("FIRST_NAME", box ("John")); ("COME", box ("$50,0000")); ("John", box ("year")); ("yorrk19", box ("yellow")); ("income", box ("yelelow")); ("yorrk1", box ("orangae"))]) false
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (Map.ofList [("FIRST_NAME", box ("Jane")); ("AAge", box ("Jchenrrohn"))]) false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("Income", box ("$50,000")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("cityyorA$0,000geIncIomrek", box ("JJohn"))]) false
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (Map.ofList [("firstName", box ("$50,000NNewYorkYoincomerkyorAgekkcolorhnJohhn"))]) false
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (Map.ofList [("PI", box (3.14159)); ("IPI", box (2.6443947966293897)); ("Johageage", box (3.7806371669520606)); ("JohaJgeage", box (3.14159))]) false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (Map.ofList [("3", box ("cheryrfirstNy")); ("$50,000", box ("chrerry")); ("$50,00NewNEWor$50,00ange0", box ("age"))]) false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (Map.ofList [("orange", box ("fruurit")); ("or$50,00ange", box ("fruui")); ("orYoincomerk$50,00ange", box ("fruuritt")); ("or$50,00ang", box ("frageuui"))]) false
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("Newor$50,00ange York")); ("Income", box ("nenew yorAgeIncIomekw 2$0,000yorAgek")); ("FIRST_NAME", box ("Jane")); ("Incoome", box ("oJohn")); ("", box ("oJoh"))]) false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 (Map.ofList [("PI", box (2.2762868739904514)); ("new ryorrk", box (1.7300435058060522)); ("new ryorLast_Namerk", box (2.6443947966293897)); ("new ryYrorkorLast_Namerk", box ((-48.45477875780888)))]) false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (Map.ofList [("FIRST_NAME", box ("Jane")); ("AAge", box ("Jcherrohn")); ("$50,000NNewYorkYoincomerk", box ("IencIome")); ("new yogrAgekk", box ("JcherrocItYJocyherrynohnhn"))]) false
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooee")); ("Age", box (35L)); ("Income", box ("tfirst_name")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn")); ("first_namme", box ("$50,0last_name00"))]) false
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (36L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("IncoDDOErangeome", box ("$550,000"))]) false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 (Map.ofList [("Agee", box (35L))]) false
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (Map.ofList [("2", box ("VNxJOt")); ("Income", box ("New York"))]) false
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (Map.ofList [("firstName", box ("hJohn")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("8", box ("$0,000")); ("LASTNAAME", box ("citcy"))]) false
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("Dooe")); ("FIRST_NAME", box ("Jane")); ("1", box (37L)); ("Incyellowome", box ("INCkNew YorkOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("firsnew yorAgektName", box ("new yorAgeIncIomekIncome")); ("citty", box ("Jon"))]) false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("Last_e", box ("Yoincomerk")); ("Incyellowe", box ("Jancherre"))]) false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (Map.ofList [("3", box ("cherry"))]) false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (Map.ofList [("LASTNAME", box ("DOE")); ("Age", box ("D")); ("IncIome", box ("FIRST_NAME")); ("IncomJohhne", box ("DEOE"))]) false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("Income", box ("$50,000")); ("Ag", box ("new y")); ("firstJohJIncomeyeyarohnnName", box ("JYORKNewYohn"))]) false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (Map.ofList [("AGE", box (36L)); ("INCOME", box ("$50,000")); ("Age", box (35L))]) false
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("city", box ("new yorAgek")); ("FIRST_NAME", box ("33K")); ("Anenew", box ("oJohn")); ("Inme", box ("oJoJhn"))]) false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("firAEst_name", box ("JaJne"))]) false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("city", box ("new yorAgek")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (Map.ofList [("first_name", box ("John")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("YorNk00")); ("CITY", box ("Doe")); ("yogrAgekk", box ("Do$$50,000e")); ("AyorAgek", box (35L))]) false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("IncIncYorkLASTcity_NAMEPIIomelowome", box ("New YoJohageagek")); ("Last_e", box ("Yoincomerk")); ("Incyellowe", box ("JYORKNewYohn"))]) false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (Map.ofList [("IncIome", box ("FIRST_NAMIE")); ("new yorok", box ("2019n"))]) false
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (Map.ofList [("Last_Name", box ("Do")); ("Age", box (35L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Anew")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("Last_Namme", box ("fruit")); ("fDOlast_nameEirstName", box ("NNewYork")); ("Nehw", box ("PPnew chINCEOMEOerryyorAgekI"))]) false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (Map.ofList [("yellow", box ("color")); ("yell", box ("clor")); ("yellowAnenew", box ("YorNk"))]) false
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (Map.ofList [("firstName", box ("Jooohn")); ("Anew yorAgek", box ("FNIRSTNAME"))]) false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (Map.ofList [("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("New York")); ("cit", box (35L))]) true
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Dooee")); ("Age", box (35L)); ("Income", box ("tfirst_name")); ("FIRST_NAME", box ("Jane")); ("Incyellowome", box ("INCOMEJohn")); ("first_namme", box ("$50,0last_name00")); ("Aclor", box ("INCOMEJLANewYohn"))]) false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (Map.ofList [("1", box ("apple")); ("2", box ("orange")); ("3", box ("cherry")); ("Income", box ("chINCEOMEerry")); ("banana2", box ("chINCEEOMEerry"))]) false
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (Map.ofList [("LASTNAME", box ("8PI")); ("cItY", box ("2")); ("IncIome", box ("yorAgeIncIomek")); ("Anew yorAgek", box ("FIRSTNAME")); ("cIttY", box ("JooohyorAgeIncIomekn")); ("IncIocme", box ("JoDooehhn"))]) false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (Map.ofList [("first_name", box ("IncIomNNew")); ("FIRST_NAME", box ("OE"))]) false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (Map.ofList [("LAST_NAME", box ("oJoh")); ("AGE", box (35L)); ("CITY", box ("NK")); ("1", box (34L)); ("AE", box ("new")); ("QxxTRMjexO", box ("oJhoh")); ("TCITY", box (34L))]) false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box ("D")); ("cItY", box ("new yorAgek")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("LASTENAME", box ("Anew yorAgek")); ("cItcY", box ("DD"))]) false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (Map.ofList [("FIRST_NAME", box ("John")); ("AGE", box (35L)); ("CITY", box ("NEW YORK")); ("INCOME", box ("$50,000")); ("INCNewT_NAMEPIOME", box ("NEW"))]) false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (Map.ofList [("Last_Name", box ("Dooe")); ("Age", box (35L)); ("city", box ("chery")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane")); ("1", box (36L)); ("Incyellowome", box ("INCOMEJohn")); ("chINCEOMEerryAge", box ("$50,00")); ("chge", box ("New YorkLAST_NAME")); ("New York", box ("new york")); ("Incomge", box ("citty")); ("Last_eName", box ("AGE"))]) false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (Map.ofList [("firstName", box ("yorAgekcoJoDo$$50,000ehageagelorhnJohhn"))]) false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (Map.ofList [("LASTNAME", box ("DOE")); ("cItY", box ("2")); ("Income", box ("$50,000")); ("IncIome", box ("FIRST_NAME")); ("Do", box ("EDOE"))]) false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (Map.ofList [("Income", box ("$50,000"))]) false
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (Map.ofList [("or$50,00ange", box ("fruui")); ("orYoincomerk$50,00ange", box ("fruuritt"))]) false
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (Map.ofList [("firstName", box ("JohDOE33")); ("LASTNAME", box ("DDOE")); ("Income", box ("$50,0000"))]) false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (Map.ofList [("first_name", box ("John")); ("Last_Name", box ("Doe")); ("Age", box (35L)); ("city", box ("NewNEWor$50,00ange York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("eJane")); ("Incoome", box ("oJohn")); ("Agee", box ("$50,0oNew YorNk00"))]) false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("Income", box ("$50,000")); ("FIRST_NAME", box (36L)); ("LASTNASME", box ("oJohn"))]) false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (Map.ofList [("first_name", box ("John")); ("city", box ("New York")); ("Income", box ("$50,000")); ("1", box (36L)); ("Incyellowome", box ("2$0,000")); ("cityyorA$0,000geIncIomrek", box ("JJohn"))]) false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (Map.ofList [("firstName", box ("NNew")); ("LASTNAME", box ("DDOE")); ("Income", box ("$50,0000")); ("IncIome", box ("FIRST_NAME"))]) false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (Map.ofList [("firstName", box ("John")); ("LASTNAME", box ("DOE")); ("Age", box (35L)); ("cItY", box ("new yorrk")); ("Income", box ("$50,000")); ("CITY", box ("DOfDOlast_nameEirstNameE")); ("NEW", box ("1")); ("ge", box ("nNew YorkLAST_NPAMEPIew yorrk"))]) false
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (Map.ofList [("last_name", box ("new yorrkoe")); ("age", box (36L)); ("city", box ("New YorNk")); ("income", box ("bana")); ("year", box (37L))]) true
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (Map.ofList [("first_name", box ("John")); ("city", box ("new yorAgek")); ("ncome", box (35L))]) true
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (Map.ofList [("first_name", box ("John")); ("last_name", box ("Doe")); ("age", box (35L)); ("city", box ("oNew YorNk")); ("income", box ("$50,000")); ("Newage", box ("2,000")); ("first_nam", box ("JohnDOfDOlasNew Yoincomerkt_nameEirstNameE"))]) false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("city", box ("New York")); ("Income", box ("$50,000")); ("FIRST_NAME", box ("Jane"))]) false
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (Map.ofList [("first_name", box ("John")); ("Age", box (36L)); ("city", box ("new yorAgek")); ("FIRST_NAME", box ("33K")); ("Anenew", box ("oJohn")); ("Inme", box ("oJoJhn")); ("Yrork", box ("oJoJhkNewn"))]) false
    printfn "ok 515 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    printfn "OK"
    0
