#!/bin/bash

#
# prediccion de peptido señal para Trinotate
#

# definir variables de inputs
trinity="/home/santi/transcriptoma_Preplicatum/FASTQ/TRINITY/Trinity.fasta"
transdecoder_pep="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER/Trinity.fasta.transdecoder_dir/longest_orfs.pep"
transdecoder_pep_complete_only="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER_COMPLETE_ONLY/Trinity.fasta.transdecoder_dir/longest_orfs.pep"

# definir directorio de resultados
DIROUT="EGGNOG"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIROUT} ]]; then
   # crear directorio
   mkdir ${DIROUT}

   # nucleotidos
   emapper.py -i ${trinity} --output_dir ${DIROUT} --output nucl --itype CDS --cpu 0  --override --translate

   # solo proteinas completas
   emapper.py -i ${transdecoder_pep} --output_dir ${DIROUT} --output pep --itype proteins --cpu 0  --override

   # todas las proteinas (incluyendo truncas)
   emapper.py -i ${transdecoder_pep_complete_only} --output_dir ${DIROUT} --output pep_complete --itype proteins --cpu 0  --override
fi

