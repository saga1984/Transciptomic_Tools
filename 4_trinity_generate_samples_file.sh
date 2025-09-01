#!/bin/bash

#
# Obtiene el archivo de muestras y condiciones para trinity (ensamble de novo de transcriptoma)
# Este script se ejecuta directamente en el directorio donde se encuentran las lecturas
#


# Loop sobre los archivos para crear archivo de Trinity
for file1 in TRIMMING/*_1P.trim.fastq.gz; do # archivos forward
   file2=${file1/_1P./_2P.} # archivos reverse
   # condicion no numerada, remover todo lo que desúes del numero
   cond_noNum=$(basename ${file1} | sed 's/[0-9].*//g')
   # condicion numerada, eliminar todo lo que va despues de "_"
   cond_num=$(basename ${file1} | sed 's/_.*//g')
   # condicion_rep, sustituir rep por condicion
   cond_rep=$(echo "${cond_num}" | sed "s/${cond_noNum}/rep/g")
   # mandar a imprimir todo, las 4 columnas
   echo -e "cond_${cond_noNum}\tcond_${cond_noNum}_${cond_rep}\t${file1}\t${file2}"
# guardar todo en un archivo
done > Trinity_samples_file.txt



