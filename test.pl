% =====================================================================
% PRUEBAS AUTOMATIZADAS (test/0)
% =====================================================================
run_test_case(Expr, ExpectedResult) :-
    catch(
        (
            toQueue(Expr, Q),
            valid_infix(Q),
            toPostfix(Q, Post),
            evaluar(Post, Result),
            format_result(Result, Formatted),
            (   Formatted = ExpectedResult
            ->  format('  [OK] "~w" -> ~w~n', [Expr, Formatted])
            ;   format('  [FALLO] "~w" -> Esperaba: ~w, Obtuve: ~w~n', [Expr, ExpectedResult, Formatted]),
                fail
            )
        ),
        Error,
        (   format('  [FALLO] "~w" -> Lanzo error inesperado: ~w~n', [Expr, Error]),
            fail
        )
    ).

run_error_case(Expr, ExpectedErrorType) :-
    catch(
        (
            toQueue(Expr, Q),
            valid_infix(Q),
            toPostfix(Q, Post),
            evaluar(Post, Result),
            format_result(Result, Formatted),
            format('  [FALLO] "~w" -> Se esperaba error, pero evaluo a ~w~n', [Expr, Formatted]),
            fail
        ),
        error(ErrorType, _),
        (   (   functor(ErrorType, ExpectedErrorType, _)
            ;   ErrorType = ExpectedErrorType
            )
        ->  format('  [OK] "~w" -> Lanzo error esperado: ~w~n', [Expr, ExpectedErrorType])
        ;   format('  [FALLO] "~w" -> Esperaba error "~w", pero se obtuvo: ~w~n', [Expr, ExpectedErrorType, ErrorType]),
            fail
        )
    ).

test :-
    writeln('------------------------------------------------'),
    writeln('Corriendo pruebas de evaluacion (casos validos):'),
    (   run_test_case("(27+15)*127-84/3", 5306) -> true ; true ),
    (   run_test_case("57*85-40", 4805) -> true ; true ),
    (   run_test_case("10/4", 2.5) -> true ; true ),
    (   run_test_case("(100)", 100) -> true ; true ),
    (   run_test_case("1+2*3", 7) -> true ; true ),
    (   run_test_case("(1+2)*3", 9) -> true ; true ),
    (   run_test_case("100-50-20", 30) -> true ; true ),
    (   run_test_case("100/(20/2)", 10) -> true ; true ),
    writeln('------------------------------------------------'),
    writeln('Corriendo pruebas de validacion de errores (casos invalidos):'),
    (   run_error_case("35*87+", incomplete_expression) -> true ; true ),
    (   run_error_case("2++3", syntax_error) -> true ; true ),
    (   run_error_case("(2+3", mismatched_parentheses) -> true ; true ),
    (   run_error_case("2 3", syntax_error) -> true ; true ),
    (   run_error_case("10/0", division_by_zero) -> true ; true ),
    (   run_error_case("2a+3", invalid_character) -> true ; true ),
    (   run_error_case("()", syntax_error) -> true ; true ),
    (   run_error_case("(2+)3", syntax_error) -> true ; true ),
    writeln('------------------------------------------------'),
    writeln('Pruebas terminadas.').
