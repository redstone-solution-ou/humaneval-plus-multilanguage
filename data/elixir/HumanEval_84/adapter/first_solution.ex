defmodule Solution do
  @doc """
  Given a non-negative integer `n`, returns the sum of its decimal digits,
  written as a binary string.

  Constraints: `0 <= n <= 10000`.

  ## Examples

      iex> Solution.solve(1000)
      "1"

      iex> Solution.solve(150)
      "110"

      iex> Solution.solve(147)
      "1100"

  For `n = 1000` the sum of the digits is 1, for `n = 150` it is 6, and for
  `n = 147` it is 12.
  """
  @spec solve(non_neg_integer()) :: String.t()
  def solve(n) do
    n
    |> Integer.digits()
    |> Enum.sum()
    |> Integer.to_string(2)
  end
end
