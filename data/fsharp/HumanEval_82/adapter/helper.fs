let check (c: int) (text: string) (expected: bool) : unit =
    let result = primeLength text
    if result <> expected then
        failwithf "case %d: primeLength %A returned %b, expected %b" c text result expected
