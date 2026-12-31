let check (c: int) (a: string) (b: string) (expected: string) : unit =
    let result = stringXor a b
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: stringXor %A %A returned %A, expected %A" c a b result expected
