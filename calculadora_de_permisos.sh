#!/bin/bash
# Indica al sistema que este script debe ejecutarse usando el intérprete de Bash.

# --- DEFINICIÓN DE COLORES ---
ROJO='\033[0;31m'
VERDE='\033[0;32m'
CIAN='\033[0;36m'
NC='\033[0m' 

# --- FUNCIONES DE CONVERSIÓN ---

letras_a_octal() {
    local simb=$1        
    local octal=""       
    
    if [ ${#simb} -ne 9 ]; then
        echo "Error: Deben ser 9 caracteres."
        return
    fi

    for (( i=0; i<9; i+=3 )); do
        local bloque=${simb:$i:3} 
        local suma=0              
        
        [[ ${bloque:0:1} == "r" ]] && let suma+=4 
        [[ ${bloque:1:1} == "w" ]] && let suma+=2 
        [[ ${bloque:2:1} == "x" ]] && let suma+=1 
        
        octal="$octal$suma" 
    done
    echo $octal 
}

octal_a_letras() {
    local num=$1         
    local letras=""      
    
    if [ ${#num} -ne 3 ]; then
        echo "Error: Deben ser 3 dígitos."
        return
    fi

    for (( i=0; i<3; i++ )); do
        local d=${num:$i:1} 
        case $d in          
            0) letras+="---" ;;
            1) letras+="--x" ;;
            2) letras+="-w-" ;;
            3) letras+="-wx" ;;
            4) letras+="r--" ;;
            5) letras+="r-x" ;;
            6) letras+="rw-" ;;
            7) letras+="rwx" ;;
            *) echo "Error: Dígito no válido." ; return ;; 
        esac
    done
    echo $letras 
}

# --- FUNCIÓN DE PAUSA ---
pausa() {
    echo -e "\n----------------------------------------"
    read -n 1 -s -r -p "Presiona cualquier tecla para volver al menú..."
    clear 
}

# --- MENÚ PRINCIPAL ---
clear 
while true; do 
    echo -e "\n========================================"
    echo -e "    ${CIAN}GESTOR DE PERMISOS LINUX${NC}"
    echo "========================================"
    echo "1. Convertir Letras a Octal (ej: rwxr-xr-x -> 755)"
    echo "2. Convertir Octal a Letras (ej: 644 -> rw-r--r--)"
    echo "3. Aplicar permisos a un archivo"
    echo "4. Salir"
    echo "========================================"
    read -p "Elige una opción: " opcion

    case $opcion in
        1)
            echo -e "\nInstrucciones: Introduce los 9 caracteres de permisos."
            read -p "Permisos: " p_letras
            if [[ "$p_letras" =~ ^[rwx-]+$ ]] && [ ${#p_letras} -eq 9 ]; then
                resultado=$(letras_a_octal $p_letras)
                echo -e "\n${VERDE}Resultado Octal: $resultado${NC}"
            else
                echo -e "\n${ROJO}[ERROR] Formato incorrecto.${NC}"
            fi
            pausa
            ;;
        2)
            echo -e "\nInstrucciones: Introduce 3 dígitos entre 0 y 7."
            read -p "Número octal: " p_octal
            if [[ "$p_octal" =~ ^[0-7]{3}$ ]]; then
                resultado=$(octal_a_letras $p_octal)
                echo -e "\n${VERDE}Resultado Simbólico: $resultado${NC}"
            else
                echo -e "\n${ROJO}[ERROR] Formato incorrecto.${NC}"
            fi
            pausa
            ;;
        3)
            read -p "Introduce el permiso en OCTAL (ej: 755): " permiso
            echo -e "\n------- INSTRUCCIONES -------"
            echo "1. Copia la ruta del archivo o arrástralo aquí."
            echo "-----------------------------"
            read -e -p "Ruta del archivo: " ruta
            
            # --- MODIFICACIÓN: Limpieza de comillas simples ---
            # Esta línea busca todas las comillas simples (') y las elimina.
            ruta="${ruta//\'/}"
            
            if [ -e "$ruta" ]; then
                chmod $permiso "$ruta" 
                echo -e "\n${VERDE}[OK] Permisos $permiso aplicados a: $ruta${NC}"
                ls -ld "$ruta" 
            else
                echo -e "\n${ROJO}[ERROR] No se encontró el archivo: $ruta${NC}"
            fi
            pausa
            ;;
        4)
            echo "Saliendo..."
            exit 0 
            ;;
        *)
            echo -e "${ROJO}Opción no válida.${NC}"
            sleep 1
            clear
            ;;
    esac
done