#!/bin/bash

#
#
#

# for loop para R1
for r1 in ./*_1.fastq.gz; do
   # crear variable para R2
   r2=${r1/_1./_2.}
   # crear variable para cond
   cond=$(basename ${r1} | cut -d '.' -f '1')
   # ejecutar bbmerge
   bbmerge.sh in1=${r1} in2=${r2} outa=adapters_${cond}.fa
done
