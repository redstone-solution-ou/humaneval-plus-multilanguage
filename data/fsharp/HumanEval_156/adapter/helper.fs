let check (c: int) (number: int64) (expected: string) : unit =
    let result = intToMiniRoman number
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: intToMiniRoman %d returned %A, expected %A" c number result expected
