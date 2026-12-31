check(C, S, Expected) ->
    Result = solution:words_string(S),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: words_string(~tp) returned ~tp, expected ~tp",
                [C, S, Result, Expected]))})
    end.
