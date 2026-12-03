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


/*
Demonstração do processo de execução da consulta:
?- antiparalelos(H, M, S).

Abaixo descrevemos passo a passo como o Prolog resolve a consulta até encontrar
as duas primeiras soluções: H = 12, M = 32, S = 43 (12:32:43) e
H = 1, M = 38, S = 10 (01:38:10).

--- Primeira solução (12:32:43) ---

1. Consulta inicial: antiparalelos(H, M, S).
   - O Prolog seleciona a única cláusula de antiparalelos/3.
   - As variáveis H, M e S da consulta são unificadas com H, M e S da cabeça da regra.
   - Subobjetivos gerados (avaliados da esquerda para a direita):
     (1) intervalo(0, 10, K)
     (2) T is (21600 + 43200 * K) // 11
     (3) converter_segundos(T, H, M, S)

2. Subobjetivo intervalo(0, 10, K):
   - Como intervalo/3 tem duas cláusulas, o Prolog marca um ponto de escolha
     (guardando a 2ª cláusula de intervalo/3 como alternativa).
   - Seleciona a 1ª cláusula: intervalo(Inicio, Fim, Inicio) :- Inicio =< Fim.
   - Unificação e instanciações: {Inicio = 0, Fim = 10, K = 0}.
   - Avalia o subobjetivo 0 =< 10 -> sucesso.
   - Logo, intervalo(0, 10, K) tem sucesso com K = 0.

3. Subobjetivo T is (21600 + 43200 * K) // 11:
   - Com K = 0, a expressão resulta em (21600 + 0) // 11 = 1963.
   - Instanciação: {T = 1963} -> sucesso.

4. Subobjetivo converter_segundos(1963, H, M, S):
   - Seleciona a única cláusula de converter_segundos/4.
   - Unificação: T da regra recebe 1963, e H, M, S ficam ligados às variáveis da consulta.
   - Avalia os subobjetivos da esquerda para a direita:
     a) H0 is (1963 // 3600) mod 12:
        (1963 // 3600) = 0; 0 mod 12 = 0.
        Instanciação: {H0 = 0} -> sucesso.
     b) ajustar_hora(0, H):
        Como ajustar_hora/2 possui duas cláusulas, o Prolog marca um novo ponto de escolha
        (guardando a 2ª cláusula de ajustar_hora/2).
        Seleciona a 1ª cláusula (fato): ajustar_hora(0, 12).
        Unificação: 0 unifica com 0 e H é instanciado com 12 -> {H = 12} -> sucesso.
     c) M is (1963 mod 3600) // 60:
        (1963 mod 3600) = 1963; 1963 // 60 = 32.
        Instanciação: {M = 32} -> sucesso.
     d) S is 1963 mod 60:
        1963 mod 60 = 43.
        Instanciação: {S = 43} -> sucesso.

5. Todos os subobjetivos foram satisfeitos.
   1ª solução retornada: H = 12, M = 32, S = 43.


--- Backtracking e segunda solução (01:38:10) ---

Ao digitar ';' para pedir a próxima solução, o Prolog inicia o backtracking:

6. Retorno ao ponto de escolha mais recente em ajustar_hora(0, H):
   - Os subobjetivos de cálculo de S e M (operador is) não possuem alternativas.
   - O Prolog volta ao ponto de escolha em ajustar_hora(0, H).
   - Instanciações desfeitas: S = 43, M = 32 e H = 12.
   - Explora a 2ª cláusula de ajustar_hora/2: ajustar_hora(Hora, Hora) :- Hora > 0.
   - Unificação e instanciações: {Hora = 0, H = 0}.
   - Avalia o subobjetivo 0 > 0 -> falha (as instanciações Hora = 0 e H = 0 são desfeitas).
   - Não restam cláusulas em ajustar_hora/2, então ajustar_hora(0, H) falha.

7. Retorno ao ponto de escolha anterior em intervalo(0, 10, K):
   - Os subobjetivos H0 is (1963 // 3600) mod 12 e T is (21600 + 43200 * 0) // 11
     não oferecem alternativas.
   - Instanciações desfeitas: H0 = 0, T = 1963 e K = 0 (além de Inicio = 0 e Fim = 10).
   - O Prolog retorna ao ponto de escolha em intervalo(0, 10, K) e explora a 2ª cláusula:
     intervalo(Inicio, Fim, X) :- Inicio < Fim, Prox is Inicio + 1, intervalo(Prox, Fim, X).
   - Unificação: {Inicio = 0, Fim = 10}, com X ligado à variável K de antiparalelos.
   - Avalia os subobjetivos:
     a) 0 < 10 -> sucesso.
     b) Prox is 0 + 1 -> instanciação {Prox = 1} -> sucesso.
     c) Chamada recursiva: intervalo(1, 10, K).

8. Resolução da chamada recursiva intervalo(1, 10, K):
   - Novo ponto de escolha criado em intervalo(1, 10, K) (guardando a 2ª cláusula).
   - Seleciona a 1ª cláusula: intervalo(Inicio', Fim', Inicio') :- Inicio' =< Fim'.
   - Unificação e instanciações: {Inicio' = 1, Fim' = 10, K = 1}.
   - Avalia 1 =< 10 -> sucesso.
   - A chamada recursiva termina com sucesso, retornando K = 1 para antiparalelos.

9. Subobjetivo T is (21600 + 43200 * K) // 11:
   - Com K = 1, a expressão resulta em (21600 + 43200) // 11 = 64800 // 11 = 5890.
   - Instanciação: {T = 5890} -> sucesso.

10. Subobjetivo converter_segundos(5890, H, M, S):
    - Seleciona a cláusula de converter_segundos/4 com T = 5890.
    - Avalia os subobjetivos:
      a) H0 is (5890 // 3600) mod 12:
         (5890 // 3600) = 1; 1 mod 12 = 1.
         Instanciação: {H0 = 1} -> sucesso.
      b) ajustar_hora(1, H):
         Tenta a 1ª cláusula: ajustar_hora(0, 12).
         Falha na unificação, pois 1 não unifica com 0.
         Passa para a 2ª cláusula: ajustar_hora(Hora, Hora) :- Hora > 0.
         Unificação e instanciações: {Hora = 1, H = 1}.
         Avalia 1 > 0 -> sucesso.
         (Como era a última cláusula, não fica ponto de escolha em ajustar_hora/2.)
      c) M is (5890 mod 3600) // 60:
         (5890 mod 3600) = 2290; 2290 // 60 = 38.
         Instanciação: {M = 38} -> sucesso.
      d) S is 5890 mod 60:
         5890 mod 60 = 10.
         Instanciação: {S = 10} -> sucesso.

11. Todos os subobjetivos foram satisfeitos.
    2ª solução retornada: H = 1, M = 38, S = 10.

Nas solicitações seguintes (';'), o Prolog faz backtracking direto para o ponto de
escolha em intervalo(1, 10, K), realizando novas chamadas recursivas até K = 10
(H = 11, M = 27, S = 16). Ao tentar avançar depois de K = 10, o subobjetivo 10 < 10
falha, esgotando todas as alternativas e encerrando a consulta com false.
*/
