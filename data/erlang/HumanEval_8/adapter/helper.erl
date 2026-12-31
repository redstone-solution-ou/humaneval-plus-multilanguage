check(C, Numbers, Expected) ->
    Result = solution:sum_product(Numbers),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: sum_product(~w) returned ~w, expected ~w",
                [C, Numbers, Result, Expected]))})
    end.
