check(C, Numbers, Expected) ->
    case solution:triples_sum_to_zero(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: triples_sum_to_zero(~w) returned ~p, expected ~p",
                              [C, Numbers, Result, Expected]))})
    end.
