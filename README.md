# De novo RNA-seq Bash Pipeline (Trinity → Trinotate)

End-to-end shell scripts for **de novo transcriptome** analysis on Linux/HPC, aimed at **non-model species**. From SRA download and QC, through trimming, rRNA removal, **Trinity** assembly & stats, ORF prediction and functional annotation with **Trinotate** stack, quantification, and handy utilities.

---

## Features

* SRA → FASTQ download
* Pre/post-trim QC (FastQC/MultiQC-style reports)
* Adapter/quality trimming (Trimmomatic or Trim Galore + Cutadapt)
* Optional rRNA depletion (SortMeRNA)
* **Trinity** de novo assembly + assembly statistics
* ORF prediction (**TransDecoder**)
* Functional annotation (**BLAST+**, **HMMER**, **SignalP**, **TMHMM**, **eggNOG-mapper**) for **Trinotate**
* Abundance estimation & matrices
* Utilities (bam2fastq, Kraken2, dataset helpers)

---

## Repository layout (scripts)

| Order | Script                                                  | Purpose                                      |
| ----- | ------------------------------------------------------- | -------------------------------------------- |
| 0     | `0_descarga_lecturas_sra2fastq.sh`                      | Download reads (SRA → FASTQ)                 |
| 1     | `1_estadisticas_lecturas.sh`                            | Pre-trim read QC                             |
| 2     | `2_limpieza_lecturas_TrimmomaticPE.sh`                  | PE trimming with Trimmomatic                 |
| 2a    | `2_limpieza_lecturas_trim_galore.sh`                    | Alternative trimming with Trim Galore        |
| 2b    | `2.2_buscar_adaptadores_TrimmomaticPE.sh`               | Adapter search/preview for Trimmomatic       |
| 2\*   | `2_optional_SortMeRNA.sh`                               | Optional rRNA read removal                   |
| 3     | `3_estadisticas_lecturas_posttrimming_TrimmomaticPE.sh` | Post-trim QC                                 |
| 4     | `4_trinity_generate_samples_file.sh`                    | Build Trinity “samples\_file”                |
| 4.2   | `4.2_trinity_generate_samples_file_rename.sh`           | Same as 4 with renaming                      |
| 5     | `5_ensamble_de_novo_transcriptoma.sh`                   | **Trinity** assembly                         |
| 5.2   | `5.2_estadisticas_ensambles_trinity.sh`                 | Assembly metrics (N50, etc.)                 |
| 7.1   | `7.1_prediccion_proteinas_transdecoder_trinotate.sh`    | **TransDecoder** ORFs                        |
| 7.2   | `7.2_prediccion_proteinas_blast_trinotate.sh`           | BLAST searches                               |
| 7.3   | `7.3_prediccion_proteinas_hmmer_trinotate.sh`           | HMMER/PFAM                                   |
| 7.4   | `7.4_prediccion_proteinas_signalp_trinotate.sh`         | SignalP                                      |
| 7.5   | `7.5_prediccion_proteinas_tmhmm_trinotate.sh`           | TMHMM                                        |
| 7.6   | `7.6_prediccion_proteinas_eggnogmapper_trinotate.sh`    | eggNOG-mapper                                |
| —     | `abundancia_transcritos.sh`                             | Quantify expression by sample                |
| —     | `abundancia_transcritos_matriz.sh`                      | Build count/TPM matrices                     |
| —     | `bam2fastq.sh`                                          | Convert BAM → FASTQ                          |
| —     | `download_chinese_transcriptome.sh`                     | Example dataset helper                       |
| —     | `kraken2_SPAdes_incompleto.sh`                          | (Utility; draft) contamination/SPAdes helper |

> **Note:** See the header of each script for variables/paths to edit (THREADS, RAM, adapters, databases, etc.).

---

## Requirements

Install the tools you plan to use (via conda/apt/module system):

* **Core:** bash, GNU coreutils, awk, sed, parallel
* **I/O & QC:** SRA-Toolkit, FastQC, (MultiQC optional)
* **Trimming:** Trimmomatic *or* Trim Galore + Cutadapt
* **rRNA:** SortMeRNA (optional)
* **Assembly:** Trinity (plus Java, Perl deps)
* **Quantification:** (depends on your script config; e.g., Salmon or RSEM)
* **Annotation:** TransDecoder, BLAST+, HMMER, SignalP, TMHMM, eggNOG-mapper, Trinotate + SQLite
* **Taxonomy (optional):** Kraken2
* **Assembler (optional utility):** SPAdes

