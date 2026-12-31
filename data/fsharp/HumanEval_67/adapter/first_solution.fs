module Solution

/// Parses a word as a non-negative integer, if it consists of ASCII digits only.
let private tryParseCount (word: string) : int64 option =
    if word <> "" && word |> Seq.forall (fun ch -> ch >= '0' && ch <= '9') then
        Some(int64 word)
    else
        None

/// <summary>
/// Returns the number of mangoes in a basket that contains only apples, oranges and mangoes.
/// </summary>
/// <remarks>
/// The string <c>s</c> gives the number of apples and the number of oranges in the basket,
/// in the form <c>"5 apples and 6 oranges"</c>. The integer <c>n</c> is the total number
/// of fruits in the basket.
///
/// Examples:
/// <code>
/// fruitDistribution "5 apples and 6 oranges" 19L = 8L       // 19 - 5 - 6
/// fruitDistribution "0 apples and 1 oranges" 3L = 2L        // 3 - 0 - 1
/// fruitDistribution "2 apples and 3 oranges" 100L = 95L     // 100 - 2 - 3
/// fruitDistribution "100 apples and 1 oranges" 120L = 19L   // 120 - 100 - 1
/// </code>
/// </remarks>
/// <param name="s">The description of the number of apples and oranges.</param>
/// <param name="n">The total number of fruits in the basket.</param>
/// <returns>The number of mangoes in the basket.</returns>
let fruitDistribution (s: string) (n: int64) : int64 =
    let counted = s.Split(' ') |> Array.choose tryParseCount |> Array.sum
    n - counted
