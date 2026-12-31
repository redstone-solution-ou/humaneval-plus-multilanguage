let check (c: int) (strings: string list) (substring: string) (expected: string list) : unit =
    let result = filterBySubstring strings substring
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
