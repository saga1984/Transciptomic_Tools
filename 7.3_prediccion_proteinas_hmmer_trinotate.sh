#!/bin/bash

# definir directorio de resultados
DIROUT="HMMER"

# definir variable de bases de datos
pfams="/home/santi/programas_bioinformaticos/Trinotate_v3.2/Pfam-A.hmm"
transdecoder_pep="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER/Trinity.fasta.transdecoder_dir/longest_orfs.pep"
transdecoder_pep_complete_only="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER_COMPLETE_ONLY/Trinity.fasta.transdecoder_dir/longest_orfs.pep"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIROUT} ]]; then
   # crear directorio
   mkdir ${DIROUT}

   # prediccion por homologia usando modelos ocultos de Marcov proteinas completas
   hmmscan --cpu 40 --domtblout ${DIROUT}/pfam_complete_domtblout.txt ${pfams} ${transdecoder_pep_complete_only}

   # prediccion por homologia usando modelos ocultos de Marcov
   hmmscan --cpu 40 --domtblout ${DIROUT}/pfam_domtblout.txt ${pfams} ${transdecoder_pep}
fi
