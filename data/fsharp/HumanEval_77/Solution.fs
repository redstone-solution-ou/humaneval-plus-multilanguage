module Solution

/// Returns the largest integer whose cube is at most n, for n >= 0.
let private integerCubeRoot (n: bigint) : bigint =
    let rec upperBound (high: bigint) =
        if high * high * high > n then high else upperBound (high * 2I)

    // Invariant: low^3 <= n < high^3
    let rec search (low: bigint) (high: bigint) =
        if high - low <= 1I then
            low
        else
            let mid = (low + high) / 2I
            if mid * mid * mid <= n then search mid high else search low mid

    search 0I (upperBound 1I)

/// <summary>
/// Returns <c>true</c> if the integer <paramref name="a"/> is the cube of some integer,
/// and <c>false</c> otherwise. The integer may be negative and arbitrarily large.
/// </summary>
/// <remarks>You may assume that the input is always valid.</remarks>
/// <example>
/// <code>
/// isCube 1I     // true
/// isCube 2I     // false
/// isCube (-1I)  // true
/// isCube 64I    // true
/// isCube 0I     // true
/// isCube 180I   // false
/// </code>
/// </example>
let isCube (a: bigint) : bool =
    let n = abs a
    let root = integerCubeRoot n
    root * root * root = n
