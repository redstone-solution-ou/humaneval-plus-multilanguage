check(C, N, Expected) ->
    Result = solution:string_sequence(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: string_sequence(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
