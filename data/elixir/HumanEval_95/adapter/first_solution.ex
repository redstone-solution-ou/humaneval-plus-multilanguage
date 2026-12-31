defmodule Solution do
  @doc """
  Given a map, returns `true` if all keys are strings in lower case or all keys
  are strings in upper case, and `false` otherwise.

  Returns `false` if the given map is empty.

  Characters without case (digits, underscores, spaces, ...) are ignored, but a
  key must contain at least one cased letter to count as lower case or upper case.

  ## Examples

      iex> Solution.check_map_case(%{"a" => "apple", "b" => "banana"})
      true

      iex> Solution.check_map_case(%{"a" => "apple", "A" => "banana", "B" => "banana"})
      false

      iex> Solution.check_map_case(%{"a" => "apple", 8 => "banana"})
      false

      iex> Solution.check_map_case(%{"Name" => "John", "Age" => "36", "City" => "Houston"})
      false

      iex> Solution.check_map_case(%{"STATE" => "NC", "ZIP" => "12345"})
      true

  """
  @spec check_map_case(map()) :: boolean()
  def check_map_case(map) do
    keys = Map.keys(map)

    keys != [] and (Enum.all?(keys, &lower?/1) or Enum.all?(keys, &upper?/1))
  end

  defp lower?(key) when is_binary(key) do
    key == String.downcase(key) and key != String.upcase(key)
  end

  defp lower?(_key), do: false

  defp upper?(key) when is_binary(key) do
    key == String.upcase(key) and key != String.downcase(key)
  end

  defp upper?(_key), do: false
end
