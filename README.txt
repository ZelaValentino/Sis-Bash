Este script usa Bash para manejar carpetas desde un menú interactivo.
Utilicé mkdir para crear carpetas y rmdir o rm -rf para borrarlas, según si estaban vacías o no.
El comando mv se usa para renombrar directorios.
find permite listar todas las carpetas existentes dentro del directorio actual.
La función read captura los nombres ingresados por el usuario, y case controla las opciones del menú.
También incluí validaciones para evitar nombres inválidos o repetidos.
El script se ejecuta con bash menu_carpetas.sh desde la terminal.