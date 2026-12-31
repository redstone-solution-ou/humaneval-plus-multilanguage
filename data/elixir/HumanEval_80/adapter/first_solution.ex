defmodule Solution do
  @moduledoc false

  @doc """
  Checks whether the string `s` is happy.

  A string is happy if its length is at least 3 and every 3 consecutive
  letters are distinct.

  ## Examples

      iex> Solution.happy?("a")
      false

      iex> Solution.happy?("aa")
      false

      iex> Solution.happy?("abcd")
      true

      iex> Solution.happy?("aabb")
      false

      iex> Solution.happy?("adb")
      true

      iex> Solution.happy?("xyy")
      false

  """
  @spec happy?(String.t()) :: boolean()
  def happy?(s) do
    case String.codepoints(s) do
      [_, _, _ | _] = letters -> distinct_triples?(letters)
      _ -> false
    end
  end

  defp distinct_triples?([a, b, c | rest]) do
    a != b and a != c and b != c and distinct_triples?([b, c | rest])
  end

  defp distinct_triples?(_), do: true
end
