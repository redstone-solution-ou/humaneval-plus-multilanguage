module Solution

/// <summary>
/// Checks whether the string <c>s</c> is happy.
/// A string is happy if its length is at least 3 and every 3 consecutive
/// characters are distinct.
/// </summary>
/// <example>
/// <code>
/// isHappy "a"    // false
/// isHappy "aa"   // false
/// isHappy "abcd" // true
/// isHappy "aabb" // false
/// isHappy "adb"  // true
/// isHappy "xyy"  // false
/// </code>
/// </example>
let isHappy (s: string) : bool =
    s.Length >= 3
    && s
       |> Seq.windowed 3
       |> Seq.forall (fun w -> w[0] <> w[1] && w[1] <> w[2] && w[0] <> w[2])
