-module(solution_tests).
-include_lib("eunit/include/eunit.hrl").

check(C, N, Expected) ->
    Result = solution:prime_fib(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: prime_fib(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.

chunk_0000_test_() ->
    {timeout, 3600, fun() ->
        check(0, 1, 2),
        io:format(user, "ok 0 HEP_OK_TOKEN~n", []),
        check(1, 2, 3),
        io:format(user, "ok 1 HEP_OK_TOKEN~n", []),
        check(2, 3, 5),
        io:format(user, "ok 2 HEP_OK_TOKEN~n", []),
        check(3, 4, 13),
        io:format(user, "ok 3 HEP_OK_TOKEN~n", []),
        check(4, 5, 89),
        io:format(user, "ok 4 HEP_OK_TOKEN~n", []),
        check(5, 6, 233),
        io:format(user, "ok 5 HEP_OK_TOKEN~n", []),
        check(6, 7, 1597),
        io:format(user, "ok 6 HEP_OK_TOKEN~n", []),
        check(7, 8, 28657),
        io:format(user, "ok 7 HEP_OK_TOKEN~n", []),
        check(8, 9, 514229),
        io:format(user, "ok 8 HEP_OK_TOKEN~n", []),
        check(9, 10, 433494437),
        io:format(user, "ok 9 HEP_OK_TOKEN~n", []),
        check(10, 11, 2971215073),
        io:format(user, "ok 10 HEP_OK_TOKEN~n", []),
        check(11, 12, 99194853094755497),
        io:format(user, "ok 11 HEP_OK_TOKEN~n", []),
        ok
    end}.
