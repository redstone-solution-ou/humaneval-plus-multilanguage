Code.require_file("solution.ex", __DIR__)
ExUnit.start(seed: 0, timeout: :infinity)

defmodule SolutionTest do
  use ExUnit.Case

  defp check(c, n, expected) do
      got = Solution.prime_fib(n)

      assert got === expected,
             "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
    end

  test "cases 0000" do
    check(0, 1, 2)
    IO.puts("ok 0 HEP_OK_TOKEN")
    check(1, 2, 3)
    IO.puts("ok 1 HEP_OK_TOKEN")
    check(2, 3, 5)
    IO.puts("ok 2 HEP_OK_TOKEN")
    check(3, 4, 13)
    IO.puts("ok 3 HEP_OK_TOKEN")
    check(4, 5, 89)
    IO.puts("ok 4 HEP_OK_TOKEN")
    check(5, 6, 233)
    IO.puts("ok 5 HEP_OK_TOKEN")
    check(6, 7, 1597)
    IO.puts("ok 6 HEP_OK_TOKEN")
    check(7, 8, 28657)
    IO.puts("ok 7 HEP_OK_TOKEN")
    check(8, 9, 514229)
    IO.puts("ok 8 HEP_OK_TOKEN")
    check(9, 10, 433494437)
    IO.puts("ok 9 HEP_OK_TOKEN")
    check(10, 11, 2971215073)
    IO.puts("ok 10 HEP_OK_TOKEN")
    check(11, 12, 99194853094755497)
    IO.puts("ok 11 HEP_OK_TOKEN")
  end
end
