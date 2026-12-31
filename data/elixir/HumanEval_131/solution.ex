defmodule Solution do
  @doc """
  Given a positive integer `n`, returns the product of its odd digits.

  Returns `0` if all digits are even.

  ## Examples

      iex> Solution.digits(1)
      1

      iex> Solution.digits(4)
      0

      iex> Solution.digits(235)
      15

  """
  @spec digits(pos_integer()) :: non_neg_integer()
  def digits(n) do
    odd_digits =
      n
      |> Integer.digits()
      |> Enum.filter(&(rem(&1, 2) == 1))

    case odd_digits do
      [] -> 0
      odds -> Enum.product(odds)
    end
  end
end
