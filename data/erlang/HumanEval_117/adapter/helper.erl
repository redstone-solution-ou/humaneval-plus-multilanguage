check(C, S, N, Expected) ->
    Result = solution:select_words(S, N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~tp, expected ~tp", [C, Result, Expected]))})
    end.
