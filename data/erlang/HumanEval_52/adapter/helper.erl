check(C, L, T, Expected) ->
    Result = solution:below_threshold(L, T),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: below_threshold(~w, ~w) returned ~p, expected ~p",
                [C, L, T, Result, Expected]))})
    end.
