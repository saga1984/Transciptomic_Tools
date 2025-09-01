#!/bin/bash

#
# prediccion de peptido señal para Trinotate
#

# definir variables de inputs
transdecoder_pep="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER/Trinity.fasta.transdecoder_dir/longest_orfs.pep"
transdecoder_pep_complete_only="/home/santi/transcriptoma_Preplicatum/FASTQ/TRANSDECODER_COMPLETE_ONLY/Trinity.fasta.transdecoder_dir/longest_orfs.pep"

# definir directorio de resultados
DIROUT="SIGNALP"

# si el directorio no existe crealo y ejecuta transdecoder
if [[ ! -d ${DIROUT} ]]; then
   # crear directorio
   mkdir ${DIROUT}

   # solo proteinas completas
   signalp -fasta ${transdecoder_pep} -prefix 'signalp' -gff3 -mature > ${DIROUT}/signalp_out.log 2> ${DIROUT}/signalp.err
   #signalp6 --fastafile ${transdecoder_pep} --organism eukarya --output_dir ${DIROUT} --format txt --mode fast

   # todas las proteinas (incluyendo truncas)
   signalp -fasta ${transdecoder_pep_complete_only} -prefix 'signalp_complete' -gff3 -mature > ${DIROUT}/signalp_complete_out.log 2> ${DIROUT}/signalp_complete.err
   #signalp6 --fastafile ${transdecoder_pep_complete_only} --organism eukarya --output_dir ${DIROUT} --format txt --mode fast
fi

# mover todo a OUTDIR
 mv -v signalp_* ${DIROUT}
