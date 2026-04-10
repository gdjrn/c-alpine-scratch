# --- ETAPA 1: BUILDER (Compilación) ---
# Usamos GCC porque tiene todas las herramientas de desarrollo pesadas
FROM gcc:latest AS builder
WORKDIR /app
COPY main.cpp .
# Compilamos de forma ESTÁTICA (-static) para que el binario 
# no dependa de librerías externas del sistema operativo
RUN g++ -o my_app main.cpp -static

# --- ETAPA 2: ANALYZER (Control de Calidad) ---
# Usamos Alpine para verificar que el binario funciona en un entorno ligero
FROM alpine:latest AS analyzer
WORKDIR /check
# Traemos el binario de la etapa anterior
COPY --from=builder /app/my_app .
# Comando de control: Si el binario no existe o está vacío, el build falla
RUN ls -lh my_app && [ -s my_app ]

# --- ETAPA 3: FINAL (Producción Real) ---
# 'scratch' es una imagen 100% vacía. No tiene carpetas, ni shell, ni nada.
FROM scratch
# Copiamos el binario verificado desde la etapa 'analyzer' a la raíz /
COPY --from=analyzer /check/my_app /my_app
# Copiamos la dependencia de configuración necesaria para la ejecución
COPY config.txt /config.txt
# Ejecutamos el binario directamente desde la raíz
CMD ["/my_app"]
