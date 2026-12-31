check(C, Nums, Expected) ->
    Actual = solution:min_sub_array_sum(Nums),
    case Actual =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: min_sub_array_sum(~w) returned ~p, expected ~p",
                [C, Nums, Actual, Expected]))})
    end.
