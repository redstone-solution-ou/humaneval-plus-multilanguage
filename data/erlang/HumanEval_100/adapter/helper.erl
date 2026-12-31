check(C, N, Expected) ->
    Result = solution:make_a_pile(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: make_a_pile(~w) returned ~w, expected ~w",
                              [C, N, Result, Expected]))})
    end.
