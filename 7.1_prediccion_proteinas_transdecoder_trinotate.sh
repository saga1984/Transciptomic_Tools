#!/bin/bash

#
# Obtiene prediccion in silico de proteinas a partir de un ensamble de novo (usando Trinity)
# Este script se ejectuta en el directorio donde existen los archivos FASTQ
#

# definir directorio de resultados
DIR="TRANSDECODER"
DIRLONG="TRANSDECODER_COMPLETE_ONLY"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIR} ]]; then
   mkdir ${DIR}
   # obtener proinas incompletas
   TransDecoder.LongOrfs -t TRINITY/Trinity.fasta \
      --gene_trans_map TRINITY/Trinity.fasta.gene_trans_map \
      --output_dir ${DIR}
fi

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIRLONG} ]]; then
   mkdir ${DIRLONG}
   # obtener solo proteinas completas
   TransDecoder.LongOrfs --complete_orfs_only -t TRINITY/Trinity.fasta \
      --gene_trans_map TRINITY/Trinity.fasta.gene_trans_map \
      --output_dir ${DIRLONG}
fi
