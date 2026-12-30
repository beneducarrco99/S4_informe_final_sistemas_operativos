# Proyecto de respaldo automatizado

## Desarrollado por
Benjamin Carrasco Concha. UCSC.

## Propósito
Prototipo de script que servira para automatizar el respaldo de carpetas en archivos comprimidos ".tar.gz",
registrando cada ejecucion en un log bien definido.

## Uso
Escoja un destino donde colocar el script y ejecute:    
chmod +x respaldo.sh (la primera vez)
./respaldo.sh (para cada ejecucion)

## Línea de cron
0 2 * * 1-5 /home/vboxuser/proyecto_respaldo/respaldo.sh >> /home/vboxuser/respaldos/cron.log 2>&1

## Forma de verificación
echo $?                                               # justo despues de ejecutar: 0 = correcto
ls -lh $HOME/respaldos                                # respaldos generados
cat $HOME/respaldos/respaldo.log                      # registro de ejecuciones (LOG)
tar -tzf $HOME/respaldos/respaldo_FECHA_HORA.tar.gz   # contenido del respaldo
