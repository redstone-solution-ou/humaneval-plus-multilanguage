check(C, S, Expected) ->
    Actual = solution:count_upper(S),
    case Actual =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: count_upper(~tp) returned ~tp, expected ~tp",
                              [C, S, Actual, Expected]))})
    end.
