# Lucas Vinicius Melo de Azevedo - 16885272
# Bruno Rangel Pereira Tadim - 15444132

# Seja t o tempo em segundos após as 12h.
# A posição angular do ponteiro das horas é t/120.
# A posição angular do ponteiro dos minutos é t/10.
#
# Para que os ponteiros estejam em posições opostas:
# t/10 - t/120 = 180 + 360k
# 11t/120 = 180 + 360k
# t = (21600 + 43200k)/11, para k = 0, ..., 10.

def converter_segundos(t):
    horas = (t // 3600) % 12
    minutos = (t % 3600) // 60
    segundos = t % 60

    if horas == 0:
        horas = 12

    return f"{horas:02d}:{minutos:02d}:{segundos:02d}"


for k in range(11):
    t = (21600 + 43200 * k) // 11
    print(converter_segundos(t))