#!/bin/bash

#
# prediccion de dominios transmembranales para Trinotate
#

# definir directorio de resultados
DIROUT="TMHMM"

# definir variable de bases de datos
transdecoder_pep="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER/Trinity.fasta.transdecoder_dir/longest_orfs.pep"
transdecoder_pep_complete_only="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER_COMPLETE_ONLY/Trinity.fasta.transdecoder_dir/longest_orfs.pep"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIROUT} ]]; then
   # crear directorio
   mkdir ${DIROUT}

   # proteinas totales (truncas), long
   tmhmm < ${transdecoder_pep} > ${DIROUT}/tmhmm_long.tsv
   # solo proteinas completas, long
   tmhmm < ${transdecoder_pep_complete_only} > ${DIROUT}/tmhmm_long_complete.tsv

   # proteinas totales (truncas), short
   tmhmm --short < ${transdecoder_pep} > ${DIROUT}/tmhmm_short.tsv
   # solo proteinas completas, short
   tmhmm --short < ${transdecoder_pep_complete_only} > ${DIROUT}/tmhmm_short_complete.tsv
fi
