defmodule Solution do
  @doc """
  Returns `true` if the integer `x` is a simple power of the integer `n`,
  and `false` otherwise.

  `x` is a simple power of `n` if `n ** k == x` for some non-negative integer `k`.
  Both `x` and `n` can be any integers, including zero and negative ones.

  ## Examples

      iex> Solution.simple_power?(1, 4)
      true

      iex> Solution.simple_power?(2, 2)
      true

      iex> Solution.simple_power?(8, 2)
      true

      iex> Solution.simple_power?(3, 2)
      false

      iex> Solution.simple_power?(3, 1)
      false

      iex> Solution.simple_power?(5, 3)
      false

  """
  @spec simple_power?(integer(), integer()) :: boolean()
  def simple_power?(x, n) do
    cond do
      # n ** 0 == 1 for every n
      x == 1 -> true
      # the powers of 0, 1 and -1 never grow, so they need no search
      n in [0, 1] -> x == n
      n == -1 -> x == -1
      true -> search(x, n, n)
    end
  end

  # Here abs(n) >= 2, so abs(power) grows at each step.
  defp search(x, _n, power) when abs(power) >= abs(x), do: power == x
  defp search(x, n, power), do: search(x, n, power * n)
end
