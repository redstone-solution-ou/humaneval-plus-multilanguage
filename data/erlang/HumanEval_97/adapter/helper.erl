check(C, A, B, Expected) ->
    Actual = solution:multiply(A, B),
    case Actual =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: multiply(~p, ~p) returned ~p, expected ~p",
                              [C, A, B, Actual, Expected]))})
    end.
