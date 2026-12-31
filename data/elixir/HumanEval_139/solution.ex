defmodule Solution do
  @doc """
  Returns the Brazilian factorial of `n`, which is defined as:

      brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!

  where `n > 0`.

  The function receives an integer and returns the special factorial of this
  integer.

  ## Examples

      iex> Solution.special_factorial(4)
      288

  """
  @spec special_factorial(pos_integer()) :: pos_integer()
  def special_factorial(n) do
    {_factorial, result} =
      Enum.reduce(1..n//1, {1, 1}, fn i, {factorial, product} ->
        factorial = factorial * i
        {factorial, product * factorial}
      end)

    result
  end
end
