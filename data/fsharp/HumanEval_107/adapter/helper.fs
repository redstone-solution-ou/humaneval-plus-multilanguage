let check (c: int) (n: int64) (expected: int64 * int64) : unit =
    let actual = evenOddPalindrome n
    if actual <> expected then
        failwithf "case %d: got %A, expected %A" c actual expected
