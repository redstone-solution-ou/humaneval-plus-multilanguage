let check (c: int) (s: string) (expected: string) : unit =
    let result = decodeShift s
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: got %A, expected %A" c result expected
