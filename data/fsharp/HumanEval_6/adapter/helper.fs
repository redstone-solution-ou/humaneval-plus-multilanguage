let check (c: int) (parenString: string) (expected: int64 list) : unit =
    let result = parseNestedParens parenString
    if result <> expected then
        failwithf "case %d: parseNestedParens %A returned %A, expected %A" c parenString result expected
