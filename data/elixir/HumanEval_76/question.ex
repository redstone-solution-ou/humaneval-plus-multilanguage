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
    raise "not implemented"
  end
end
