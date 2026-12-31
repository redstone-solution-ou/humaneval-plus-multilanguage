check(C, N, Expected) ->
    Result = solution:count_up_to(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: count_up_to(~p) returned ~w, expected ~w",
                [C, N, Result, Expected]))})
    end.