Recommended: create a conda env and add all tools to `$PATH`.

---

## Quick start

```bash
git clone <your-repo-url>
cd your-repo
chmod +x *.sh

# 0) Download reads
./0_descarga_lecturas_sra2fastq.sh

# 1) Pre-trim QC
./1_estadisticas_lecturas.sh

# 2) Choose ONE trimming route
./2_limpieza_lecturas_TrimmomaticPE.sh
# or
./2_limpieza_lecturas_trim_galore.sh

# Optional: rRNA removal
./2_optional_SortMeRNA.sh

# 3) Post-trim QC
./3_estadisticas_lecturas_posttrimming_TrimmomaticPE.sh

# 4) Prepare Trinity samples file
./4_trinity_generate_samples_file.sh

# 5) Trinity assembly + stats
./5_ensamble_de_novo_transcriptoma.sh
./5.2_estadisticas_ensambles_trinity.sh

# 7) ORFs & annotations (Trinotate stack)
./7.1_prediccion_proteinas_transdecoder_trinotate.sh
./7.2_prediccion_proteinas_blast_trinotate.sh
./7.3_prediccion_proteinas_hmmer_trinotate.sh
./7.4_prediccion_proteinas_signalp_trinotate.sh
./7.5_prediccion_proteinas_tmhmm_trinotate.sh
./7.6_prediccion_proteinas_eggnogmapper_trinotate.sh

# Quantification and matrices
./abundancia_transcritos.sh
./abundancia_transcritos_matriz.sh
```

Each script writes results to a dated/project subfolder (configured at the top of the script). Inspect logs for parameters and versions.

---

## Configuration

* Open the script you’ll run and set:

  * `THREADS`, `MAX_MEM`, input/output directories
  * adapter file paths (Trimmomatic) or `--illumina` presets (Trim Galore)
  * database paths for BLAST/HMMER/eggNOG/Trinotate
* If using HPC, wrap calls with your scheduler (e.g., `sbatch -c 16 --mem=64G`).

---

## Typical project layout

```
project/
 ├─ data/fastq/                  # input FASTQ
 ├─ qc/                          # FastQC/MultiQC
 ├─ trim/                        # cleaned reads
 ├─ rrna_filtered/               # (optional)
 ├─ trinity/                     # assembly + stats
 ├─ transdecoder/                # ORFs
 ├─ annotation/                  # BLAST/HMMER/SignalP/TMHMM/eggNOG
 ├─ quant/                       # abundance + matrices
 └─ logs/
```

---

## Tips & troubleshooting

* **Memory errors (Trinity):** reduce `--CPU`, increase `--max_memory`, or use stranded-mode flags correctly.
* **Adapter/quality issues:** preview with `2.2_buscar_adaptadores_TrimmomaticPE.sh`, then adjust trimming params.
* **Databases not found:** verify environment variables/paths; many annotators require large DB downloads.
* **Non-model species:** prefer protein-level annotation (BLASTp vs SwissProt/UniRef + PFAM/HMMER + eggNOG).

---

## Citations

Please cite the tools you use: **Trinity**, **TransDecoder**, **Trinotate**, **BLAST+**, **HMMER/PFAM**, **SignalP**, **TMHMM**, **eggNOG-mapper**, **Kraken2**, etc., along with this repository.

---

## License

Choose a license (e.g., MIT) and add it as `LICENSE`.

---

## Contributing

Issues and PRs are welcome. Please describe datasets, exact command lines, tool versions, and logs to help reproduce problems.

---

## Acknowledgments

Thanks to the authors of Trinity, Trinotate, and the broader RNA-seq community for the underlying tools and best practices.

## 👩‍💻 Author

Developed with ❤️ in Bash/Shell by [LinkedIn](https://www.linkedin.com/in/santiagovalentingalvangordillo) | [ORCID](https://orcid.org/0000-0001-6609-5661)   
