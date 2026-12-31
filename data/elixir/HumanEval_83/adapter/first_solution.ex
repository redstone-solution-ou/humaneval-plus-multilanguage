defmodule Solution do
  @doc """
  Given a positive integer `n`, returns the count of the `n`-digit positive
  integers that start or end with 1.
  """
  @spec starts_one_ends(pos_integer()) :: pos_integer()
  def starts_one_ends(n) do
    if n == 1 do
      1
    else
      # Start with 1: 10^(n-1); end with 1: 9 * 10^(n-2); both: 10^(n-2).
      18 * Integer.pow(10, n - 2)
    end
  end
end
