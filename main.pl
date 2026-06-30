:- initialization(test).

% Carga coordinada de modulos
:- ensure_loaded(operators).
:- ensure_loaded(tokenizer).
:- ensure_loaded(validator).
:- ensure_loaded(postfix).
:- ensure_loaded(evaluator).
:- ensure_loaded(utils).
:- ensure_loaded(test).

% =====================================================================
% PUNTO DE ENTRADA PRINCIPAL (main/0)
% =====================================================================
main :-
    writeln('================================================'),
    writeln('   Evaluador de Expresiones Matematicas en Prolog'),
    writeln('================================================'),
    writeln('Instrucciones: Ingrese una expresion matematica sin espacios'),
    writeln('o con espacios. Ejemplo: (27+15)*127-84/3'),
    writeln('Para salir, presione Enter sin escribir nada.'),
    writeln('------------------------------------------------'),
    loop.

loop :-
    write('Expresion > '),
    flush_output,
    read_line_to_string(user_input, Expr),
    (   (Expr = ""; Expr = "exit")
    ->  writeln('Gracias por usar el evaluador! Programa terminado.')
    ;   process_expression(Expr),
        nl,
        loop
    ).

process_expression(Expr) :-
    catch(
        (
            toQueue(Expr, Q),
            valid_infix(Q),
            toPostfix(Q, Post),
            evaluar(Post, Result),
            format_result(Result, FormattedResult),
            format('Resultado: ~w~n', [FormattedResult])
        ),
        Error,
        handle_error(Error)
    ).

% =====================================================================
% MANEJADOR DE ERRORES (handle_error/1)
% =====================================================================
handle_error(error(invalid_input_type, _)) :-
    writeln('Error: Tipo de entrada invalido. Debe ser un string o atomo.').
handle_error(error(invalid_character(C), _)) :-
    format('Error: Caracter invalido "~w" en la expresion.~n', [C]).
handle_error(error(incomplete_expression, _)) :-
    writeln('Error: Expresion incompleta (por ejemplo, termina en operador o esta vacia).').
handle_error(error(mismatched_parentheses, _)) :-
    writeln('Error: Parentesis impares o mal balanceados.').
handle_error(error(syntax_error(start, Token), _)) :-
    format('Error sintactico: La expresion no puede comenzar con el operador "~w".~n', [Token]).
handle_error(error(syntax_error(op, Token), _)) :-
    format('Error sintactico: Se esperaba un numero o "(" despues del operador, pero se encontro "~w".~n', [Token]).
handle_error(error(syntax_error(num, Token), _)) :-
    format('Error sintactico: Se esperaba un operador o ")" despues del numero, pero se encontro "~w".~n', [Token]).
handle_error(error(syntax_error(open_p, Token), _)) :-
    format('Error sintactico: Se esperaba un numero o "(" despues de "(", pero se encontro "~w".~n', [Token]).
handle_error(error(syntax_error(close_p, Token), _)) :-
    format('Error sintactico: Se esperaba un operador o ")" despues de ")", pero se encontro "~w".~n', [Token]).
handle_error(error(division_by_zero, _)) :-
    writeln('Error: Division por cero.').
handle_error(error(invalid_token(T), _)) :-
    format('Error: Token invalido "~w".~n', [T]).
handle_error(error(invalid_expression, _)) :-
    writeln('Error: Expresion invalida.').
handle_error(error(insufficient_operands(Op, _), _)) :-
    format('Error: Operandos insuficientes para el operador "~w".~n', [Op]).
handle_error(Other) :-
    format('Error inesperado: ~w~n', [Other]).
