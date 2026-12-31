let check c n expected =
  let result = prime_fib n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: prime_fib %d returned %d, expected %d\n" c n result expected;
    exit 1
  end
