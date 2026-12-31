module Solution

/// Filters the given list of arbitrary boxed values, keeping only the integers,
/// in their original order.
///
/// The integers are the boxed int64 values. Values of any other type (floats, strings,
/// booleans, null, nested collections, ...) are dropped, and nested collections
/// are not searched.
///
/// Examples:
///
/// > filterIntegers [ box "a"; box 3.14; box 5L ]
/// [5L]
///
/// > filterIntegers [ box 1L; box 2L; box 3L; box "abc"; box Map.empty<string, obj>; box List.empty<obj> ]
/// [1L; 2L; 3L]
let filterIntegers (values: obj list) : int64 list =
    values
    |> List.choose (fun value ->
        match value with
        | :? int64 as n -> Some n
        | _ -> None)
