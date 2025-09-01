#!/bin/bash

#
# Obtiene prediccion in silico de proteinas a partir de un ensamble de novo (usando Trinity)
# Este script se ejectuta en el directorio donde existen los archivos FASTQ
#

# definir data base
uniprot_sprot_pep="/home/santi/programas_bioinformaticos/Trinotate_v3.2/uniprot_sprot.pep"

# definir archivos de entrada
transdecoder_pep="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER/Trinity.fasta.transdecoder_dir/longest_orfs.pep"
transdecoder_pep_complete_only="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER_COMPLETE_ONLY/Trinity.fasta.transdecoder_dir/longest_orfs.pep"

# definir directorio de resultados
DIRX="BLASTX"
DIRP="BLASTP"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIRX} ]]; then
   # crear directorio
   mkdir ${DIRX}
   # ejecutar blastx
   blastx -query TRINITY/Trinity.fasta -db "${uniprot_sprot_pep}" -num_threads 40 -max_target_seqs 1 -evalue 1e-3 -outfmt 6 > ${DIRX}/blastx_outfmt6.tsv
fi

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIRP} ]]; then
   # crear directorio
   mkdir ${DIRP}

   # solo proteinas completas
   blastp -query "${transdecoder_pep_complete_only}" -db "${uniprot_sprot_pep}" -num_threads 40 -max_target_seqs 1 -evalue 1e-3 -outfmt 6 > ${DIRP}/blastp_complete_only_outfmt6.tsv

   # transdecoder proteinas truncas (default)
   blastp -query "${transdecoder_pep}" -db "${uniprot_sprot_pep}" -num_threads 40 -max_target_seqs 1 -evalue 1e-3 -outfmt 6 > ${DIRP}/blastp_outfmt6.tsv
fi
