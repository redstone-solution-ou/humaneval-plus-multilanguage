defmodule Solution do
  @doc """
  Returns the median of the elements in the non-empty list `numbers`.

  When the list has an odd number of elements, the median is the middle element
  in sorted order. When it has an even number of elements, the median is the
  average of the two middle elements, as a float.

  ## Examples

      iex> Solution.median([3, 1, 2, 4, 5])
      3

      iex> Solution.median([-10, 4, 6, 1000, 10, 20])
      8.0

  """
  @spec median([number()]) :: number()
  def median(numbers) do
    sorted = Enum.sort(numbers)
    count = length(sorted)
    middle = div(count, 2)

    if rem(count, 2) == 1 do
      Enum.at(sorted, middle)
    else
      [a, b] = Enum.slice(sorted, middle - 1, 2)
      (a + b) / 2
    end
  end
end
