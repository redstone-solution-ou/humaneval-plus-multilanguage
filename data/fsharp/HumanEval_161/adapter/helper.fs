let check (c: int) (s: string) (expected: string) : unit =
    let result = solve s
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: solve %A returned %A, expected %A" c s result expected
