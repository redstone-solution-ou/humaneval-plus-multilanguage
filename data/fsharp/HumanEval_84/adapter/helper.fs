let check (c: int) (n: int64) (expected: string) : unit =
    let result = solve n
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: solve %d returned %A, expected %A" c n result expected
