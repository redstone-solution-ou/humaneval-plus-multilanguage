check(C, L, Expected) ->
    Result = solution:sort_third(L),
    case matches(Expected, Result) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: sort_third(~tp) returned ~tp, expected ~tp",
                [C, L, Result, Expected]))})
    end.

matches(E, R) when is_float(E), is_number(R) ->
    abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E);
matches([E | Es], [R | Rs]) ->
    matches(E, R) andalso matches(Es, Rs);
matches(E, R) ->
    E =:= R.
