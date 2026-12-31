check(C, N, Expected) ->
    Result = solution:tri(N),
    case all_close(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: tri(~w) returned ~w, expected ~w",
                [C, N, Result, Expected]))})
    end.

all_close([], []) ->
    true;
all_close([R | Rs], [E | Es]) when is_number(R) ->
    abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E) andalso all_close(Rs, Es);
all_close(_, _) ->
    false.
