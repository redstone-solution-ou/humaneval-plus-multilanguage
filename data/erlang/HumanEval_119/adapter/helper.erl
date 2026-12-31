check(C, Strings, Expected) ->
    Result = solution:match_parens(Strings),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p",
                              [C, Result, Expected]))})
    end.
