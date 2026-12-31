defmodule Solution do
  @doc """
  Takes two lists of integers and determines whether it is possible to exchange
  elements between them so that `list1` contains only even numbers.

  There is no limit on the number of elements exchanged between `list1` and `list2`.

  Returns `"YES"` if elements can be exchanged between `list1` and `list2` so that
  every element of `list1` is even. Otherwise, returns `"NO"`.

  You may assume that the input lists are non-empty.

  ## Examples

      iex> Solution.exchange([1, 2, 3, 4], [1, 2, 3, 4])
      "YES"

      iex> Solution.exchange([1, 2, 3, 4], [1, 5, 3, 4])
      "NO"

  """
  @spec exchange([integer()], [integer()]) :: String.t()
  def exchange(list1, list2) do
    raise "not implemented"
  end
end
