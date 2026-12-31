let check c x base expected =
  let result = Solution.change_base x base in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: change_base %d %d returned %S, expected %S\n"
      c x base result expected;
    exit 1
  end
