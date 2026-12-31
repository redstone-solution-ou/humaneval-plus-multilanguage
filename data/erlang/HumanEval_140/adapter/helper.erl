check(C, Text, Expected) ->
    Result = solution:fix_spaces(Text),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: fix_spaces(~0tp) returned ~0tp, expected ~0tp",
                [C, Text, Result, Expected]))})
    end.
