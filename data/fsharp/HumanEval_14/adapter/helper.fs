let check (c: int) (text: string) (expected: string list) : unit =
    let result = allPrefixes text
    if result <> expected then
        failwithf "case %d: allPrefixes %A returned %A, expected %A" c text result expected
