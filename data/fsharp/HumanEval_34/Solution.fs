module Solution

/// <summary>
/// Returns the sorted unique elements of a list.
/// </summary>
/// <example>
/// <code>
/// unique [5; 3; 5; 2; 3; 3; 9; 0; 123]
/// // [0; 2; 3; 5; 9; 123]
/// </code>
/// </example>
let unique<'T when 'T : comparison> (l: 'T list) : 'T list =
    l |> Set.ofList |> Set.toList
