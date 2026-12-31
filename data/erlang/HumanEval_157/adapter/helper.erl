check(N, A, B, C, Expected) ->
    case solution:right_angle_triangle(A, B, C) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: right_angle_triangle(~p, ~p, ~p) returned ~p, expected ~p",
                [N, A, B, C, Result, Expected]))})
    end.
