let check (c: int) (text: string) (expected: string) : unit =
    let result = removeVowels text
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: got %A, expected %A" c result expected
