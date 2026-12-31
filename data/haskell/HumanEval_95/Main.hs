module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)
import qualified Data.Map.Strict as Map

-- The values of the maps in the cases, which can have mixed types.
data Value
  = StrValue String
  | IntValue Integer
  | DoubleValue Double
  | BoolValue Bool

check :: Int -> Map.Map String Value -> Bool -> IO ()
check c m expected = do
  let result = checkDictCase m
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (Map.fromList [("p", StrValue ("pineapple")), ("b", StrValue ("banana"))]) True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (Map.fromList [("p", StrValue ("pineapple")), ("A", StrValue ("banana")), ("B", StrValue ("banana"))]) False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (Map.fromList [("p", StrValue ("pineapple")), ("5", StrValue ("banana")), ("a", StrValue ("apple"))]) False
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (Map.fromList [("Name", StrValue ("John")), ("Age", StrValue ("36")), ("City", StrValue ("Houston"))]) False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (Map.fromList [("STATE", StrValue ("NC")), ("ZIP", StrValue ("12345"))]) True
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (Map.fromList [("fruit", StrValue ("Orange")), ("taste", StrValue ("Sweet"))]) True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (Map.fromList []) False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("INCOME", StrValue ("$50,000"))]) True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000"))]) True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new york")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("cherry"))]) False
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (Map.fromList [("orange", StrValue ("fruit"))]) True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (Map.fromList [("8", StrValue ("banana"))]) False
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (Map.fromList [("yellow", StrValue ("color"))]) True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (Map.fromList [("2019", StrValue ("year"))]) False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (Map.fromList [("PI", DoubleValue (3.14159))]) True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("cherry"))]) False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (Map.fromList [("2019", StrValue ("yeyar"))]) False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry"))]) False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("INCOME", StrValue ("$50,000"))]) True
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new york")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("INCOME", StrValue ("$50,000")), ("COME", StrValue ("$50,0000"))]) True
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("New York"))]) False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (Map.fromList [("yellow", StrValue ("color")), ("yell", StrValue ("clor"))]) True
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (36))]) False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000"))]) True
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("New York")), ("$50,000", StrValue ("chrerry")), ("Inconme", StrValue ("bana"))]) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Dooe"))]) True
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("INCOME", StrValue ("$50,000")), ("1", IntValue (35))]) False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("LASTNAE", StrValue ("new yorAgeIncIomek"))]) False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("New York"))]) False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Dooe")), ("new yorok", StrValue ("8"))]) True
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTENAME", StrValue ("Anew yorAgek"))]) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New YorNk")), ("income", StrValue ("$50,000"))]) True
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New Yoincomerk")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000"))]) True
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (Map.fromList [("firstName", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("Incomeyeyar", StrValue ("JoDooehn"))]) False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000"))]) False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (Map.fromList [("firstName", StrValue ("Johageage")), ("Age", IntValue (35)), ("cItY", StrValue ("new york")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (2.9360614575298136)), ("JohaJgeage", DoubleValue (3.14159))]) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00"))]) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (Map.fromList [("orange", StrValue ("fruuit")), ("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (Map.fromList [("first_name", StrValue ("oJohn")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York"))]) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("bana")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("LASTNAE", StrValue ("new yorAgeIncIomek"))]) False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (Map.fromList [("PI", DoubleValue (1.7300435058060522))]) True
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("chge", StrValue ("New YorkLAST_NAME")), ("New York", StrValue ("new york"))]) False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOlast_nameE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (36))]) False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York"))]) False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (Map.fromList [("2019", StrValue ("firstName")), ("YorNk", StrValue ("firstNam$50,0000e")), ("NEW YORK", StrValue ("fDOlast_nameEirstName"))]) False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (Map.fromList [("orange", StrValue ("JoDooehn")), ("Dooe", StrValue ("JoDooehhn"))]) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000")), ("YORK", StrValue ("$50,00000"))]) True
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgekcolor")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("oNew YorNk")), ("income", StrValue ("$50,000")), ("Newage", StrValue ("2,000"))]) False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Dooe")), ("new yorok", StrValue ("8"))]) True
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("YORK"))]) False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (Map.fromList [("yellow", StrValue ("orange"))]) True
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000")), ("John", StrValue ("year"))]) False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (Map.fromList [("orange", StrValue ("JoDooehn")), ("Dooe", StrValue ("JoDooehhn")), ("LAST_NAME", StrValue ("NK"))]) False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897))]) False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (Map.fromList [("yellow", StrValue ("oDDOErange"))]) True
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE"))]) False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("orange", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("", IntValue (35)), ("fruuit", IntValue (34))]) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (Map.fromList [("orange", StrValue ("ruuit")), ("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgekcolor")), ("Income", StrValue ("$50,000")), ("firstN", StrValue ("JohaJgeage")), ("cItAGEY", StrValue ("JJoDooehhnohaJgeage"))]) False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00"))]) False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (2.9360614575298136)), ("JohaJgeage", DoubleValue (3.14159)), ("PPI", DoubleValue (2.9360614575298136))]) False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IP")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit"))]) False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (36)), ("city", StrValue ("New YorNk")), ("income", StrValue ("bana"))]) True
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124))]) False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (Map.fromList [("first_name", StrValue ("JIncomeyeyarohn")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000")), ("John", StrValue ("year"))]) False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000")), ("Age", IntValue (35))]) False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("new yorrk", DoubleValue (2.2762868739904514))]) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (36)), ("income", StrValue ("bana"))]) True
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (Map.fromList [("Age", IntValue (35))]) False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("_FIRST_NAME", StrValue ("JNew YorNke")), ("new yorAgeIncIomekIncome", StrValue ("1"))]) False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("I", DoubleValue (2.7107068449059466))]) False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (Map.fromList [("firstName", StrValue ("Joohn")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (Map.fromList [("orange", StrValue ("fruurit")), ("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTENAME", StrValue ("Anew yorAgek")), ("IncYorkLASTcity_NAMEPIIome", StrValue ("Anenew yorAgeIncIomekw yorAgek")), ("ageage", StrValue ("cItYnew yorAgek"))]) False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (Map.fromList [("orange", StrValue ("fruurit")), ("or$50,00ange", StrValue ("fruui")), ("orYoincomerk$50,00ange", StrValue ("fruuritt"))]) False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("NNew YorkLASTcity_NAMEPIew York")), ("tfirst_name", StrValue ("JohJIncomeyeyarohnn"))]) False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 (Map.fromList [("PI", DoubleValue (1.9949170779000351))]) True
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRfirstNam$50,0000eST_NAME"))]) False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("1DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("YorkLASTcity_NAMEPI"))]) False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("DYorNkoe")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("cherry"))]) False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLAST_NALast_NammeMEPI", DoubleValue (0.8622214662877261))]) False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (Map.fromList [("firstName", StrValue ("Joohn")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("clor")), ("Age", StrValue ("D")), ("Income", StrValue ("YORK"))]) False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("NewYork"))]) False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00"))]) False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124)), ("NNew YorkLASTcity_NAMEPIew York", DoubleValue (2.2786871475765835))]) False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Dooe")), ("new yorok", StrValue ("8"))]) True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("New Yk")), ("$50,000", StrValue ("chrerry")), ("Inconme", StrValue ("bana"))]) False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000"))]) False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("I", DoubleValue (2.9360614575298136)), ("8PI", DoubleValue (2.2268929884240265)), ("JohJIncomeyeyarohnn", DoubleValue (1.9949170779000351))]) False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit"))]) False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("firslast_nametName", StrValue ("cherry"))]) False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry")), ("CITY3", StrValue ("cherr"))]) False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (Map.fromList [("orange", StrValue ("oDDOErange")), ("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("$50,000", StrValue ("chrerry")), ("Inconme", StrValue ("bana"))]) False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("orange")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry"))]) False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("orange")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEOerry"))]) False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (Map.fromList [("Dooe", StrValue ("fruuritt")), ("LAST_NAAME", StrValue ("JNew YorNkeJoDooehn"))]) False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLAST_NALast_NammeMEPI", DoubleValue (0.8622214662877261))]) False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("FIRST_NAME", StrValue ("Jane")), ("AAge", StrValue ("Jcherrohn"))]) False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("Newor$50,00ange York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incoome", StrValue ("oJohn"))]) False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", StrValue ("CITY3"))]) False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("Newor$50,00ange York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incoome", StrValue ("oJohn")), ("", StrValue ("oJoh"))]) False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("DYorNkoe")), ("FIRST_NAME", StrValue ("cherry"))]) False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.1459305021091426)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124))]) False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE"))]) False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit")), ("fDOlast_nameEirstName", StrValue ("NNewYork"))]) False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("COME", StrValue ("$50,0000")), ("YORK", StrValue ("Anenew")), ("Jcherrohn", StrValue ("chINCEOMEerryAnenew"))]) False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (Map.fromList [("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit")), ("fDOlast_nameEirstName", StrValue ("NNewYork"))]) False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LAST_NAME", StrValue ("$$50,000"))]) False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New YorNk")), ("income", StrValue ("$50,000")), ("New Yk", StrValue ("$5fruuritt0,000"))]) False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("nenew yorAgeIncIomekw yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000"))]) True
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorrk")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE")), ("CITTY", IntValue (35))]) False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("yorAgeIncIomek")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000")), ("New Yk", IntValue (34))]) False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("new yorrk", DoubleValue (2.2762868739904514)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897))]) False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("firsnew yorAgektName", StrValue ("new yogrAgek")), ("ccItAGEYItY", StrValue ("new yogrAgekk"))]) False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 (Map.fromList [("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (36)), ("INCOME", StrValue ("$50,000")), ("Age", IntValue (35))]) False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incoome", StrValue ("kNew York"))]) False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek"))]) False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (Map.fromList [("2019", StrValue ("")), ("20new yorrk19", StrValue ("Newor$50,00ange"))]) False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry"))]) False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Inconme"))]) True
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("DYorNkoe")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("cherry")), ("Last_Namme", StrValue ("yeyar"))]) False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (2.9360614575298136)), ("JohaJgeage", DoubleValue (3.14159)), ("IIPI", DoubleValue (1.690316164828218))]) False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (Map.fromList [("firstName", StrValue ("Joohn")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (Map.fromList [("firstName", StrValue ("John")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000"))]) False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Newor$50,00ange", StrValue ("NNewYork"))]) False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$0,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (37)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek"))]) False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (Map.fromList [("yellow", StrValue ("oraNewnge"))]) True
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$0,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (37)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("IncIncYorkLASJanelowome", StrValue ("New"))]) False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new york"))]) False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("NewNEWor$50,00ange York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incoome", StrValue ("oJohn")), ("Agee", StrValue ("$50,0oNew YorNk00"))]) False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (Map.fromList [("firstName", StrValue ("hJohn")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000"))]) False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000")), ("IfDOlast_nameEirstNameNCOME", IntValue (35))]) False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("INCOME", StrValue ("$50,000")), ("1", IntValue (35))]) False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (Map.fromList [("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000"))]) True
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("Anenew", StrValue ("INCOMEJJohn"))]) False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("firsnew yorAgektName", StrValue ("new yorAgeIncIomekIncome"))]) False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897))]) False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000")), ("new yorAgek", StrValue ("DOYorkLAST_NAMEPI"))]) False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 (Map.fromList [("yelelow", StrValue ("CyellOME")), ("yelew", StrValue ("New YorkLAST_NAMEPI"))]) True
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRfirstNam$50,0000eST_NAME")), ("InceIome", StrValue ("Last_Namme"))]) False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (Map.fromList [("Dooe", StrValue ("fruuritt")), ("LAST_NAAME", StrValue ("JNew YorNkeJoDooehn")), ("Age", StrValue ("ffruuritt"))]) False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("_FIRST_NAME", StrValue ("JNew YorNke")), ("new yorAgeIncIomekIncome", StrValue ("1"))]) False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("new yorrk", DoubleValue (2.2762868739904514)), ("new yrk", DoubleValue (1.6108425454874835))]) False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("DDOEIncome", StrValue ("$50,00"))]) False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (Map.fromList [("yelelow", StrValue ("CyellOME")), ("yelew", StrValue ("NewT_NAMEPI"))]) True
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("firsnew yorAgektName", StrValue ("new yorAgeIncIomekIncome")), ("citty", StrValue ("Jon"))]) False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("NewY York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incom2019e", StrValue ("Joh2,000n"))]) False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (Map.fromList [("3", StrValue ("cherry")), ("$50,000", StrValue ("chrerry"))]) False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("YorNk00")), ("CITY", StrValue ("Doe")), ("yogrAgekk", StrValue ("Do$$50,000e"))]) False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (36))]) False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124)), ("New YorkLAST_NPAMEPI", DoubleValue (1.3462361524091344))]) False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn")), ("first_namme", StrValue ("$50,0last_name00"))]) False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLAST_NALast_NammeMEPI", DoubleValue (0.17904925194593924))]) False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (Map.fromList [("FIRST_NAME", StrValue ("2019n")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000"))]) True
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (Map.fromList [("last_name", StrValue ("Doe")), ("income", StrValue ("$50,000"))]) True
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("firsnew yorAgektName", StrValue ("new yogrAgek")), ("ccItAGEYItY", StrValue ("new yogrAgekk"))]) False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("ageage", StrValue ("Inconme"))]) True
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (Map.fromList [("Age", IntValue (35)), ("cItY", StrValue ("new york")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yrk"))]) False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$500,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("1", IntValue (35)), ("AE", StrValue ("new"))]) False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME")), ("year", StrValue ("first_name"))]) False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Do", StrValue ("EDOE"))]) False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (Map.fromList [("firstName", StrValue ("Joohn")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("Jon", StrValue ("Joohnn"))]) False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 (Map.fromList [("firstName", StrValue ("Joohn")), ("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LANewY YorkSTNAME", StrValue ("OE"))]) False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Income", StrValue ("$50,0000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("firsnew")), ("firstsName", StrValue ("YoincomerkD"))]) False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE")), ("NEW", StrValue ("1"))]) False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("LASTNAE", StrValue ("new yorAgeIncIomek"))]) False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgekcolor")), ("yorok", StrValue ("Jooohn"))]) False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$500,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Incomeyeyar", StrValue ("AAge"))]) False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("bana")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$00")), ("LASTNAE", StrValue ("new yorAgeIncIomek")), ("Inc", StrValue ("JNew"))]) False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", IntValue (36))]) False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("COME", StrValue ("$50,0000")), ("John", StrValue ("year")), ("yorrk19", StrValue ("yellow")), ("income", StrValue ("yelelow"))]) False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("I", DoubleValue (2.7107068449059466)), ("CyellOME", DoubleValue (1.6243371737850312))]) False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (Map.fromList [("Dooe", StrValue ("JoDooehhn"))]) False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTENAME", StrValue ("Anew yorAgek")), ("cItcY", StrValue ("DD"))]) False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("nenew yorAgeIncIomekw yorAgek")), ("Income", StrValue ("$50,000NNewYork")), ("IncIome", StrValue ("FIRST_NAME")), ("eAge", StrValue ("Yoincomerk"))]) False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (Map.fromList [("first_name", StrValue ("oJohn")), ("Last_Name", StrValue ("DLAST_NAJohnMEe")), ("city", StrValue ("New York"))]) False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("1", IntValue (34)), ("AE", StrValue ("new"))]) False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50eAge,000")), ("IncIome", StrValue ("Anenew yorAgeIncIomekw yorAgek")), ("Do", StrValue ("EDOE"))]) False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 (Map.fromList [("PI", DoubleValue (1.8117899160754405))]) True
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (Map.fromList [("2019", StrValue ("firstName")), ("YorNk", StrValue ("firstNe")), ("NEW YORK", StrValue ("fDOlast_nameEirstName"))]) False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("I", DoubleValue (2.7107068449059466)), ("CyellOME", DoubleValue (1.6243371737850312))]) False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (Map.fromList [("PI", DoubleValue (2.7107068449059466))]) True
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit")), ("citiy", StrValue ("8PI"))]) False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000")), ("YORK", StrValue ("$50,00000")), ("FIRFIRSTNAMEAME", StrValue ("$ryorLast_Namerk50,00000"))]) True
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (Map.fromList [("LASTNAME", StrValue ("DOcitiyE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DODE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new york"))]) False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("CITY", StrValue ("Doe")), ("yogrAgekk", StrValue ("Do$$50,000e")), ("Last_eName", StrValue ("JanLast_Namee")), ("cItIY", StrValue ("JafirstsNamee"))]) False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (Map.fromList [("PI", DoubleValue (2.2762868739904514))]) True
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (1.6108425454874835)), ("JohaJgeage", DoubleValue (3.14159)), ("PPI", DoubleValue (2.9360614575298136))]) False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("D")), ("Income", StrValue ("KYORK"))]) False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 (Map.fromList [("first_name", StrValue ("IncIomNNew")), ("Last_Name", StrValue ("DYorNkoe")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("OE"))]) False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 (Map.fromList [("firstName", StrValue ("hJoohhn")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("IncIomme", StrValue ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (Map.fromList [("firstName", StrValue ("JoDo$$50,000ehageage")), ("Age", IntValue (35)), ("cItY", StrValue ("new york")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York")), ("Income", StrValue ("$hJoohhn50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (Map.fromList [("3", StrValue ("cherrfirstNy")), ("$50,000", StrValue ("chrerry"))]) False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (Map.fromList [("firstName", StrValue ("Johhn")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D"))]) False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", StrValue ("CITY3")), ("fruuit", StrValue ("2,000")), ("hJoohhn", StrValue ("Johhn"))]) False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 (Map.fromList [("firstName", StrValue ("hJon")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("IP", IntValue (36))]) False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("$50,,000")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("firsnew yorAgektName", StrValue ("new yogrAgek")), ("ccItAGEYItY", StrValue ("new yogrAgekk"))]) False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (Map.fromList [("firstName", StrValue ("Johhn")), ("Age", StrValue ("D"))]) False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("first_name")), ("2$0,000", StrValue ("chery"))]) False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("firslast_nametName", StrValue ("cherry"))]) False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOlast_nameE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (37))]) False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Joohn", StrValue ("DcItYnewOE"))]) False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (Map.fromList [("LASTNAME", StrValue ("JNew YorNkeJoDooehn")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$500,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Incomeyeyar", StrValue ("AAge"))]) False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("I")), ("cItY", StrValue ("2")), ("InceIome", StrValue ("Last_Namme"))]) False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (Map.fromList [("first_name", StrValue ("oJohn")), ("Last_Name", StrValue ("DLAST_NAJohnMEe"))]) False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 (Map.fromList [("first_name", StrValue ("IncIomNNew")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("OE"))]) False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("D")), ("Income", StrValue ("firsnew"))]) False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOlast_nameOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yochrrerryrok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (37))]) False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (Map.fromList [("PI", DoubleValue (2.2762868739904514)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897))]) False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (Map.fromList [("firstName", StrValue ("Johon")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek"))]) False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("cItAgee", StrValue ("DOEnew yorAgeIncIomekIncome"))]) False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DODE")), ("cItY", StrValue ("new york"))]) False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("FIRST_NAME", StrValue ("Jane")), ("CITY", StrValue ("Doe")), ("yogrAgekk", StrValue ("Do$$50,000e")), ("Last_eName", StrValue ("JanLast_Namee")), ("cItIY", StrValue ("JafirstsNamee"))]) False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("1DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("YorkLASTcity_NAMEPI")), ("AoraNewngege", StrValue ("JNew YorkLAST_NAMEPIohn"))]) False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("FIRSTNAME")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("DIncIome")), ("cItY", StrValue ("FIRSTNAME")), ("Income", StrValue ("$5DcItYnewOE0")), ("IencIome", StrValue ("FINew YorkLAST_NALast_NammeMEPIRSTNAME"))]) False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("$50,,000", StrValue ("0$50,000"))]) False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("LASTNAE", StrValue ("new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek")), ("IncomNew YorkLAST_NAMEe", StrValue ("new yorA$0,000geIncIomrek"))]) False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("Anew yorAgek", StrValue ("FIRSTNNAME"))]) False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (Map.fromList [("Age", IntValue (35)), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 (Map.fromList [("firstName", StrValue ("Johnew yorAgekhn")), ("Age", StrValue ("D"))]) False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("D")), ("Age", StrValue ("D")), ("Income", StrValue ("YORK"))]) False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("DYorNkoe")), ("FIRST_NAME", StrValue ("cherry")), ("Income", StrValue ("cyherry"))]) False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRfirstNam$50,0000eST_NAME"))]) False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("nenew yorAgeIncIomekw 2$0,000yorAgek")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", IntValue (36)), ("cItAGEY", IntValue (36))]) False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("YORK", StrValue ("$50,00000"))]) True
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (36)), ("city", StrValue ("New YorNk")), ("income", StrValue ("bana")), ("year", IntValue (37))]) True
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (Map.fromList [("33.803989620075356", StrValue ("D")), ("20.960571956786623", StrValue ("I")), ("-98.15414377148647", StrValue ("DOYorkLAST_NAMEPI")), ("0.8622214662877261", StrValue ("Zxdvjbw")), ("-48.45477875780888", StrValue ("yorAgeIncIomek")), ("2.6189164796316335", StrValue ("CqvytR")), ("2.1459305021091426", StrValue ("JafirstsNamee")), ("-21.558299894752437", StrValue ("DOE")), ("28.79129205112295", StrValue ("BEIHSKizc")), ("1.690316164828218", StrValue ("FXwMCxaHo"))]) False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("color")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("", IntValue (35)), ("fruuit", IntValue (34))]) False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("1chery", StrValue ("$50,1DOE000"))]) False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("new yorok", StrValue ("2019n"))]) False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (Map.fromList [("firstName", StrValue ("hJon")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("8", IntValue (36)), ("IP", IntValue (36))]) False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (Map.fromList [("PI", DoubleValue (2.9360614575298136)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897)), ("new ryorLast$50,000NNewYork_Namerk", DoubleValue (1.7300435058060522))]) False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("FIRST_NAME", IntValue (36)), ("cItAGEY", IntValue (36)), ("ageage", IntValue (36))]) False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (Map.fromList [("orange", StrValue ("JoDooehn")), ("LAST_NAME", StrValue ("NK"))]) False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (Map.fromList [("first_name", StrValue ("Jonew yorAgekcolorhn")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("Incoome", StrValue ("kNew York"))]) False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("CITY", StrValue ("NK")), ("1", IntValue (35))]) False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("IncI$50,0000ome", StrValue ("222"))]) False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("city")), ("IncIome", StrValue ("FIRST_NAME")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRfirstNam$500,0000eST_NAME"))]) False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (36)), ("city", StrValue ("New YorNk")), ("income", StrValue ("bana")), ("year", IntValue (38))]) True
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe"))]) False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,,000"))]) False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$50,000")), ("ageage", StrValue ("Dooe")), ("new yorok", StrValue ("8")), ("Last_Name", StrValue ("chge"))]) False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("I", StrValue ("yorAgeIncIomekw"))]) False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (Map.fromList [("LAST_NAME", StrValue ("DOE")), ("INCOME", StrValue ("$50,000")), ("Age", IntValue (37))]) False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (Map.fromList [("city", StrValue ("N8ew York")), ("FIRST_NAME", StrValue ("OE"))]) False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$5Yoincomerkt_nameEirstNameEcIomek0,000")), ("ageage", StrValue ("Inconme"))]) True
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("NewYork")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("color")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("", IntValue (34)), ("fruuit", IntValue (34))]) False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("nJane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("cItAGEY")), ("LASTENAME", StrValue ("Anew yorAgek"))]) False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("hJohn")), ("22", StrValue ("Johhn"))]) False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,,000")), ("FIRST_NAME", StrValue ("Jane")), ("Anenew", StrValue ("oJohn"))]) False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (Map.fromList [("firstName", StrValue ("JohaInconmege")), ("Age", IntValue (35)), ("cItY", StrValue ("new york")), ("Incom", StrValue ("Yoincomerkt_nameEirstNameEcIomek"))]) False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("D")), ("Income", StrValue ("YORK")), ("Aege", StrValue ("nenew yorAgeIncIomekw yorAgek"))]) False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (Map.fromList [("PI", DoubleValue (2.9360614575298136)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897)), ("new ryorLast$50,000NNewYork_Namerk", DoubleValue (1.7300435058060522)), ("IPI", DoubleValue (1.9949170779000351))]) False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Dooe", StrValue ("firstNam$50,0000e"))]) False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (Map.fromList [("3", StrValue ("cherry")), ("Income", StrValue ("New York")), ("33", StrValue ("8PI"))]) False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (Map.fromList [("firstName", StrValue ("Jhohn")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgekcolor")), ("firstN", StrValue ("JohaJgeage")), ("cItAGEY", StrValue ("JJoDooehhnohaJgeage"))]) False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("clor")), ("Age", StrValue ("D")), ("Income", StrValue ("YORK")), ("year", StrValue ("Johnew yorAgekhn"))]) False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE"))]) False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("income", StrValue ("$50,000")), ("new yorok", StrValue ("8")), ("DOcitiyE", IntValue (35))]) False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (Map.fromList [("Age", IntValue (35)), ("FIRST_NAME", StrValue ("yorAgeIncIomekw")), ("yorok", StrValue ("yyorAgeIncIomekw"))]) False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("chery")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("chge", StrValue ("New YorkLAST_NAME")), ("New York", StrValue ("new york")), ("Incomge", StrValue ("citty")), ("Last_eName", StrValue ("AGE"))]) False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$0,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (37)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("IncIncYorkLASJanelowome", StrValue ("New")), ("first_rname", StrValue ("Nehw YoJohageagek")), ("FIRS222T_NAME", StrValue ("INCOMEJNohn"))]) False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (Map.fromList [("city", StrValue ("N8ew York")), ("FIRST_NAME", StrValue ("OE")), ("citty", StrValue ("ONKE"))]) False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", IntValue (36)), ("cItAGEY", IntValue (36)), ("firrstName", StrValue ("chINCEOMEerryAnenew"))]) False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (Map.fromList [("3", StrValue ("cherrfirstNy")), ("$50,000", StrValue ("chrerry")), ("$50,00NewNEWor$50,00ange0", StrValue ("age"))]) False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (Map.fromList [("PI", DoubleValue (2.9360614575298136)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897)), ("new ryorLast$50,000NNewYork_Namerk", DoubleValue (1.7300435058060522)), ("IPI", DoubleValue (1.9949170779000351)), ("firstNe", DoubleValue (3.14159))]) False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Incyelllowome", StrValue ("$5YorNke0,000"))]) False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry")), ("or$50,00ange", StrValue ("bananAGEa"))]) False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn")), ("FIRSMT_NAME", StrValue ("Jan2,000e"))]) False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (Map.fromList [("Dooe", StrValue ("fruuritt")), ("Age", StrValue ("ffruuritt")), ("Anew yorrk", StrValue ("1"))]) False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (Map.fromList [("orange", StrValue ("Jon")), ("or$50,00ange", StrValue ("fruui"))]) True
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("YORKNewY York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incom2019e", StrValue ("Joh2,000n"))]) False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("Johhn"))]) False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new chINCEOMEOerryyorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (Map.fromList [("FIRST_NAME", StrValue ("Jane")), ("AAge", StrValue ("Jcherrohn"))]) False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("city", StrValue ("NK")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00"))]) False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("INCOME")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE")), ("NEW", StrValue ("1"))]) False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit")), ("citiy", StrValue ("8PI")), ("FIRSTNAME", IntValue (38))]) False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (Map.fromList [("Age", IntValue (35)), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (2.9360614575298136)), ("PPI", DoubleValue (2.9360614575298136))]) False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("COME", StrValue ("$50,0000")), ("YORK", StrValue ("Anenew")), ("Jcherrohn", StrValue ("chINCEOMEerryAnenew")), ("chrerry", StrValue ("Anennew"))]) False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("banana")), ("3", StrValue ("Johhn")), ("Jonew yorAgekcolorhn", StrValue ("JohaInconmege"))]) False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (Map.fromList [("firstName", StrValue ("Jhohn")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("YorNk")), ("cItAGEY", StrValue ("JJoDooehhZxdvjbwnohaJgeage"))]) False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yyork")), ("fcityirstName", StrValue ("nAgeeew york"))]) False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("FIRST_NAME", IntValue (36)), ("LASTE", StrValue ("cItY"))]) False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTNAMTE", StrValue ("Jonohn")), ("N8ew York", StrValue ("Jocyherrynohn"))]) False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (Map.fromList [("first_name", StrValue ("IncIomNNew")), ("Last_Name", StrValue ("DYorNkoe")), ("FIRST_NAME", StrValue ("OE"))]) False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("nenew yorAgeIncIomekw yorAgek")), ("IncIome", StrValue ("FIRST_NAME")), ("eAge", StrValue ("$50,000NNewYorkYoincomerk")), ("AJan2,000ege", StrValue ("DD"))]) False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,,000"))]) False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D22")), ("cItY", StrValue ("nenew yorAgeIncIomekw yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("IncIom", StrValue ("FINew YorkLAST_NALast_NammeMEPIRSTNAME"))]) False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("I2")), ("cItY", StrValue ("2")), ("InceIome", StrValue ("Last_Namme"))]) False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("LASTN", StrValue ("DD"))]) False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (Map.fromList [("2", StrValue ("banana")), ("2$0,000", StrValue ("chery"))]) False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (Map.fromList [("Age", IntValue (35)), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("nJane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIomNNew YorkLASTcity_NAMEPIew Yorke", StrValue ("yorAgek"))]) False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D"))]) False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Do", StrValue ("EDOE")), ("cItYJocyherrynohn", StrValue ("Joohn"))]) False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("ONKE")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME")), ("cIttY", StrValue ("JooohyorAgeIncIomekn"))]) False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2"))]) False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("city", StrValue ("new chINCEOMEOerryyorAgek")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (Map.fromList [("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME")), ("cIttY", StrValue ("JooohyorAgeIncIomekn"))]) False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (37)), ("city", StrValue ("New YorNk")), ("income", StrValue ("bana"))]) True
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("Ag", StrValue ("new y"))]) False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("Last_e", StrValue ("Yoincomerk"))]) False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (Map.fromList [("Last_Name", StrValue ("DYorNkoe")), ("FIRST_NAME", StrValue ("cherry")), ("Income", StrValue ("cyherry"))]) False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124)), ("New YorkLAST_NPAMEPI", DoubleValue (1.3462361524091344)), ("$$50,000", DoubleValue (2.79480680351591))]) False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (Map.fromList [("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("nJane")), ("1", IntValue (38)), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("CITY", StrValue ("Anew yorrk")), ("1", IntValue (35))]) False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new yorrk")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE"))]) False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("IncIome", StrValue ("FIRST_NAMIE")), ("new yorok", StrValue ("2019n"))]) False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("IncIome", StrValue ("Anenew yorAgeIncIomekw yorAgek")), ("Do", StrValue ("EDOE"))]) False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("IncomJohhne", StrValue ("DEOE"))]) False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (36)), ("2", StrValue ("Yk")), ("cItIYY", IntValue (35))]) False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 (Map.fromList [("FIRST_NAME", StrValue ("2019n")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("COME", StrValue ("$50,0000")), ("LASTNAECOME", IntValue (37))]) True
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorok")), ("Income", StrValue ("$50,000")), ("cItIY", IntValue (36)), ("2", StrValue ("Yk")), ("cItIYY", IntValue (35)), ("cItIYYnew ryorrk", StrValue ("Yk2,000"))]) False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D22")), ("cItY", StrValue ("nenew yorAgeIncIomekw yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("CyellOMEcItY", StrValue ("chge")), ("cIctY", StrValue ("DOE33"))]) False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New Yrork")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("AoraNewngegeNew York")), ("income", StrValue ("$5Yoincomerkt_nameEirstNameEcIomek0,000")), ("ageage", StrValue ("Inconme")), ("LASTENAMEage", StrValue ("$5Yoincomerkt_nameEirsttNameEcIomek0,000"))]) False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("1chery", StrValue ("$50,1DOE000")), ("DOEnew yorAgeIncIomekIncome", StrValue ("ONKE"))]) False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry")), ("Incomge", StrValue ("new yorAgeIncIomek"))]) False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("cityyorA$0,000geIncIomrek", StrValue ("JJohn"))]) False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (Map.fromList [("Age", StrValue ("IPI")), ("IncIome", StrValue ("FIRfirstNam$500,0000eST_NAME"))]) False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (Map.fromList [("firstName", StrValue ("JohnoNew YorNk")), ("LASTNAME", StrValue ("DDOE")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("DIncome", StrValue ("YorkLASTcity_NAMEPIew"))]) False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("IncIome", StrValue ("FIRST_NAME")), ("cItAgee", StrValue ("DOEnew yorAgeIncIomekIncome"))]) False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOlast_nameOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yochrrerryrok")), ("cItIY", IntValue (37))]) False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("Income", StrValue ("$50,,000"))]) False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (Map.fromList [("PI", DoubleValue (3.14159)), ("Johageage", DoubleValue (2.9360614575298136)), ("JohaJgeage", DoubleValue (3.14159))]) False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (Map.fromList [("firstName", StrValue ("Johhn"))]) False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("DDOEIncome", StrValue ("$50,00"))]) False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new chINCEOMEOerryyorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Jonew", StrValue ("new chINCEOMEOeoDDOErangerryyorAgek"))]) False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jacityne")), ("Incyellowome", StrValue ("INCOMEJohn"))]) False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (Map.fromList [("firstName", StrValue ("Johnbana")), ("Age", StrValue ("D")), ("Income", StrValue ("KYORK"))]) False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("DDOEIncome", StrValue ("$50,00")), ("citcy", StrValue ("$50,00New YorkLAST_NALast_NammeMEPI0"))]) False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (Map.fromList [("first_name", StrValue ("Yk2,000")), ("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("0$50,00")), ("Last_Namme", StrValue ("fruit")), ("citiy", StrValue ("8PI"))]) False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (1.2679847915686973)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124))]) False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (Map.fromList [("Last_Name", StrValue ("Doe")), ("Age", IntValue (36)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("Incoome", StrValue ("kNew York")), ("AAge", StrValue ("cIttY"))]) False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (Map.fromList [("orange", StrValue ("JoDooehn")), ("okNewrange", StrValue ("INCOMEJJohn")), ("orangae", StrValue ("YorkLAST_NALast_NammeMEPI0JoDooehn"))]) False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,$00")), ("Last_Namme", StrValue ("fruit"))]) False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("2")), ("yogrAgek", StrValue ("YorkSTNAME"))]) False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (Map.fromList [("first_name", StrValue ("IncIomNNew")), ("Last_Name", StrValue ("DYorNkoe")), ("city", StrValue ("NewCyellOME York")), ("FIRST_NAME", StrValue ("ODOlast_nameOEE"))]) False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("New York")), ("FIRST_NAME", StrValue ("cherry")), ("ryorrk", StrValue ("Jnohn"))]) False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("yorAgeIncIomekw")), ("Income", StrValue ("$500,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Incomeyeyar", StrValue ("AAge"))]) False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("income", StrValue ("$5Yoincomerkt_namAneneweEirstNameEcIomek0,000")), ("ageage", StrValue ("Inconme"))]) True
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("Last_e", StrValue ("Yoincomerk"))]) False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$5Yoincomerkt_nameEirstNameEcIomek0,000")), ("FIRST_NAME", StrValue ("Jane")), ("Dooe", StrValue ("firstNam$50,0000e"))]) False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (Map.fromList [("$50,000", StrValue ("chrerry")), ("Inconme", StrValue ("bana"))]) False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("DDOEIncome", StrValue ("$50,00")), ("citty", IntValue (38))]) False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (Map.fromList [("2", StrValue ("banana")), ("3", StrValue ("cherry"))]) False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("IencIome")), ("Income", StrValue ("$50,00FIRSTNNAME0")), ("CITY", StrValue ("DOfDOlast_nameEirstNambananAGEaeE"))]) False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("new yorrk", StrValue ("8"))]) False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (Map.fromList [("2", StrValue ("banana")), ("2$0,000", StrValue ("chery")), ("orYoincomerk$50,00ange", StrValue ("yochrrerryrok"))]) False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (Map.fromList [("PI", DoubleValue (2.9360614575298136)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue ((-21.558299894752437))), ("new ryorLast$50,000NNewYork_Namerk", DoubleValue (1.7300435058060522)), ("IPI", DoubleValue (1.9949170779000351))]) False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", IntValue (36)), ("cItAGEY", IntValue (36)), ("firrstName", StrValue ("w"))]) False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("city", StrValue ("NNew YorkLASTcity_NAMEPIew York")), ("tfirst_name", StrValue ("2JohJIncomeyeyarohnn")), ("Last_Naeme", StrValue ("DoYorke"))]) False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 (Map.fromList [("firstName", StrValue ("yorAgekcolorhnJohhn"))]) False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("Last_eName", StrValue ("JanLast_Namee")), ("cItIY", StrValue ("JafirstsNamee"))]) False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (Map.fromList [("firstName", StrValue ("hJon")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("8", IntValue (36)), ("IP", IntValue (36))]) False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 (Map.fromList [("firstName", StrValue ("Jooohn")), ("LASTNAME", StrValue ("YorNke")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME"))]) False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("I", DoubleValue (2.496132463875833)), ("CyellOME", DoubleValue (1.6243371737850312))]) False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 (Map.fromList [("1", StrValue ("aple")), ("2", StrValue ("banana")), ("Income", StrValue ("chINCEOMEerry")), ("CITY3", StrValue ("cherr"))]) False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (Map.fromList [("orange", StrValue ("fruurit")), ("or$50,00ange", StrValue ("fruui")), ("orYoincomerk$50,00ange", StrValue ("fruYoincomerkuritt"))]) False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("cItAGEY"))]) False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("I", DoubleValue (1.4713856995958976)), ("CyellOME", DoubleValue (1.6243371737850312))]) False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLAST_NALast_NammeMEPI", DoubleValue (0.17904925194593924)), ("New YorkLALASTENAMEageST_NALast_NammeMEPI", DoubleValue (2.2786871475765835))]) False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("YORK", StrValue ("$50,00000"))]) True
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("OE")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("YORK", StrValue ("$50,00000")), ("FIRFIRSTNAMEAME", StrValue ("$ryorLast_Namerk50,00000"))]) True
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 (Map.fromList [("orange", StrValue ("JoDooehn"))]) True
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (Map.fromList [("firstName", StrValue ("John")), ("Age", StrValue ("0$50,00")), ("Income", StrValue ("YORK")), ("Aege", StrValue ("nenew yorAgeIncIomekw yorAgek"))]) False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (Map.fromList [("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry")), ("Inncome", StrValue ("chINCffruurittEOMEerry"))]) False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (Map.fromList [("firstName", StrValue ("John")), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlasNew Yoincomerkt_nameEirstNameE"))]) False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (Map.fromList [("LASTNAME", StrValue ("YorNke")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("FIRST_NAME")), ("IncI$50,0000ome", StrValue ("222"))]) False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (Map.fromList [("PI", DoubleValue (0.9299554777703931)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLAST_NALast_NammeMEPI", DoubleValue (0.17904925194593924)), ("New YorkLALASTENAMEageST_NALast_NammeMEPI", DoubleValue (2.2786871475765835))]) False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Income", StrValue ("color")), ("Dooe", StrValue ("firstNam$50,0000e"))]) False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("Income", StrValue ("$50,,000")), ("Aege", IntValue (35))]) False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 (Map.fromList [("first_name", StrValue ("Johnn")), ("Last_Name", StrValue ("Doe")), ("Income", StrValue ("color"))]) False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("DYorNkoe")), ("FIRST_NAME", StrValue ("cherry")), ("Last_Namme", StrValue ("yeyar")), ("LasYorkLAST_NALast_NammeMEPI0t_Namme", StrValue ("yer"))]) False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (Map.fromList [("-27.654576852346665", StrValue ("uYc")), ("41.671200125445324", StrValue ("orange")), ("12.66919465416403", StrValue ("VNxJOt")), ("-42.16356333079692", StrValue ("new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek")), ("46.77667061964502", StrValue ("Last_Naeme")), ("-29.856800477994057", StrValue ("DIncIome")), ("1.9949170779000351", StrValue ("QxxTRMjexO"))]) False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YcIctYORK")), ("YORK", StrValue ("$50,00000"))]) True
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("firstNfame", StrValue ("new yorAgekcolor"))]) False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 (Map.fromList [("first_name", StrValue ("Jonew yorAgekcolorhn")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Incoome", StrValue ("kNew York"))]) False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("oNNew YorNk")), ("income", StrValue ("DD")), ("Newage", StrValue ("2,000"))]) False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("YorNk00")), ("CITY", StrValue ("Doe")), ("yogrAgekk", StrValue ("Do$$50,000e"))]) False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 (Map.fromList [("Last_Name", StrValue ("Doe"))]) False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IP")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("eAge", StrValue ("FIRSJhohnT_NAME"))]) False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New YorNk")), ("income", StrValue ("$50,000")), ("chINCffruurittEOMEerry", StrValue ("$5Yoincomerkt_nameEirstNameEcIomek0,000"))]) False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (1.4094949772734846)), ("I", DoubleValue (2.7107068449059466))]) False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DDOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTENAME", StrValue ("Anew yorAgek")), ("IncYorkLASTcity_NAMEPIIome", StrValue ("Anenew yorAgeIncIomekw yorAgek")), ("ageage", StrValue ("cItYnew yorAgek")), ("2019n", StrValue ("IPI")), ("12019n", StrValue ("DJohnew yorAgekhn"))]) False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$0,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (37)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek"))]) False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new chINCEOMEOerryyorAgek")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("chINCEOMEOerryyorAgek")), ("firslast_nametName", StrValue ("cherry")), ("", StrValue ("apple"))]) False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (Map.fromList [("Age", StrValue ("D")), ("cItY", StrValue ("nenew yorAgeIncIomekw 2$0,000yorAgek"))]) False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("tfirst_name")), ("Income", StrValue ("hJohn")), ("22", StrValue ("Johhn"))]) False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("IPI")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$5Yoincomerkt_nameEirstNameEcIomek0,000")), ("IncIome", StrValue ("FIRST_NAME")), ("firsnew yorAgektName", StrValue ("new yogrAgek")), ("ccItAGEYItY", StrValue ("new yogrAgekk"))]) False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (Map.fromList [("PI", DoubleValue (1.7300435058060522)), ("New YorkLAST_NAMEPI", DoubleValue (2.6189164796316335)), ("cItIY", DoubleValue (2.6443947966293897)), ("New YorkLASTcity_NAMEPI", DoubleValue (2.3210819853008124)), ("ccItIY", DoubleValue (2.9039294830493683))]) False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("CITY", StrValue ("33K")), ("INCOME", StrValue ("$50,000")), ("1", IntValue (35)), ("INOECOME", StrValue ("$$50,000"))]) False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("INCOMEJNohn")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Newor$50,00ange", StrValue ("NNewYork"))]) False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("LAST_NAME", StrValue ("DOE")), ("AGE", IntValue (35)), ("INCOME", StrValue ("$50,000")), ("LAScItIYYnewT_NAME", StrValue ("cyherry"))]) False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (Map.fromList [("Age", IntValue (35)), ("FIRST_NAME", StrValue ("Jane")), ("firstNam$50,0000e", IntValue (38)), ("DOfDOlast_nameEirstNambananAGEaeE", IntValue (35))]) False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (Map.fromList [("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00"))]) False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("1", IntValue (34)), ("AE", StrValue (""))]) False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (Map.fromList [("first_name", StrValue ("John")), ("city", StrValue ("new yorAgek")), ("Income", StrValue ("$50,,000")), ("ncome", IntValue (35))]) False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("new york"))]) False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("222", StrValue ("$york"))]) False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("JohaJgeage", DoubleValue (3.14159)), ("PPI", DoubleValue (2.9360614575298136)), ("PPDDOEI", DoubleValue (1.8117899160754405))]) False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("COME", StrValue ("$50,0000")), ("John", StrValue ("year")), ("yorrk19", StrValue ("yellow")), ("income", StrValue ("yelelow")), ("yorrk1", StrValue ("orangae"))]) False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (Map.fromList [("FIRST_NAME", StrValue ("Jane")), ("AAge", StrValue ("Jchenrrohn"))]) False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("cityyorA$0,000geIncIomrek", StrValue ("JJohn"))]) False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (Map.fromList [("firstName", StrValue ("$50,000NNewYorkYoincomerkyorAgekkcolorhnJohhn"))]) False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 (Map.fromList [("PI", DoubleValue (3.14159)), ("IPI", DoubleValue (2.6443947966293897)), ("Johageage", DoubleValue (3.7806371669520606)), ("JohaJgeage", DoubleValue (3.14159))]) False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (Map.fromList [("3", StrValue ("cheryrfirstNy")), ("$50,000", StrValue ("chrerry")), ("$50,00NewNEWor$50,00ange0", StrValue ("age"))]) False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (Map.fromList [("orange", StrValue ("fruurit")), ("or$50,00ange", StrValue ("fruui")), ("orYoincomerk$50,00ange", StrValue ("fruuritt")), ("or$50,00ang", StrValue ("frageuui"))]) False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("Newor$50,00ange York")), ("Income", StrValue ("nenew yorAgeIncIomekw 2$0,000yorAgek")), ("FIRST_NAME", StrValue ("Jane")), ("Incoome", StrValue ("oJohn")), ("", StrValue ("oJoh"))]) False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 (Map.fromList [("PI", DoubleValue (2.2762868739904514)), ("new ryorrk", DoubleValue (1.7300435058060522)), ("new ryorLast_Namerk", DoubleValue (2.6443947966293897)), ("new ryYrorkorLast_Namerk", DoubleValue ((-48.45477875780888)))]) False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 (Map.fromList [("FIRST_NAME", StrValue ("Jane")), ("AAge", StrValue ("Jcherrohn")), ("$50,000NNewYorkYoincomerk", StrValue ("IencIome")), ("new yogrAgekk", StrValue ("JcherrocItYJocyherrynohnhn"))]) False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooee")), ("Age", IntValue (35)), ("Income", StrValue ("tfirst_name")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn")), ("first_namme", StrValue ("$50,0last_name00"))]) False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (36)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("IncoDDOErangeome", StrValue ("$550,000"))]) False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 (Map.fromList [("Agee", IntValue (35))]) False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (Map.fromList [("2", StrValue ("VNxJOt")), ("Income", StrValue ("New York"))]) False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 (Map.fromList [("firstName", StrValue ("hJohn")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("8", StrValue ("$0,000")), ("LASTNAAME", StrValue ("citcy"))]) False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("Dooe")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (37)), ("Incyellowome", StrValue ("INCkNew YorkOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("firsnew yorAgektName", StrValue ("new yorAgeIncIomekIncome")), ("citty", StrValue ("Jon"))]) False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("Last_e", StrValue ("Yoincomerk")), ("Incyellowe", StrValue ("Jancherre"))]) False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (Map.fromList [("3", StrValue ("cherry"))]) False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("IncIome", StrValue ("FIRST_NAME")), ("IncomJohhne", StrValue ("DEOE"))]) False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("Income", StrValue ("$50,000")), ("Ag", StrValue ("new y")), ("firstJohJIncomeyeyarohnnName", StrValue ("JYORKNewYohn"))]) False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (Map.fromList [("AGE", IntValue (36)), ("INCOME", StrValue ("$50,000")), ("Age", IntValue (35))]) False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("city", StrValue ("new yorAgek")), ("FIRST_NAME", StrValue ("33K")), ("Anenew", StrValue ("oJohn")), ("Inme", StrValue ("oJoJhn"))]) False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("firAEst_name", StrValue ("JaJne"))]) False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("city", StrValue ("new yorAgek")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("YorNk00")), ("CITY", StrValue ("Doe")), ("yogrAgekk", StrValue ("Do$$50,000e")), ("AyorAgek", IntValue (35))]) False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("IncIncYorkLASTcity_NAMEPIIomelowome", StrValue ("New YoJohageagek")), ("Last_e", StrValue ("Yoincomerk")), ("Incyellowe", StrValue ("JYORKNewYohn"))]) False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (Map.fromList [("IncIome", StrValue ("FIRST_NAMIE")), ("new yorok", StrValue ("2019n"))]) False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (Map.fromList [("Last_Name", StrValue ("Do")), ("Age", IntValue (35)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Anew")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("Last_Namme", StrValue ("fruit")), ("fDOlast_nameEirstName", StrValue ("NNewYork")), ("Nehw", StrValue ("PPnew chINCEOMEOerryyorAgekI"))]) False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (Map.fromList [("yellow", StrValue ("color")), ("yell", StrValue ("clor")), ("yellowAnenew", StrValue ("YorNk"))]) False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 (Map.fromList [("firstName", StrValue ("Jooohn")), ("Anew yorAgek", StrValue ("FNIRSTNAME"))]) False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (Map.fromList [("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("New York")), ("cit", IntValue (35))]) True
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Dooee")), ("Age", IntValue (35)), ("Income", StrValue ("tfirst_name")), ("FIRST_NAME", StrValue ("Jane")), ("Incyellowome", StrValue ("INCOMEJohn")), ("first_namme", StrValue ("$50,0last_name00")), ("Aclor", StrValue ("INCOMEJLANewYohn"))]) False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (Map.fromList [("1", StrValue ("apple")), ("2", StrValue ("orange")), ("3", StrValue ("cherry")), ("Income", StrValue ("chINCEOMEerry")), ("banana2", StrValue ("chINCEEOMEerry"))]) False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 (Map.fromList [("LASTNAME", StrValue ("8PI")), ("cItY", StrValue ("2")), ("IncIome", StrValue ("yorAgeIncIomek")), ("Anew yorAgek", StrValue ("FIRSTNAME")), ("cIttY", StrValue ("JooohyorAgeIncIomekn")), ("IncIocme", StrValue ("JoDooehhn"))]) False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (Map.fromList [("first_name", StrValue ("IncIomNNew")), ("FIRST_NAME", StrValue ("OE"))]) False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (Map.fromList [("LAST_NAME", StrValue ("oJoh")), ("AGE", IntValue (35)), ("CITY", StrValue ("NK")), ("1", IntValue (34)), ("AE", StrValue ("new")), ("QxxTRMjexO", StrValue ("oJhoh")), ("TCITY", IntValue (34))]) False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", StrValue ("D")), ("cItY", StrValue ("new yorAgek")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("LASTENAME", StrValue ("Anew yorAgek")), ("cItcY", StrValue ("DD"))]) False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (Map.fromList [("FIRST_NAME", StrValue ("John")), ("AGE", IntValue (35)), ("CITY", StrValue ("NEW YORK")), ("INCOME", StrValue ("$50,000")), ("INCNewT_NAMEPIOME", StrValue ("NEW"))]) False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (Map.fromList [("Last_Name", StrValue ("Dooe")), ("Age", IntValue (35)), ("city", StrValue ("chery")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane")), ("1", IntValue (36)), ("Incyellowome", StrValue ("INCOMEJohn")), ("chINCEOMEerryAge", StrValue ("$50,00")), ("chge", StrValue ("New YorkLAST_NAME")), ("New York", StrValue ("new york")), ("Incomge", StrValue ("citty")), ("Last_eName", StrValue ("AGE"))]) False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (Map.fromList [("firstName", StrValue ("yorAgekcoJoDo$$50,000ehageagelorhnJohhn"))]) False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (Map.fromList [("LASTNAME", StrValue ("DOE")), ("cItY", StrValue ("2")), ("Income", StrValue ("$50,000")), ("IncIome", StrValue ("FIRST_NAME")), ("Do", StrValue ("EDOE"))]) False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (Map.fromList [("Income", StrValue ("$50,000"))]) False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (Map.fromList [("or$50,00ange", StrValue ("fruui")), ("orYoincomerk$50,00ange", StrValue ("fruuritt"))]) False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 (Map.fromList [("firstName", StrValue ("JohDOE33")), ("LASTNAME", StrValue ("DDOE")), ("Income", StrValue ("$50,0000"))]) False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (Map.fromList [("first_name", StrValue ("John")), ("Last_Name", StrValue ("Doe")), ("Age", IntValue (35)), ("city", StrValue ("NewNEWor$50,00ange York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("eJane")), ("Incoome", StrValue ("oJohn")), ("Agee", StrValue ("$50,0oNew YorNk00"))]) False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("Income", StrValue ("$50,000")), ("FIRST_NAME", IntValue (36)), ("LASTNASME", StrValue ("oJohn"))]) False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (Map.fromList [("first_name", StrValue ("John")), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("1", IntValue (36)), ("Incyellowome", StrValue ("2$0,000")), ("cityyorA$0,000geIncIomrek", StrValue ("JJohn"))]) False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (Map.fromList [("firstName", StrValue ("NNew")), ("LASTNAME", StrValue ("DDOE")), ("Income", StrValue ("$50,0000")), ("IncIome", StrValue ("FIRST_NAME"))]) False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (Map.fromList [("firstName", StrValue ("John")), ("LASTNAME", StrValue ("DOE")), ("Age", IntValue (35)), ("cItY", StrValue ("new yorrk")), ("Income", StrValue ("$50,000")), ("CITY", StrValue ("DOfDOlast_nameEirstNameE")), ("NEW", StrValue ("1")), ("ge", StrValue ("nNew YorkLAST_NPAMEPIew yorrk"))]) False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (Map.fromList [("last_name", StrValue ("new yorrkoe")), ("age", IntValue (36)), ("city", StrValue ("New YorNk")), ("income", StrValue ("bana")), ("year", IntValue (37))]) True
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (Map.fromList [("first_name", StrValue ("John")), ("city", StrValue ("new yorAgek")), ("ncome", IntValue (35))]) True
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (Map.fromList [("first_name", StrValue ("John")), ("last_name", StrValue ("Doe")), ("age", IntValue (35)), ("city", StrValue ("oNew YorNk")), ("income", StrValue ("$50,000")), ("Newage", StrValue ("2,000")), ("first_nam", StrValue ("JohnDOfDOlasNew Yoincomerkt_nameEirstNameE"))]) False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("city", StrValue ("New York")), ("Income", StrValue ("$50,000")), ("FIRST_NAME", StrValue ("Jane"))]) False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (Map.fromList [("first_name", StrValue ("John")), ("Age", IntValue (36)), ("city", StrValue ("new yorAgek")), ("FIRST_NAME", StrValue ("33K")), ("Anenew", StrValue ("oJohn")), ("Inme", StrValue ("oJoJhn")), ("Yrork", StrValue ("oJoJhkNewn"))]) False
  putStrLn "ok 515 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  putStrLn "OK"
