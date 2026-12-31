defmodule Solution do
  @doc """
  Returns `s` encoded by shifting every character by 5 in the alphabet.

  A character is a Unicode code point, not a byte or a UTF-16 unit. Each code
  point `ch` becomes the lowercase letter `Integer.mod(ch + 5 - ?a, 26) + ?a`.

  ## Examples

      iex> Solution.encode_shift("abcxyz")
      "fghcde"

  """
  @spec encode_shift(String.t()) :: String.t()
  def encode_shift(s) do
    for <<ch::utf8 <- s>>, into: "" do
      <<Integer.mod(ch + 5 - ?a, 26) + ?a::utf8>>
    end
  end

  @doc """
  Takes as input a string encoded with `encode_shift/1` and returns the decoded
  string.

  A character is a Unicode code point, not a byte or a UTF-16 unit. Every
  character is shifted back by 5 in the alphabet, with wrap-around modulo 26.
  The input may also hold characters outside `a..z`, including non-ASCII ones.
  They follow the same arithmetic as the letters: the offset of the code point
  from `?a`, minus 5, is reduced modulo 26 to a non-negative value, which gives
  a letter in `a..z`. The result therefore has exactly one lowercase letter for
  each code point of the input.

  ## Examples

      iex> Solution.decode_shift("fghcde")
      "abcxyz"

      iex> Solution.decode_shift("clknfxdnox")
      "xgfiasyijs"

      iex> Solution.decode_shift("\u00E9")
      "b"

  """
  @spec decode_shift(String.t()) :: String.t()
  def decode_shift(s) do
    for <<ch::utf8 <- s>>, into: "" do
      <<Integer.mod(ch - 5 - ?a, 26) + ?a::utf8>>
    end
  end
end
