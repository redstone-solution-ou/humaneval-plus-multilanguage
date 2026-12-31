defmodule Solution do
  @doc """
  Returns the list of prime factors of the given integer, ordered from smallest to largest.

  Each factor is listed as many times as it appears in the factorization.
  The input number is equal to the product of all the factors.

  ## Examples

      iex> Solution.factorize(8)
      [2, 2, 2]

      iex> Solution.factorize(25)
      [5, 5]

      iex> Solution.factorize(70)
      [2, 5, 7]

  """
  @spec factorize(pos_integer()) :: [pos_integer()]
  def factorize(n) do
    raise "not implemented"
  end
end
