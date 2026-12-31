check(C, S, Expected) ->
    Result = solution:decode_shift(S),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: decode_shift(~tp) returned ~tp, expected ~tp",
                [C, S, Result, Expected]))})
    end.
