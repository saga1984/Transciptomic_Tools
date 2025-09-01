#!/bin/bash

cat descarga_transcriptoma_chino.txt | while read liga; do
   wget ${liga}
done
