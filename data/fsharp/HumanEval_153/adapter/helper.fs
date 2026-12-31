let check (c: int) (className: string) (extensions: string list) (expected: string) : unit =
    let result = strongestExtension className extensions
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: result %A, expected %A" c result expected
