let check (c: int) (numbers: string) (expected: string) : unit =
    let result = sortNumbers numbers
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: got %A, expected %A" c result expected
