defmodule Solution do
  @doc """
  Given an integer, returns a tuple that has the number of even and odd digits respectively.

  ## Examples

      iex> Solution.even_odd_count(-12)
      {1, 1}

      iex> Solution.even_odd_count(123)
      {1, 2}

  """
  @spec even_odd_count(integer()) :: {non_neg_integer(), non_neg_integer()}
  def even_odd_count(num) do
    digits = num |> abs() |> Integer.digits()
    even = Enum.count(digits, &(rem(&1, 2) == 0))
    {even, length(digits) - even}
  end
end
