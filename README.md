# LAB03 - Analizador Sintáctico de Python

## Descripción

Analizador sintáctico para un subconjunto del lenguaje Python implementado con Lex/Flex y Yacc/Bison para el curso de Compiladores.

## Características

- Análisis léxico completo de tokens Python
- Análisis sintáctico de estructuras fundamentales
- Detección y reporte de errores sintácticos
- Generación de archivo de salida con resultados

## Estructuras Soportadas

### Sentencias
- ✅ Asignación simple y múltiple
- ✅ Definición de funciones
- ✅ Condicionales (if, elif, else)
- ✅ Ciclos (for, while)
- ✅ Control de flujo (break, continue, pass)
- ✅ Return, print, import

### Expresiones
- ✅ Aritméticas (+, -, *, /, //, %, **)
- ✅ Booleanas (and, or, not)
- ✅ Comparación (<, >, <=, >=, ==, !=)
- ✅ Bitwise (<<, >>, &, |, ^, ~)
- ✅ Listas y acceso por índice
- ✅ Llamadas a funciones

### Tipos de Datos
- ✅ Enteros, flotantes, imaginarios
- ✅ Strings
- ✅ Booleanos (True, False)
- ✅ Listas

## Requisitos

- GCC 4.8+
- Flex 2.5+
- Bison 3.0+
- Make 3.8+
- Linux/macOS/WSL

## Instalación

### Ubuntu/Debian
```bash
sudo apt-get install flex bison gcc make
```

### Fedora/Red Hat
```bash
sudo dnf install flex bison gcc make
```

### macOS
```bash
brew install flex bison gcc make
```

## Compilación

### Usando Makefile (Recomendado)
```bash
make
```

### Compilación Manual
```bash
# Generar parser
bison -d LAB03_Python.y

# Generar lexer
flex LAB03_Python.l

# Compilar
gcc -o LAB03_Apellido1_Apellido2_Apellido3_Apellido4 y.tab.c lex.yy.c -lfl
```

## Uso

```bash
./LAB03_Apellido1_Apellido2_Apellido3_Apellido4 <archivo_entrada>
```

### Ejemplos

Probar archivo sin errores:
```bash
make test1
# o
./LAB03_Apellido1_Apellido2_Apellido3_Apellido4 prueba1.py
```

Probar archivo con errores:
```bash
make test2
# o
./LAB03_Apellido1_Apellido2_Apellido3_Apellido4 prueba2.py
```

## Salida

El programa genera `salida.txt` con el resultado del análisis:

### Sin errores:
```
Prueba con el archivo de entrada
0 errores
```

### Con errores:
```
Prueba con el archivo de entrada
línea 1 error
línea 3 error
línea 4 error
```

## Ejemplos de Prueba

### prueba1.py (Sin errores)
```python
def eval(xi, exp):
    ans = False
    for i in range(len(exp)) :
        part = True
        for j in range(len(exp[i])) :
            part = part and xi[exp[i][j]]
        ans = ans or part
    return ans
```

### prueba2.py (Con errores)
```python
def eval(xi, exp)          # Error: falta ':'
    ans = False
    a,b = 3                # Error: asignación múltiple incorrecta
    for i in range len(exp)) :  # Error: falta '('
        part = True
        for j range(len(exp[i])) :  # Error: falta 'in'
            part = part and xi[exp[i][j]]
        ans = ans or part
    return ans
```

## Comandos Útiles

```bash
make          # Compilar el proyecto
make test1    # Probar ejemplo sin errores
make test2    # Probar ejemplo con errores
make clean    # Limpiar archivos generados
make zip      # Crear archivo para entrega
make help     # Mostrar ayuda
```

## Estructura del Proyecto

```
.
├── LAB03_Python.l          # Analizador léxico (Lex)
├── LAB03_Python.y          # Analizador sintáctico (Yacc)
├── Makefile                # Automatización de compilación
├── MANUAL.txt              # Manual detallado
├── README.md               # Este archivo
├── prueba1.py              # Ejemplo sin errores
└── prueba2.py              # Ejemplo con errores
```

## Tokens Reconocidos

### Palabras Reservadas
`and`, `break`, `continue`, `def`, `elif`, `else`, `for`, `if`, `import`, `in`, `is`, `not`, `or`, `pass`, `print`, `return`, `while`, `range`, `True`, `False`, `len`

### Operadores
`+`, `-`, `*`, `**`, `/`, `//`, `%`, `<<`, `>>`, `&`, `|`, `^`, `~`, `<`, `>`, `<=`, `>=`, `==`, `!=`, `<>`

### Delimitadores
`(`, `)`, `[`, `]`, `=`, `;`, `,`, `:`, `.`, `+=`, `-=`, `*=`, `/=`, `//=`, `&=`, `|=`, `^=`, `**=`, `%=`, `>>=`, `<<=`

## Limitaciones

- Manejo simplificado de indentación
- Solo un subconjunto de Python
- No soporta clases, decoradores, excepciones, etc.
- No realiza análisis semántico

## Autores

LAB03 - Grupo [Número]
- Apellido1
- Apellido2
- Apellido3
- Apellido4

## Curso

Compiladores - 2024

## Licencia

Proyecto académico - Universidad [Nombre]

---

**Nota**: Para instrucciones detalladas, consultar `MANUAL.txt`
