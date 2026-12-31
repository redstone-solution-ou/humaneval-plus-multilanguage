check(C, Text, Expected) ->
    Result = solution:is_palindrome(Text),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_palindrome(~p) returned ~p, expected ~p",
                [C, Text, Result, Expected]))})
    end.
