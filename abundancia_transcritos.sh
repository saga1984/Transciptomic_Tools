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
   align_and_estimate_abundance.pl --transcripts TRINITY/Trinity.fasta --seqType fq --SS_lib_type FR --samples_file Trinity_samples_file.txt \
      --est_method kallisto --gene_trans_map TRINITY/Trinity.fasta.gene_trans_map --prep_reference --thread_count 40

# de lo contrario
else
    echo "Error: exit status $?"
fi

# desactivar entorno de conda
conda deactivate


################### mover directorios de resultados #########################

# crear directorio
mkdir KALLISTO

# mover archivos de resultados
mv -v ./con_*rep[123] KALLISTO
