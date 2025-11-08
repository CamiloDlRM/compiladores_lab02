# Makefile para el Analizador Sintáctico de Python
# LAB03 - Compiladores

# Variables
LEX = flex
YACC = bison
CC = gcc
CFLAGS = -Wall -g

# Nombre del ejecutable (ajusta con los apellidos)
EXECUTABLE = LAB03_Apellido1_Apellido2_Apellido3_Apellido4

# Archivos fuente
LEX_FILE = LAB03_Python.l
YACC_FILE = LAB03_Python.y

# Archivos generados
LEX_OUTPUT = lex.yy.c
YACC_OUTPUT = y.tab.c
YACC_HEADER = y.tab.h

# Regla por defecto
all: $(EXECUTABLE)

# Generar el parser con Yacc/Bison
$(YACC_OUTPUT) $(YACC_HEADER): $(YACC_FILE)
	$(YACC) -d $(YACC_FILE)

# Generar el lexer con Lex/Flex
$(LEX_OUTPUT): $(LEX_FILE) $(YACC_HEADER)
	$(LEX) $(LEX_FILE)

# Compilar y enlazar
$(EXECUTABLE): $(LEX_OUTPUT) $(YACC_OUTPUT)
	$(CC) $(CFLAGS) -o $(EXECUTABLE) $(YACC_OUTPUT) $(LEX_OUTPUT) -lfl

# Probar con el primer ejemplo
test1: $(EXECUTABLE)
	./$(EXECUTABLE) prueba1.py
	@echo ""
	@echo "=== Contenido de salida.txt ==="
	@cat salida.txt

# Probar con el segundo ejemplo
test2: $(EXECUTABLE)
	./$(EXECUTABLE) prueba2.py
	@echo ""
	@echo "=== Contenido de salida.txt ==="
	@cat salida.txt

# Limpiar archivos generados
clean:
	rm -f $(LEX_OUTPUT) $(YACC_OUTPUT) $(YACC_HEADER)
	rm -f $(EXECUTABLE)
	rm -f salida.txt
	rm -f *.o

# Limpiar todo incluyendo archivos de respaldo
distclean: clean
	rm -f *~
	rm -f *.zip

# Crear el archivo comprimido para entrega
zip: clean
	@echo "Creando archivo comprimido para entrega..."
	zip -r LAB03_Apellido1_Apellido2.zip \
		$(LEX_FILE) \
		$(YACC_FILE) \
		Makefile \
		MANUAL.txt \
		prueba1.py \
		prueba2.py \
		README.md

# Ayuda
help:
	@echo "Makefile para LAB03 - Analizador Sintáctico de Python"
	@echo ""
	@echo "Uso:"
	@echo "  make          - Compilar el analizador"
	@echo "  make test1    - Probar con prueba1.py (sin errores)"
	@echo "  make test2    - Probar con prueba2.py (con errores)"
	@echo "  make clean    - Limpiar archivos generados"
	@echo "  make distclean- Limpiar todo"
	@echo "  make zip      - Crear archivo zip para entrega"
	@echo "  make help     - Mostrar esta ayuda"

.PHONY: all test1 test2 clean distclean zip help
