# Prueba 5: Expresiones complejas (SIN ERRORES)

def calcular(a, b, c):
    resultado = a ** 2 + b * c - (a // b)
    return resultado

x = 10
y = 20
z = 30

valor = (x + y) * z / 2
potencia = 2 ** 10
division_entera = 17 // 3
modulo = 17 % 3

lista1 = [1, 2, 3]
lista2 = [4, 5, 6]
elemento = lista1[0] + lista2[1]

booleano = x > y and z < 100
otro = True or False
negacion = not booleano

if x == 10 and y != 15:
    resultado = x + y
elif x < 5 or y > 25:
    resultado = x - y
else:
    resultado = 0

for i in range(len(lista1)):
    print(lista1[i])

def funcion_vacia():
    pass

numero = 3.14159
complejo = 5j
