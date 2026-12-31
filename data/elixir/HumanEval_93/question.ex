defmodule Solution do
  @doc """
  Encodes `message` by swapping the case of all letters and replacing every
  vowel in the message with the letter that appears 2 places ahead of that
  vowel in the English alphabet.

  Assume only letters.

  ## Examples

      iex> Solution.encode("test")
      "TGST"

      iex> Solution.encode("This is a message")
      "tHKS KS C MGSSCGG"

  """
  @spec encode(String.t()) :: String.t()
  def encode(message) do
    raise "not implemented"
  end
end
