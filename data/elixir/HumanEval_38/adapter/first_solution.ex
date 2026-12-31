defmodule Solution do
  @doc """
  Returns the encoded string by cycling groups of three characters.
  """
  @spec encode_cyclic(String.t()) :: String.t()
  def encode_cyclic(s) do
    s
    |> String.codepoints()
    # split the string into groups, each of length 3
    |> Enum.chunk_every(3)
    # cycle the elements in each group, unless the group has fewer than 3 elements
    |> Enum.map(fn
      [a, b, c] -> [b, c, a]
      group -> group
    end)
    |> IO.iodata_to_binary()
  end

  @doc """
  Takes as input a string encoded with the `encode_cyclic/1` function.
  Returns the decoded string.
  """
  @spec decode_cyclic(String.t()) :: String.t()
  def decode_cyclic(s) do
    s
    |> String.codepoints()
    |> Enum.chunk_every(3)
    |> Enum.map(fn
      [a, b, c] -> [c, a, b]
      group -> group
    end)
    |> IO.iodata_to_binary()
  end
end
