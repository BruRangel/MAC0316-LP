% Lucas Vinicius Melo de Azevedo - 16885272
% Bruno Rangel Pereira Tadim - 15444132

% Seja T o tempo em segundos após as 12h.
% A posição angular do ponteiro das horas é T/120.
% A posição angular do ponteiro dos minutos é T/10.
%
% Para que os ponteiros estejam em posições opostas:
% T/10 - T/120 = 180 + 360K
% 11T/120 = 180 + 360K
% T = (21600 + 43200K)/11, para K = 0, ..., 10.
% Usando divisão inteira (//), as frações de segundo são descartadas sem arredondamento.

% Gera os inteiros no intervalo [Inicio, Fim] por recursão e backtracking.
intervalo(Inicio, Fim, Inicio) :-
    Inicio =< Fim.
intervalo(Inicio, Fim, X) :-
    Inicio < Fim,
    Prox is Inicio + 1,
    intervalo(Prox, Fim, X).

% Ajusta a hora 0 para 12 no formato de relógio de 12 horas.
ajustar_hora(0, 12).
ajustar_hora(Hora, Hora) :-
    Hora > 0.

% Converte o tempo T (em segundos) para horas, minutos e segundos.
converter_segundos(T, H, M, S) :-
    H0 is (T // 3600) mod 12,
    ajustar_hora(H0, H),
    M is (T mod 3600) // 60,
    S is T mod 60.

% Determina os horários (H, M, S) em que os ponteiros estão antiparalelos.
antiparalelos(H, M, S) :-
    intervalo(0, 10, K),
    T is (21600 + 43200 * K) // 11,
    converter_segundos(T, H, M, S).
