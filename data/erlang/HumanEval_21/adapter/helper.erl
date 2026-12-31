check(C, Numbers, Expected) ->
    Result = solution:rescale_to_unit(Numbers),
    case all_close(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~0p, expected ~0p",
                              [C, Result, Expected]))})
    end.

all_close([], []) ->
    true;
all_close([R | Rs], [E | Es]) when is_number(R) ->
    abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E) andalso all_close(Rs, Es);
all_close(_, _) ->
    false.
