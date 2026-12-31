let check (c: int) (strings: string list) (expected: string option) : unit =
    let result = longest strings

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
