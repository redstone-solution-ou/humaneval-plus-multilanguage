check(C, Decimal, Expected) ->
    Result = solution:decimal_to_binary(Decimal),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: decimal_to_binary(~p) returned ~p, expected ~p",
                [C, Decimal, Result, Expected]))})
    end.
