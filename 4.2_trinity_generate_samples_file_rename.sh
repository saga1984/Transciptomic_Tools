#!/bin/bash

# Loop sobre los archivos para crear archivo de Trinity
for file1 in SORTMERNA/*_right.fastq.gz; do # archivos forward
   file2=${file1/right/left} # archivos reverse
   # condicion no numerada, remover todo lo que desúes del numero
   cond_noNum=$(basename ${file1} | cut -d '_' -f '1')
   # condicion numerada, eliminar todo lo que va despues de "_"
   cond_num=$(basename ${file1} | cut -d '_' -f '1,2')
   # condicion_rep, sustituir rep por condicion
   #cond_rep=$(echo "${cond_num}" | sed "s/${cond_noNum}/rep/g")
   # mandar a imprimir todo, las 4 columnas
   echo -e "cond_${cond_noNum}\tcond_${cond_num}\t${file2}\t${file1}"
# guardar todo en un archivo
done > Trinity_samples_file.txt



