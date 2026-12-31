defmodule Solution do
  @doc """
  Returns `true` if the integer `a` is the cube of some integer, and `false`
  otherwise.

  You may assume the input is always valid.

  ## Examples

      iex> Solution.cube?(1)
      true

      iex> Solution.cube?(2)
      false

      iex> Solution.cube?(-1)
      true

      iex> Solution.cube?(64)
      true

      iex> Solution.cube?(0)
      true

      iex> Solution.cube?(180)
      false

  """
  @spec cube?(integer()) :: boolean()
  def cube?(a) do
    n = abs(a)
    search(n, 0, upper_bound(n, 1))
  end

  # Smallest power of two whose cube is at least n.
  defp upper_bound(n, high) when high * high * high >= n, do: high
  defp upper_bound(n, high), do: upper_bound(n, high * 2)

  # Binary search for an exact integer cube root of n in low..high.
  defp search(_n, low, high) when low > high, do: false

  defp search(n, low, high) do
    mid = div(low + high, 2)
    cube = mid * mid * mid

    cond do
      cube == n -> true
      cube < n -> search(n, mid + 1, high)
      true -> search(n, low, mid - 1)
    end
  end
end
