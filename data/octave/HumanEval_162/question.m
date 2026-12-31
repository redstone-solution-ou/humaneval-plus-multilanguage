function digest = string_to_md5(text)
%STRING_TO_MD5 MD5 hash of a string.
%   DIGEST = STRING_TO_MD5(TEXT) returns the MD5 hash of the char row TEXT as
%   a char row of 32 lowercase hexadecimal digits. Each element of TEXT is one
%   byte of the (UTF-8 encoded) string.
%   If TEXT is empty, DIGEST is the empty numeric array [].
%
%   Example:
%       string_to_md5('Hello world')
%       % returns '3e25960a79dbc69b674cd4ec67a72c62'

    error('not implemented');
end
