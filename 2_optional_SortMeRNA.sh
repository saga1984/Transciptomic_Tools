#!/bin/bash

# asignar directorio para analisis de sortmerna
DIR="sortmerna_prueba"

# si el directorio no existe, entonces crealo
if [[ ! ${DIR} ]]; then
   mkdir ${DIR}
fi

# bases de datos
db_18s="/home/santi/programas_bioinformaticos/sortmerna-4.3.6-Linux/data/rRNA_databases/silva-euk-18s-id95.fasta"
db_28s="/home/santi/programas_bioinformaticos/sortmerna-4.3.6-Linux/data/rRNA_databases/silva-euk-28s-id98.fasta"

# usando SortMeRNA v 4.3.6
for lectura_1 in TRIMMING/$(ls TRIMMING | grep "gz" | cut -d '.' -f '1'); do
   # variable para lecturas reversas
   lectura_2=${lectura_1/_1/_2}
   # workdir
   lec=$(basename ${lectura_1} | cut -d '_' -f '1')
   # ejecutar SortMeRNA
   sortmerna \
   --reads TRIMMING/${lectura_1}.trim.fastq.gz \ # lectura fwd
   --reads TRIMMING/${lectura_2}.trim.fastq.gz \ # lectura rev
   --ref ${db_18s} \ # base de datos
   --ref ${db_28s} \ # base de datos
   --workdir ${DIR}/${lec} \ # asignar directorio de resultados
   --aligned ${DIR}/${lec}_rRNA \ # correspondientes a rRNAs
   --other ${DIR}/${lec}_non_rRNA \ # correspondientes a no rRNAs
   --out2 True \ # separa lecturas pareadas en diferentes archivos (fwd y rev)
   --sout True \ # genera cuatro archivos de salida (singles y paired)
   --task 4 \ # hacer todos los analisis
   --threads $(nproc) \ # usa todos los nucleos disponibles
   --fastx \ # resultado en formato fastq
   --log -v # mostrar avance y crear log
done

