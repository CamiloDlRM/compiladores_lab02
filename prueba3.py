# Prueba 3: Programa con múltiples estructuras (SIN ERRORES)

import math

def factorial(n):
    if n <= 1:
        return 1
    else:
        return n * factorial(n - 1)

def es_primo(num):
    if num < 2:
        return False
    for i in range(2, num):
        if num % i == 0:
            return False
    return True

x = 5
y = 10
suma = x + y
producto = x * y

lista = [1, 2, 3, 4, 5]
print(lista[0])

for i in range(5):
    print(i)

contador = 0
while contador < 10:
    contador = contador + 1
    if contador == 5:
        continue
    if contador == 8:
        break
    print(contador)

a, b, c = 1, 2, 3
