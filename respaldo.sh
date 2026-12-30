#! /bin/bash

# respaldo.sh = Respaldo diario con registro y verificacion.
# Desarrollado por: Benjamin Carrasco Concha.   S4 - Sistemas Digitales y Operativos.

ORIGEN="$HOME/datos_prueba"
DESTINO="$HOME/respaldos"
LOG="$DESTINO/respaldo.log"
DIAS_RETENCION=6
FECHA=$(date +%Y%m%d_%H%M%S)
ARCHIVO="$DESTINO/respaldo_$FECHA.tar.gz"

mkdir -p "$DESTINO"

registrar() {
	echo "$(date '+%F %T') [$1] $2" >> "$LOG"
}

registrar INFO "Inicio del respaldo de $ORIGEN"

if [ ! -d "$ORIGEN" ]; then
	registrar ERROR "La carpeta de origen no existe: $ORIGEN"
	exit 1
fi

if ! tar -czf "$ARCHIVO" -C "$(dirname "$ORIGEN")" "$(basename "$ORIGEN")"; then
	registrar ERROR "Fallo la creacion de $ARCHIVO"
	exit 1
fi

if ! tar -tzf "$ARCHIVO" > /dev/null 2>&1; then
	registrar ERROR "El archivo generado no se puede leer: $ARCHIVO"
	exit 1
fi

TAMANO=$(du -h "$ARCHIVO" | cut -f1)
registrar INFO "Respaldo verificado: $ARCHIVO ($TAMANO)"

find "$DESTINO" -name "respaldo_*.tar.gz" -mtime +"$DIAS_RETENCION" -delete
registrar INFO "Limpieza de respaldos con mas de $DIAS_RETENCION dias completada"
exit 0

