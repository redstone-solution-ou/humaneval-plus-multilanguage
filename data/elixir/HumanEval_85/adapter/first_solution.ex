defmodule Solution do
  require Integer

  @doc """
  Given a non-empty list of integers `lst`, returns the sum of the even
  elements that are at odd indices (indices start at 0).

  ## Examples

      iex> Solution.add([4, 2, 6, 7])
      2

  """
  @spec add([integer()]) :: integer()
  def add(lst) do
    lst
    |> Enum.drop(1)
    |> Enum.take_every(2)
    |> Enum.filter(&Integer.is_even/1)
    |> Enum.sum()
  end
end
