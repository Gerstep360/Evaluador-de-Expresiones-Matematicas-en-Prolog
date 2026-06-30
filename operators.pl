% =====================================================================
% DEFINICION DE OPERADORES Y PRIORIDADES
% =====================================================================
is_operator("+").
is_operator("-").
is_operator("*").
is_operator("/").

priority("+", 1).
priority("-", 1).
priority("*", 2).
priority("/", 2).
