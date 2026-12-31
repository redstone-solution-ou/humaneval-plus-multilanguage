module Solution

let private isLowerCase (key: string) : bool =
    String.exists System.Char.IsLower key
    && not (String.exists System.Char.IsUpper key)

let private isUpperCase (key: string) : bool =
    String.exists System.Char.IsUpper key
    && not (String.exists System.Char.IsLower key)

/// Given a map with string keys, return true if all keys are in lower case
/// or all keys are in upper case, else return false.
/// The function should return false if the given map is empty.
///
/// Characters that are not letters (digits, underscores, spaces, ...) do not
/// affect the case of a key, but a key without any letter is neither in lower
/// case nor in upper case. The values of the map are irrelevant.
///
/// Examples:
/// checkDictCase (Map.ofList [ ("a", "apple"); ("b", "banana") ]) should return true.
/// checkDictCase (Map.ofList [ ("a", "apple"); ("A", "banana"); ("B", "banana") ]) should return false.
/// checkDictCase (Map.ofList [ ("a", "apple"); ("8", "banana") ]) should return false.
/// checkDictCase (Map.ofList [ ("Name", "John"); ("Age", "36"); ("City", "Houston") ]) should return false.
/// checkDictCase (Map.ofList [ ("STATE", "NC"); ("ZIP", "12345") ]) should return true.
let checkDictCase (dictionary: Map<string, 'Value>) : bool =
    not (Map.isEmpty dictionary)
    && (Map.forall (fun key _ -> isLowerCase key) dictionary
        || Map.forall (fun key _ -> isUpperCase key) dictionary)
