let check (c: int) (strings: string list) (expected: string) : unit =
    let result = concatenate strings
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: got %A, expected %A" c result expected
