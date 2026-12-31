defmodule Solution do
  @doc """
  Given a string `text`, returns its MD5 hash as a lowercase hexadecimal string.
  If `text` is an empty string, returns `nil`.

  ## Examples

      iex> Solution.string_to_md5("Hello world")
      "3e25960a79dbc69b674cd4ec67a72c62"

  """
  @spec string_to_md5(String.t()) :: String.t() | nil
  def string_to_md5(text) do
    if text == "" do
      nil
    else
      text
      |> :erlang.md5()
      |> Base.encode16(case: :lower)
    end
  end
end
