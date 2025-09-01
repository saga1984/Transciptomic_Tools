#!/bin/bash

#
# Realiza el ensamble de novo de transcriptoma
# Este script se ejecuta en el directorio donde se encuentran las lecturas
#

# obtener archivo de arreglo de condiciones y replicas
trinity_generate_samples_file.sh

# activar trinity
conda activate Trinity_v2.9

if [[ $? -eq 0 ]]; then
   echo -e "el entorno de conda de " $(Trinity --version | sed -n '1p') "fue activado exitosamente"

   # definir uso de RAM (en Gb)
#   ram_mem=$(grep "MemTotal" /proc/meminfo | awk '{print $2/(1024 * 1024)}' | cut -d "." -f "1")"G"

   # correr trinity
   Trinity --seqType fq --SS_lib_type FR --CPU 50 --max_memory  150G --samples_file Trinity_samples_file.txt --output TRINITY

else
   echo "Error: exit status $?"
fi

# obtener estadisticas de ensamble
TrinityStats.pl TRINITY/Trinity.fasta > TRINITY/Trinity_stats.txt

# desavtivar entorno de conda
conda deactivate
