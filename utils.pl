% =====================================================================
% FORMATEADOR DE RESULTADOS
% =====================================================================
% Convierte a entero si no tiene parte decimal significativa, e.g., 28.0 -> 28
format_result(Val, IntVal) :-
    catch(
        (Val =:= round(Val) -> IntVal is round(Val) ; IntVal = Val),
        _,
        IntVal = Val
    ).
