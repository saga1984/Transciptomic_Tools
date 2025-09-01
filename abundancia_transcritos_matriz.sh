#!/bin/bash

#
# este script realiza la estimacion de abundancia de transcritps,
# se ejecuta desde el directotio de archivos FASTQ
#

# activar trinity
conda activate Trinity_v2.9

# si el entorno de conda se activa exitosamente entonces
if [[ $? -eq 0 ]]; then
   echo -e "el entorno de conda de " $(Trinity --version | sed -n '1p') "fue activado exitosamente"

   # ejecutar script de Trinity (si Trinity se encuentra en  conda llamar el entorno primero)
   abundance_estimates_to_matrix.pl --est_method kallisto --gene_trans_map TRINITY/Trinity.fasta.gene_trans_map \
      --out_prefix kallisto_matrix --name_sample_by_basedir $(echo "$(ls -d KALLISTO/*/*.tsv)")

# de lo contrario
else
    echo "Error: exit status $?"
fi

# desactivar entorno de conda
conda deactivate

##################### mover archivos #######################

# mover archivos de resultados
mv -v ./kallisto_matrix.* ./KALLISTO
