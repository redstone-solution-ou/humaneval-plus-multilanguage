module Solution

/// You are given two words. Return true if the second word, or any of its
/// rotations, is a substring of the first word; otherwise return false.
///
/// Examples:
///   cycPatternCheck "abcd" "abd" = false
///   cycPatternCheck "hello" "ell" = true
///   cycPatternCheck "whassup" "psus" = false
///   cycPatternCheck "abab" "baa" = true
///   cycPatternCheck "efef" "eeff" = false
///   cycPatternCheck "himenss" "simen" = true
let cycPatternCheck (word: string) (pattern: string) : bool =
    // The empty pattern has one rotation: itself.
    let lastShift = max 0 (pattern.Length - 1)

    pattern.Length <= word.Length
    && Seq.exists
        (fun (i: int) ->
            let rotation = pattern.Substring(i) + pattern.Substring(0, i)
            word.Contains(rotation))
        (seq { 0 .. lastShift })
