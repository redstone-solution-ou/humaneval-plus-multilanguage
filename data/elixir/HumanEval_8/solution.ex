defmodule Solution do
  @doc """
  For a given list of integers, returns a tuple consisting of the sum and the
  product of all the integers in the list.

  The empty sum should be equal to 0 and the empty product should be equal to 1.

  ## Examples

      iex> Solution.sum_product([])
      {0, 1}

      iex> Solution.sum_product([1, 2, 3, 4])
      {10, 24}

  """
  @spec sum_product([integer()]) :: {integer(), integer()}
  def sum_product(numbers) do
    {Enum.sum(numbers), Enum.product(numbers)}
  end
end
