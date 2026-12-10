{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-standard-flow",
    "command": "taf-rnaseq-standard-flow",
    "version": "0.3.0-r1",
    "repository": "https://github.com/taffish/rnaseq-standard-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "One callable umbrella Flow supports three reference-mode usages and one explicit de novo transcript-level usage.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-standard-flow"
  ],
  "label": "Compare expression using a reference genome or assembled transcripts",
  "doc": "Supply a FASTQ sheet, sample metadata, design, contrast and dedicated output directory. Default reference mode also requires genome FASTA, matching annotation and a local GMT, and can add the alignment/count route. Explicit denovo mode uses a local protein FASTA and protein-to-GO mapping instead. Its counts and enrichment use assembled transcript identifiers. Open 04_reports/rnaseq_report.html for the main report and its embedded materials. Keep the full result tree for original downloads, fallback assets and the adjacent guide. Read paths inside a sample sheet resolve from the sheet directory; stage the paired files accordingly. Native help, version, compile and -- are launcher controls. Expert users may add empty-by-default native argument blocks for selected child steps. The ordinary resource fields and basic examples use named options only.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@index-agat-convert-step: → rnaseq-index-flow 0.2.0-r1 / @agat-convert-step: → agat 1.7.0-r1 / agat_convert_sp_gxf2gxf.pl\n@index-gffread-gtf-step: → rnaseq-index-flow 0.2.0-r1 / @gffread-gtf-step: → gffread 0.12.9-r1 / gffread\n@index-gffread-transcripts-step: → rnaseq-index-flow 0.2.0-r1 / @gffread-transcripts-step: → gffread 0.12.9-r1 / gffread\n@index-salmon-index-step: → rnaseq-index-flow 0.2.0-r1 / @salmon-index-step: → salmon 1.11.4-r1 / salmon index\n@index-kallisto-index-step: → rnaseq-index-flow 0.2.0-r1 / @kallisto-index-step: → kallisto 0.52.0-r1 / kallisto index\n@index-hisat2-build-step: → rnaseq-index-flow 0.2.0-r1 / @hisat2-build-step: → hisat2 2.2.2-r2 / hisat2-build\n@expression-fastqc-pe-step: → rnaseq-expression-flow 0.2.0-r1 / @fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@expression-fastqc-se-step: → rnaseq-expression-flow 0.2.0-r1 / @fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@expression-fastp-pe-step: → rnaseq-expression-flow 0.2.0-r1 / @fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@expression-fastp-se-step: → rnaseq-expression-flow 0.2.0-r1 / @fastp-se-step: → fastp 1.3.3-r3 / fastp\n@expression-salmon-quant-pe-step: → rnaseq-expression-flow 0.2.0-r1 / @salmon-quant-pe-step: → salmon 1.11.4-r1 / salmon quant\n@expression-salmon-quant-se-step: → rnaseq-expression-flow 0.2.0-r1 / @salmon-quant-se-step: → salmon 1.11.4-r1 / salmon quant\n@expression-tximport-step: → rnaseq-expression-flow 0.2.0-r1 / @tximport-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-tximport\n@expression-salmon-quantmerge-counts-step: → rnaseq-expression-flow 0.2.0-r1 / @salmon-quantmerge-counts-step: → salmon 1.11.4-r1 / salmon quantmerge\n@expression-salmon-quantmerge-tpm-step: → rnaseq-expression-flow 0.2.0-r1 / @salmon-quantmerge-tpm-step: → salmon 1.11.4-r1 / salmon quantmerge\n@expression-multiqc-step: → rnaseq-expression-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@alignment-fastp-pe-step: → rnaseq-alignment-flow 0.2.0-r1 / @fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@alignment-fastp-se-step: → rnaseq-alignment-flow 0.2.0-r1 / @fastp-se-step: → fastp 1.3.3-r3 / fastp\n@alignment-hisat2-align-pe-step: → rnaseq-alignment-flow 0.2.0-r1 / @hisat2-align-pe-step: → hisat2 2.2.2-r2 / hisat2\n@alignment-hisat2-align-se-step: → rnaseq-alignment-flow 0.2.0-r1 / @hisat2-align-se-step: → hisat2 2.2.2-r2 / hisat2\n@alignment-samtools-sort-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-sort-step: → samtools 1.23.1-r1 / samtools sort\n@alignment-samtools-index-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-index-step: → samtools 1.23.1-r1 / samtools index\n@alignment-samtools-quickcheck-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@alignment-samtools-flagstat-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-flagstat-step: → samtools 1.23.1-r1 / samtools flagstat\n@alignment-samtools-idxstats-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-idxstats-step: → samtools 1.23.1-r1 / samtools idxstats\n@alignment-samtools-mapq-filter-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-mapq-filter-step: → samtools 1.23.1-r1 / samtools view\n@alignment-samtools-mapq-index-step: → rnaseq-alignment-flow 0.2.0-r1 / @samtools-mapq-index-step: → samtools 1.23.1-r1 / samtools index\n@alignment-multiqc-step: → rnaseq-alignment-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@alignment-qc-samtools-quickcheck-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@alignment-qc-gffread-bed-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @gffread-bed-step: → gffread 0.12.9-r1 / gffread\n@alignment-qc-samtools-flagstat-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @samtools-flagstat-step: → samtools 1.23.1-r1 / samtools flagstat\n@alignment-qc-samtools-idxstats-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @samtools-idxstats-step: → samtools 1.23.1-r1 / samtools idxstats\n@alignment-qc-rseqc-bam-stat-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @rseqc-bam-stat-step: → rseqc 5.0.4-r2 / bam_stat.py\n@alignment-qc-rseqc-infer-experiment-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @rseqc-infer-experiment-step: → rseqc 5.0.4-r2 / infer_experiment.py\n@alignment-qc-rseqc-read-distribution-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @rseqc-read-distribution-step: → rseqc 5.0.4-r2 / read_distribution.py\n@alignment-qc-qualimap-rnaseq-pe-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @qualimap-rnaseq-pe-step: → qualimap 2.3-r1 / qualimap rnaseq\n@alignment-qc-qualimap-rnaseq-se-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @qualimap-rnaseq-se-step: → qualimap 2.3-r1 / qualimap rnaseq\n@alignment-qc-multiqc-step: → rnaseq-alignment-qc-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@count-samtools-quickcheck-step: → rnaseq-count-flow 0.2.0-r1 / @samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@count-featurecounts-step: → rnaseq-count-flow 0.2.0-r1 / @featurecounts-step: → subread 2.1.1-r2 / featureCounts\n@count-multiqc-step: → rnaseq-count-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@denovo-assembly-fastqc-pe-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@denovo-assembly-fastqc-se-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@denovo-assembly-fastp-pe-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@denovo-assembly-fastp-se-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @fastp-se-step: → fastp 1.3.3-r3 / fastp\n@denovo-assembly-trinity-assembly-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @trinity-assembly-step: → trinity 2.15.2-r2 / Trinity\n@denovo-assembly-rnaspades-assembly-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @rnaspades-assembly-step: → spades 4.2.0-r1 / rnaspades.py\n@denovo-assembly-seqkit-filter-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @seqkit-filter-step: → seqkit 2.13.0-r2 / seqkit seq\n@denovo-assembly-seqkit-stats-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @seqkit-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@denovo-assembly-busco-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @busco-step: → busco 6.0.0-r2 / busco\n@denovo-assembly-multiqc-step: → rnaseq-denovo-assembly-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@denovo-expression-seqkit-transcript-stats-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @seqkit-transcript-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@denovo-expression-fastqc-pe-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@denovo-expression-fastqc-se-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@denovo-expression-fastp-pe-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@denovo-expression-fastp-se-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @fastp-se-step: → fastp 1.3.3-r3 / fastp\n@denovo-expression-salmon-denovo-index-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @salmon-denovo-index-step: → salmon 1.11.4-r1 / salmon index\n@denovo-expression-salmon-denovo-quant-pe-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @salmon-denovo-quant-pe-step: → salmon 1.11.4-r1 / salmon quant\n@denovo-expression-salmon-denovo-quant-se-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @salmon-denovo-quant-se-step: → salmon 1.11.4-r1 / salmon quant\n@denovo-expression-salmon-denovo-quantmerge-counts-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @salmon-denovo-quantmerge-counts-step: → salmon 1.11.4-r1 / salmon quantmerge\n@denovo-expression-salmon-denovo-quantmerge-tpm-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @salmon-denovo-quantmerge-tpm-step: → salmon 1.11.4-r1 / salmon quantmerge\n@denovo-expression-multiqc-step: → rnaseq-denovo-expression-flow 0.2.0-r1 / @multiqc-step: → multiqc 1.35-r2 / multiqc\n@denovo-annotation-seqkit-transcript-stats-step: → rnaseq-denovo-annotation-flow 0.2.0-r1 / @seqkit-transcript-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@denovo-annotation-transdecoder-longorfs-step: → rnaseq-denovo-annotation-flow 0.2.0-r1 / @transdecoder-longorfs-step: → transdecoder 6.0.0-r1 / TransDecoder.LongOrfs\n@denovo-annotation-transdecoder-predict-step: → rnaseq-denovo-annotation-flow 0.2.0-r1 / @transdecoder-predict-step: → transdecoder 6.0.0-r1 / TransDecoder.Predict\n@denovo-annotation-diamond-makedb-step: → rnaseq-denovo-annotation-flow 0.2.0-r1 / @diamond-makedb-step: → diamond 2.2.1-r1 / diamond makedb\n@denovo-annotation-diamond-blastp-step: → rnaseq-denovo-annotation-flow 0.2.0-r1 / @diamond-blastp-step: → diamond 2.2.1-r1 / diamond blastp\n@de-deseq2-step: → rnaseq-de-flow 0.2.0-r1 / @deseq2-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-deseq2\n@de-deseq2-shrink-step: → rnaseq-de-flow 0.2.0-r1 / @deseq2-shrink-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-deseq2\n@de-pca-step: → rnaseq-de-flow 0.2.0-r1 / @pca-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-pca\n@de-de-plot-step: → rnaseq-de-flow 0.2.0-r1 / @de-plot-step: → bioconductor-rnaseq 3.23-r1 / Rscript (interpreter options before the Flow script)\n@enrichment-enrichment-both-background-step: → rnaseq-enrichment-flow 0.2.0-r1 / @enrichment-both-background-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-enrichment-both-step: → rnaseq-enrichment-flow 0.2.0-r1 / @enrichment-both-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-enrichment-ora-background-step: → rnaseq-enrichment-flow 0.2.0-r1 / @enrichment-ora-background-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-enrichment-ora-step: → rnaseq-enrichment-flow 0.2.0-r1 / @enrichment-ora-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-enrichment-gsea-step: → rnaseq-enrichment-flow 0.2.0-r1 / @enrichment-gsea-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-render-dotplot-step: → rnaseq-enrichment-flow 0.2.0-r1 / @render-dotplot-step: → enrichment-r 0.1.0-r1 / Rscript (interpreter options before the Flow script)\n@enrichment-render-extra-plots-step: → rnaseq-enrichment-flow 0.2.0-r1 / @render-extra-plots-step: → enrichment-r 0.1.0-r1 / Rscript (interpreter options before the Flow script)",
  "inputs": [
    {
      "id": "samples",
      "type": "File",
      "label": "FASTQ sample sheet",
      "doc": "Purpose: Name each sequencing library and locate its reads.\nValue: Provide a TSV with sample_id and read1, plus read2 for paired libraries. Use unique IDs made from letters, digits, underscore, hyphen or dot, such as Light1 and Shade1. Avoid the reserved directory names . and .. when naming samples.\nIf omitted: The launcher requires this argument.\nConditions: Paths inside the table resolve from the table directory. The reference both route and the de novo assembly require all libraries to be single-end or all paired-end. Mates in each de novo assembly pair must have the same record count. The pinned expression subflows can misread an empty read2 field in single-end rows; default FastQC can receive a spurious path, and sample summaries can show shifted columns. Keep the read files staged with the sheet. The examples use paired plant libraries.\nExample: fixtures/plant-paired-samples.tsv can list Light1, Light2, Shade1 and Shade2 with paths such as reads/Light1_R1.fastq.gz.",
      "inputBinding": {
        "position": 1,
        "prefix": "--samples"
      },
      "taffish:cli": {
        "long": "--samples",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "mode",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "reference",
            "denovo"
          ]
        }
      ],
      "label": "Input and analysis mode",
      "doc": "Purpose: Choose reference-based gene quantification or explicit de novo transcript analysis.\nValue: reference requires a genome, matching annotation and GMT. denovo requires a local protein FASTA and protein-to-GO TSV.\nIf omitted: The native Flow uses reference.\nConditions: Omitting the genome cannot select de novo. All modes still need samples, metadata, design, contrast and outdir.\nExample: denovo selects the no-reference classroom plant analysis.",
      "inputBinding": {
        "position": 2,
        "prefix": "--mode"
      },
      "taffish:cli": {
        "long": "--mode",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "reference"
      }
    },
    {
      "id": "genome",
      "type": "File?",
      "label": "Reference genome FASTA",
      "doc": "Purpose: Build the transcript reference and the indexes needed by the chosen routes.\nValue: Provide a readable, locally available genome FASTA.\nIf omitted: Required for reference mode, including when mode is omitted. Omit this input in de novo mode.\nConditions: The first header token of each referenced contig must match the sequence name in the annotation. Supply matching releases. Supply this only for reference mode.\nExample: fixtures/plant-genome.fa contains the teaching reference.",
      "inputBinding": {
        "position": 3,
        "prefix": "--genome"
      },
      "taffish:cli": {
        "long": "--genome",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "annotation",
      "type": "File?",
      "label": "Gene annotation",
      "doc": "Purpose: Define the annotated transcripts and map their expression to genes.\nValue: Provide a readable GFF3 or GTF matching the genome.\nIf omitted: Required for reference mode, including when mode is omitted. Omit this input in de novo mode.\nConditions: Contig names must match the genome. The index subflow produces reference annotations and a transcript-to-gene mapping that must agree with the offline gene sets. Supply this only for reference mode.\nExample: fixtures/plant-genes.gff3 accompanies the teaching genome.",
      "inputBinding": {
        "position": 4,
        "prefix": "--annotation"
      },
      "taffish:cli": {
        "long": "--annotation",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "metadata",
      "type": "File",
      "label": "DE sample metadata",
      "doc": "Purpose: Associate each count-matrix sample with experimental factors.\nValue: Provide a readable TSV whose sample column identifies each sample exactly once. Default column name is sample.\nIf omitted: The launcher requires this argument.\nConditions: Use the same sample names as the count matrix and include all model variables. The pinned DE subflow requires at least two samples in each contrast group and at least two input features (genes for reference analysis or assembled transcript rows for de novo analysis). Additional columns in the FASTQ sheet do not define the DE design.\nExample: fixtures/plant-metadata.tsv can label Light1 and Light2 as light and Shade1 and Shade2 as shade in condition.",
      "inputBinding": {
        "position": 5,
        "prefix": "--metadata"
      },
      "taffish:cli": {
        "long": "--metadata",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "design",
      "type": "string",
      "label": "DESeq2 design formula",
      "doc": "Purpose: Choose the model for comparing expression across the libraries.\nValue: Pass the formula as one string beginning with ~. Shell callers must keep spaces in a single argument.\nIf omitted: The launcher requires this argument.\nConditions: Use metadata columns with an estimable design and biological replication. The leading character is checked here; actual model fitting happens downstream.\nExample: ~ condition models the four teaching libraries by light condition.",
      "inputBinding": {
        "position": 6,
        "prefix": "--design"
      },
      "taffish:cli": {
        "long": "--design",
        "origin": "local"
      }
    },
    {
      "id": "contrast",
      "type": "string",
      "label": "DESeq2 comparison",
      "doc": "Purpose: Choose the factor and the numerator and denominator levels.\nValue: Provide a single factor:numerator:denominator string with three nonempty components.\nIf omitted: The launcher requires this argument.\nConditions: The factor must be in the design and the two levels must exist in metadata. Positive log2 fold change indicates higher expression in the numerator.\nExample: condition:shade:light compares the shade-grown plants with the light-grown plants.",
      "inputBinding": {
        "position": 7,
        "prefix": "--contrast"
      },
      "taffish:cli": {
        "long": "--contrast",
        "origin": "local"
      }
    },
    {
      "id": "gene_sets",
      "type": "File?",
      "label": "Offline gene sets (GMT)",
      "doc": "Purpose: Supply the categories used for over-representation and ranked enrichment.\nValue: Provide a readable tab-separated GMT with set name, description and member gene IDs.\nIf omitted: Required for reference mode, including when mode is omitted. Omit this input in de novo mode.\nConditions: Use the same gene ID namespace as the annotation and DE gene lists. At least one set row is required. Each nonempty enrichment input list must share at least one ID with the GMT. An empty significant list can be accompanied by a valid ranking. De novo mode derives its own GMT and rejects this argument.\nExample: fixtures/plant-pathways.gmt contains local gene sets for the teaching reference.",
      "inputBinding": {
        "position": 8,
        "prefix": "--gene-sets"
      },
      "taffish:cli": {
        "long": "--gene-sets",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "background",
      "type": "File?",
      "label": "Optional gene universe",
      "doc": "Purpose: Restrict the DE lists supplied to enrichment and provide the ORA background.\nValue: Provide a readable single-column list of gene IDs. A first-column gene_id header is recognized.\nIf omitted: In reference mode, enrichment uses the subflow’s default universe. In de novo mode the generated transcript background is always used.\nConditions: The two DE lists are filtered by their first columns. At least one ranked row must remain. Original DE files stay in the DE tree. De novo mode rejects an explicit background and always applies its generated transcript background.\nExample: fixtures/plant-universe.tsv lists the reference genes eligible in this teaching comparison.",
      "inputBinding": {
        "position": 9,
        "prefix": "--background"
      },
      "taffish:cli": {
        "long": "--background",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "protein_db",
      "type": "File?",
      "label": "Local teaching protein FASTA",
      "doc": "Purpose: Supply an external plant protein resource selected before analysis for local homology annotation.\nValue: Use a readable protein FASTA with headers whose first-token subject IDs match the local GO mapping. A prebuilt DIAMOND database is not this input format.\nIf omitted: Required for explicit de novo mode. No resource of this type is needed for reference mode.\nConditions: Choose the external protein reference together with its matching annotation map. Neither is produced by sequencing the study samples. Required in de novo mode. In reference mode this path can be present in the run record but is not checked or consumed. The Flow downloads no protein resource.\nExample: fixtures/leaf-teaching-proteins.faa represents a local curated plant teaching resource.",
      "inputBinding": {
        "position": 10,
        "prefix": "--protein-db"
      },
      "taffish:cli": {
        "long": "--protein-db",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "go_map",
      "type": "File?",
      "label": "Local protein-to-GO map",
      "doc": "Purpose: Supply the external annotation table paired with the selected plant protein FASTA for de novo enrichment.\nValue: Supply a tab-separated table with subject_id and go_id. go_name and namespace are optional; term_name and ontology are accepted aliases.\nIf omitted: Required for explicit de novo mode. No resource of this type is needed for reference mode.\nConditions: At least one usable subject/term pair must be present. Subject IDs must match protein FASTA IDs and at least one annotated transcript must yield a GO set for the umbrella to continue. In reference mode this path is unused.\nExample: fixtures/leaf-teaching-protein-go.tsv maps the local teaching protein IDs to terms.",
      "inputBinding": {
        "position": 11,
        "prefix": "--go-map"
      },
      "taffish:cli": {
        "long": "--go-map",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated result directory",
      "doc": "Purpose: Collect the reference, per-module outputs, plots, provenance and top-level report.\nValue: Choose a fresh path. Use a new relative directory in the CWL working area for portable Directory output.\nIf omitted: The launcher requires this argument.\nConditions: Native absolute paths are supported. Empty, current-directory, parent-directory and root literals are refused. Existing paths need --force and must be directories. A later failure can leave a partial tree.\nExample: plant-shade-report/04_reports/rnaseq_report.html is the first report for outdir plant-shade-report.",
      "inputBinding": {
        "position": 12,
        "prefix": "--outdir"
      },
      "taffish:cli": {
        "long": "--outdir",
        "origin": "local",
        "short": "-o"
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "threads",
      "type": "int?",
      "label": "Worker threads",
      "doc": "Purpose: Set the thread count for supported reference or de novo subflows.\nValue: Supply a positive integer.\nIf omitted: The native Flow uses 2.\nConditions: Passed to indexing, expression, alignment, QC and counting when selected, and to de novo assembly, expression and annotation. The DE, enrichment and reporting calls do not receive this option.\nExample: 2 requests two threads for supported stages.",
      "inputBinding": {
        "position": 13,
        "prefix": "--threads"
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "route",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "salmon",
            "both"
          ]
        }
      ],
      "label": "Analysis route",
      "doc": "Purpose: Choose whether to add the genome alignment branch to reference analysis.\nValue: salmon is the only route for de novo analysis. In reference mode salmon runs index, expression, DE, enrichment and reports; both adds HISAT2, alignment QC and featureCounts.\nIf omitted: The native Flow uses salmon.\nConditions: The both route requires reference mode and a homogeneous sample layout. Its DE matrix stays Salmon unless de-source is changed.\nExample: both retains the expression matrix and also produces alignment/count results.",
      "inputBinding": {
        "position": 14,
        "prefix": "--route"
      },
      "taffish:cli": {
        "long": "--route",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "salmon"
      }
    },
    {
      "id": "de_source",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "salmon",
            "featurecounts"
          ]
        }
      ],
      "label": "Count matrix for DE",
      "doc": "Purpose: Choose the reference-mode DE matrix, or retain the sole supported de novo value.\nValue: Choose salmon or featurecounts.\nIf omitted: The native Flow uses salmon.\nConditions: featurecounts needs reference mode and route both. De novo requires salmon and passes transcript_counts.tsv to DE.\nExample: featurecounts uses count/03_results/matrices/gene_counts.tsv on the both route.",
      "inputBinding": {
        "position": 15,
        "prefix": "--de-source"
      },
      "taffish:cli": {
        "long": "--de-source",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "salmon"
      }
    },
    {
      "id": "library_type",
      "type": "string?",
      "label": "Salmon library type",
      "doc": "Purpose: Configure the Salmon quantification library type.\nValue: Supply A for automatic inference, or a Salmon library code supported by the reads.\nIf omitted: The native Flow uses A.\nConditions: This controls Salmon quantification. Alignment, counting and alignment QC each have their own strand settings.\nExample: A leaves the library type to Salmon.",
      "inputBinding": {
        "position": 16,
        "prefix": "--library-type"
      },
      "taffish:cli": {
        "long": "--library-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "A"
      }
    },
    {
      "id": "indexer",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "salmon",
            "both"
          ]
        }
      ],
      "label": "Transcript indexes",
      "doc": "Purpose: Choose which transcript indexes to build from the reference.\nValue: salmon builds a Salmon index; both adds a Kallisto index.\nIf omitted: The native Flow uses salmon.\nConditions: Only reference mode builds these indexes. The separate route controls the HISAT2 genome index. De novo accepts the enum but does not pass it to the assembly or expression stages.\nExample: both prepares both transcript indexes while leaving the analysis route unchanged.",
      "inputBinding": {
        "position": 17,
        "prefix": "--indexer"
      },
      "taffish:cli": {
        "long": "--indexer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "salmon"
      }
    },
    {
      "id": "kmer",
      "type": "int?",
      "label": "Index k-mer length",
      "doc": "Purpose: Set the Salmon index k-mer length for the reference or assembled transcriptome.\nValue: Supply a positive integer compatible with the pinned indexer and the teaching reads.\nIf omitted: The native Flow uses 31.\nConditions: The wrapper checks positivity and forwards kmer to the selected index/quantification subflow. Reference Kallisto uses its own default.\nExample: 31 uses the standard index length for the teaching data.",
      "inputBinding": {
        "position": 18,
        "prefix": "--kmer"
      },
      "taffish:cli": {
        "long": "--kmer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "31"
      }
    },
    {
      "id": "min_assigned_frags",
      "type": "int?",
      "label": "Minimum Salmon assigned fragments",
      "doc": "Purpose: Check that the Salmon quantification has enough assigned fragments.\nValue: Supply a nonnegative integer.\nIf omitted: The native Flow uses 10.\nConditions: Passed to Salmon quantification in the reference or de novo expression subflow.\nExample: 10 requests a minimum of ten assigned fragments.",
      "inputBinding": {
        "position": 19,
        "prefix": "--min-assigned-frags"
      },
      "taffish:cli": {
        "long": "--min-assigned-frags",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "10"
      }
    },
    {
      "id": "counts_from_abundance",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "no",
            "scaledTPM",
            "lengthScaledTPM",
            "dtuScaledTPM"
          ]
        }
      ],
      "label": "tximport count handling",
      "doc": "Purpose: Choose how tximport derives gene counts from abundance.\nValue: Choose no, scaledTPM, lengthScaledTPM or dtuScaledTPM.\nIf omitted: The native Flow uses no.\nConditions: Consumed by reference-mode expression even when DE uses featureCounts. The pinned gene-level tximport setup has not been verified for dtuScaledTPM. In de novo mode this enum is checked and is not forwarded.\nExample: lengthScaledTPM requests transcript-length-scaled counts.",
      "inputBinding": {
        "position": 20,
        "prefix": "--counts-from-abundance"
      },
      "taffish:cli": {
        "long": "--counts-from-abundance",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "no"
      }
    },
    {
      "id": "rna_strandness",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "F",
            "R",
            "FR",
            "RF"
          ]
        }
      ],
      "label": "HISAT2 strand mode",
      "doc": "Purpose: Select the RNA strand option for alignment.\nValue: Use none or the correct F/R option for single-end and FR/RF for paired-end libraries.\nIf omitted: The native Flow uses none.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. Match the sequencing protocol and layout.\nExample: FR describes a forward/reverse paired teaching library when that matches its preparation.",
      "inputBinding": {
        "position": 21,
        "prefix": "--rna-strandness"
      },
      "taffish:cli": {
        "long": "--rna-strandness",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "alignment_min_mapq",
      "type": "int?",
      "label": "Alignment and count MAPQ",
      "doc": "Purpose: Apply a mapping-quality cutoff to the alignment and featureCounts steps.\nValue: Supply a nonnegative integer.\nIf omitted: The native Flow uses 0.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route.\nExample: 10 requests MAPQ at least ten.",
      "inputBinding": {
        "position": 22,
        "prefix": "--alignment-min-mapq"
      },
      "taffish:cli": {
        "long": "--alignment-min-mapq",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "count_strand",
      "type": "int?",
      "label": "featureCounts strand mode",
      "doc": "Purpose: Set the strand convention for counting annotated features.\nValue: Use integer 0 for unstranded, 1 for stranded or 2 for reverse-stranded.\nIf omitted: The native Flow uses 0.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. Choose the mode from library preparation.\nExample: 0 is appropriate for an unstranded teaching sheet.",
      "inputBinding": {
        "position": 23,
        "prefix": "--count-strand"
      },
      "taffish:cli": {
        "long": "--count-strand",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "count_feature_type",
      "type": "string?",
      "label": "Feature to count",
      "doc": "Purpose: Select the GTF feature type counted by featureCounts.\nValue: Provide a nonempty identifier containing letters, digits or _.:-.\nIf omitted: The native Flow uses exon.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. It must exist in the generated annotation.\nExample: exon counts exon features.",
      "inputBinding": {
        "position": 24,
        "prefix": "--count-feature-type"
      },
      "taffish:cli": {
        "long": "--count-feature-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "exon"
      }
    },
    {
      "id": "count_attribute",
      "type": "string?",
      "label": "Count grouping attribute",
      "doc": "Purpose: Group features by an attribute in their GTF records.\nValue: Provide a nonempty attribute name containing letters, digits or _.:-.\nIf omitted: The native Flow uses gene_id.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. Its IDs should match the reporting and enrichment ID space.\nExample: gene_id groups exons by gene.",
      "inputBinding": {
        "position": 25,
        "prefix": "--count-attribute"
      },
      "taffish:cli": {
        "long": "--count-attribute",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "gene_id"
      }
    },
    {
      "id": "count_min_assigned_reads",
      "type": "int?",
      "label": "Minimum assigned count reads",
      "doc": "Purpose: Set the per-sample assigned-read check in the counting subflow.\nValue: Supply a nonnegative integer.\nIf omitted: The native Flow uses 0.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route.\nExample: 5 requests a minimum of five assigned reads.",
      "inputBinding": {
        "position": 26,
        "prefix": "--count-min-assigned-reads"
      },
      "taffish:cli": {
        "long": "--count-min-assigned-reads",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "qc_mapq",
      "type": "int?",
      "label": "Alignment QC MAPQ",
      "doc": "Purpose: Set the RSeQC mapping-quality cutoff.\nValue: Supply a nonnegative integer.\nIf omitted: The native Flow uses 30.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route.\nExample: 20 selects the QC cutoff independently of the count cutoff.",
      "inputBinding": {
        "position": 27,
        "prefix": "--qc-mapq"
      },
      "taffish:cli": {
        "long": "--qc-mapq",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "30"
      }
    },
    {
      "id": "infer_sample_size",
      "type": "int?",
      "label": "RSeQC sample size",
      "doc": "Purpose: Set how many reads infer_experiment samples.\nValue: Supply a positive integer.\nIf omitted: The native Flow uses 200000.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route.\nExample: 10000 requests sampling up to ten thousand reads.",
      "inputBinding": {
        "position": 28,
        "prefix": "--infer-sample-size"
      },
      "taffish:cli": {
        "long": "--infer-sample-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "200000"
      }
    },
    {
      "id": "java_mem_size",
      "type": "string?",
      "label": "Qualimap Java memory",
      "doc": "Purpose: Choose the heap-size setting for Qualimap.\nValue: Give a Java memory value such as 4G. The umbrella permits letters, digits, underscore, dot and hyphen.\nIf omitted: The native Flow uses 4G.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. Use valid units and sufficient memory in the environment.\nExample: 4G requests four gigabytes.",
      "inputBinding": {
        "position": 29,
        "prefix": "--java-mem-size"
      },
      "taffish:cli": {
        "long": "--java-mem-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "4G"
      }
    },
    {
      "id": "sequencing_protocol",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "non-strand-specific",
            "strand-specific-forward",
            "strand-specific-reverse"
          ]
        }
      ],
      "label": "Qualimap sequencing protocol",
      "doc": "Purpose: Set the library-strand convention used by Qualimap.\nValue: Choose non-strand-specific, strand-specific-forward or strand-specific-reverse.\nIf omitted: The native Flow uses non-strand-specific.\nConditions: Consumed on route both. The umbrella still checks the supplied value on the Salmon-only route. Match the experiment. This setting does not set HISAT2 or featureCounts options.\nExample: non-strand-specific selects unstranded QC.",
      "inputBinding": {
        "position": 30,
        "prefix": "--sequencing-protocol"
      },
      "taffish:cli": {
        "long": "--sequencing-protocol",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "non-strand-specific"
      }
    },
    {
      "id": "sample_column",
      "type": "string?",
      "label": "Metadata sample column",
      "doc": "Purpose: Choose the column that identifies samples for DESeq2.\nValue: Provide the exact metadata header as one string.\nIf omitted: The native Flow uses sample.\nConditions: Every sample ID must match a matrix column.\nExample: sample matches the heading in plant-metadata.tsv.",
      "inputBinding": {
        "position": 31,
        "prefix": "--sample-column"
      },
      "taffish:cli": {
        "long": "--sample-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "sample"
      }
    },
    {
      "id": "gene_column",
      "type": "string?",
      "label": "Matrix gene column",
      "doc": "Purpose: Choose the identifier column in a reference-mode gene matrix.\nValue: Provide its exact column name.\nIf omitted: Reference mode uses gene_id. De novo always supplies transcript_id.\nConditions: The two reference matrices use gene_id. De novo overrides this option with transcript_id when invoking DE; use that feature identity for interpreting the results.\nExample: gene_id selects the usual reference-mode matrix header.",
      "inputBinding": {
        "position": 32,
        "prefix": "--gene-column"
      },
      "taffish:cli": {
        "long": "--gene-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "gene_id"
      }
    },
    {
      "id": "padj_cutoff",
      "type": "double?",
      "label": "DE adjusted P cutoff",
      "doc": "Purpose: Set the adjusted P threshold used to select significant features, genes in reference mode or assembled transcripts in de novo mode.\nValue: A decimal from zero to one inclusive.\nIf omitted: The native Flow uses 0.05.\nConditions: Use plain decimal notation. The scientific cutoff is chosen for the comparison.\nExample: 0.05 selects the teaching cutoff.",
      "inputBinding": {
        "position": 33,
        "prefix": "--padj-cutoff"
      },
      "taffish:cli": {
        "long": "--padj-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0.05"
      }
    },
    {
      "id": "lfc_cutoff",
      "type": "double?",
      "label": "Absolute log2 fold-change cutoff",
      "doc": "Purpose: Set the minimum absolute log2 fold change for DE feature lists.\nValue: A nonnegative plain decimal.\nIf omitted: The native Flow uses 1.\nConditions: Use together with the adjusted P cutoff.\nExample: 1 requests an absolute log2 fold change of one.",
      "inputBinding": {
        "position": 34,
        "prefix": "--lfc-cutoff"
      },
      "taffish:cli": {
        "long": "--lfc-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "fit_type",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "parametric",
            "local",
            "mean"
          ]
        }
      ],
      "label": "DE dispersion fit",
      "doc": "Purpose: Choose the DESeq2 dispersion fit.\nValue: Select parametric, local or mean.\nIf omitted: The native Flow uses parametric.\nConditions: The choice applies to the selected DE matrix.\nExample: local requests a local fit.",
      "inputBinding": {
        "position": 35,
        "prefix": "--fit-type"
      },
      "taffish:cli": {
        "long": "--fit-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "parametric"
      }
    },
    {
      "id": "lfc_shrink",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "ashr",
            "apeglm"
          ]
        }
      ],
      "label": "Fold-change shrinkage",
      "doc": "Purpose: Choose whether to shrink estimated log2 fold changes.\nValue: Select none, ashr or apeglm.\nIf omitted: The native Flow uses none.\nConditions: apeglm requires a nonempty --coef matching a DESeq2 resultsNames(dds) entry. The pinned DE subflow makes its significant and ranked lists from the unshrunk results table.\nExample: ashr chooses adaptive shrinkage for the comparison.",
      "inputBinding": {
        "position": 36,
        "prefix": "--lfc-shrink"
      },
      "taffish:cli": {
        "long": "--lfc-shrink",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "coef",
      "type": "string?",
      "label": "DESeq2 coefficient",
      "doc": "Purpose: Name the fitted coefficient needed by apeglm.\nValue: Give one exact coefficient name from the fitted design.\nIf omitted: No coefficient is forwarded. Supply one when choosing apeglm.\nConditions: A nonempty value takes precedence over the contrast when the pinned DE helper extracts results, including without shrinkage. Supply a coefficient that matches the intended comparison. The requested contrast is still checked against the metadata.\nExample: condition_shade_vs_light illustrates a possible name if light is the reference level.",
      "inputBinding": {
        "position": 37,
        "prefix": "--coef"
      },
      "taffish:cli": {
        "long": "--coef",
        "origin": "local"
      }
    },
    {
      "id": "min_count",
      "type": "int?",
      "label": "Minimum count",
      "doc": "Purpose: Filter low-count features before fitting.\nValue: A nonnegative integer count.\nIf omitted: The native Flow uses 1.\nConditions: Used with min-samples. The pinned DE helper warns and retains all rows if fewer than two features pass this prefilter.\nExample: 2 requires at least two counts in each qualifying sample.",
      "inputBinding": {
        "position": 38,
        "prefix": "--min-count"
      },
      "taffish:cli": {
        "long": "--min-count",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "min_samples",
      "type": "int?",
      "label": "Minimum passing samples",
      "doc": "Purpose: Set how many samples must meet the minimum count.\nValue: A nonnegative integer.\nIf omitted: The native Flow uses 2.\nConditions: Choose a setting compatible with the number of input libraries.\nExample: 2 requires two qualifying samples.",
      "inputBinding": {
        "position": 39,
        "prefix": "--min-samples"
      },
      "taffish:cli": {
        "long": "--min-samples",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "top_var",
      "type": "int?",
      "label": "Variable genes for plots",
      "doc": "Purpose: Set the number of top variable features used for sample-structure plots.\nValue: A positive integer.\nIf omitted: The native Flow uses 500.\nConditions: Applies to the DE plotting stage.\nExample: 100 requests up to one hundred variable gene or transcript features.",
      "inputBinding": {
        "position": 40,
        "prefix": "--top-var"
      },
      "taffish:cli": {
        "long": "--top-var",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "500"
      }
    },
    {
      "id": "top_heatmap",
      "type": "int?",
      "label": "Heatmap genes",
      "doc": "Purpose: Set the number of genes (reference) or assembled transcript features (de novo) shown in the DE heatmap.\nValue: A positive integer.\nIf omitted: The native Flow uses 50.\nConditions: Applies to the DE plotting stage.\nExample: 20 requests up to twenty matrix features.",
      "inputBinding": {
        "position": 41,
        "prefix": "--top-heatmap"
      },
      "taffish:cli": {
        "long": "--top-heatmap",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "50"
      }
    },
    {
      "id": "enrichment_min_size",
      "type": "int?",
      "label": "Minimum gene-set size",
      "doc": "Purpose: Choose the smallest eligible gene set.\nValue: A positive integer.\nIf omitted: The native Flow uses 2.\nConditions: It must be no greater than the effective maximum size.\nExample: 3 retains sets with at least three eligible genes.",
      "inputBinding": {
        "position": 42,
        "prefix": "--enrichment-min-size"
      },
      "taffish:cli": {
        "long": "--enrichment-min-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "enrichment_max_size",
      "type": "int?",
      "label": "Maximum gene-set size",
      "doc": "Purpose: Choose the largest eligible gene set.\nValue: A positive integer at least as large as the effective minimum.\nIf omitted: The native Flow uses 500.\nConditions: The native Flow compares both effective values, including defaults.\nExample: 150 is compatible with a minimum of three.",
      "inputBinding": {
        "position": 43,
        "prefix": "--enrichment-max-size"
      },
      "taffish:cli": {
        "long": "--enrichment-max-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "500"
      }
    },
    {
      "id": "enrichment_pvalue_cutoff",
      "type": "double?",
      "label": "Enrichment P threshold",
      "doc": "Purpose: Set the P-value cutoff used by enrichment.\nValue: A plain decimal in the inclusive interval from zero to one.\nIf omitted: The native Flow uses 1.\nConditions: A value of one keeps broad output for later inspection.\nExample: 0.1 selects a teaching threshold of one tenth.",
      "inputBinding": {
        "position": 44,
        "prefix": "--enrichment-pvalue-cutoff"
      },
      "taffish:cli": {
        "long": "--enrichment-pvalue-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "enrichment_padj_method",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "holm",
            "hochberg",
            "hommel",
            "bonferroni",
            "BH",
            "BY",
            "fdr",
            "none"
          ]
        }
      ],
      "label": "Enrichment adjustment method",
      "doc": "Purpose: Choose the multiple-testing correction for enrichment.\nValue: Choose holm, hochberg, hommel, bonferroni, BH, BY, fdr or none.\nIf omitted: The native Flow uses BH.\nConditions: This applies to the enrichment results. The DE adjusted P cutoff is set separately.\nExample: BH selects Benjamini-Hochberg correction.",
      "inputBinding": {
        "position": 45,
        "prefix": "--enrichment-padj-method"
      },
      "taffish:cli": {
        "long": "--enrichment-padj-method",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "BH"
      }
    },
    {
      "id": "enrichment_top_n",
      "type": "int?",
      "label": "Enrichment plot categories",
      "doc": "Purpose: Limit the number of leading gene sets shown in enrichment plots.\nValue: A positive integer.\nIf omitted: The native Flow uses 20.\nConditions: The data determine how many eligible sets exist.\nExample: 10 requests up to ten plotted sets.",
      "inputBinding": {
        "position": 46,
        "prefix": "--enrichment-top-n"
      },
      "taffish:cli": {
        "long": "--enrichment-top-n",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "20"
      }
    },
    {
      "id": "enrichment_seed",
      "type": "int?",
      "label": "Enrichment random seed",
      "doc": "Purpose: Set the seed for randomized enrichment steps.\nValue: A nonnegative integer.\nIf omitted: The native Flow uses 1.\nConditions: Passed to the enrichment subflow.\nExample: 17 selects a repeatable seed.",
      "inputBinding": {
        "position": 47,
        "prefix": "--enrichment-seed"
      },
      "taffish:cli": {
        "long": "--enrichment-seed",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "assembler",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "trinity",
            "rnaspades"
          ]
        }
      ],
      "label": "De novo assembler",
      "doc": "Purpose: Choose how the pinned assembly subflow constructs the transcript FASTA.\nValue: Choose trinity or rnaspades.\nIf omitted: The native Flow uses trinity.\nConditions: The enum is checked on both modes, and assembly runs only in de novo mode. All assembly libraries must have the same layout.\nExample: trinity selects the default teaching assembly.",
      "inputBinding": {
        "position": 48,
        "prefix": "--assembler"
      },
      "taffish:cli": {
        "long": "--assembler",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "trinity"
      }
    },
    {
      "id": "max_memory",
      "type": "string?",
      "label": "Assembly memory budget",
      "doc": "Purpose: Supply the memory budget to the chosen de novo assembler.\nValue: Give a supported memory string such as 4G. Trinity receives the supplied text. rnaSPAdes requires a positive whole-GB result, accepting a bare positive integer, G/g, or M/m rounded up to GB.\nIf omitted: The native Flow uses 4G.\nConditions: Only consumed in de novo mode. The native default is an argument value and does not establish that the dataset fits.\nExample: 4G is an illustrative small teaching budget.",
      "inputBinding": {
        "position": 49,
        "prefix": "--max-memory"
      },
      "taffish:cli": {
        "long": "--max-memory",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "4G"
      }
    },
    {
      "id": "min_contig_len",
      "type": "int?",
      "label": "Minimum assembled length",
      "doc": "Purpose: Filter assembled transcripts by sequence length.\nValue: Supply a positive integer number of nucleotides.\nIf omitted: The native Flow uses 200.\nConditions: Trinity needs at least 100 and receives this option; both assemblers apply the final length filter. This umbrella checks positivity even for reference runs.\nExample: 200 retains assembled teaching transcripts of at least 200 nucleotides.",
      "inputBinding": {
        "position": 50,
        "prefix": "--min-contig-len"
      },
      "taffish:cli": {
        "long": "--min-contig-len",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "200"
      }
    },
    {
      "id": "ss_lib_type",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "F",
            "R",
            "FR",
            "RF"
          ]
        }
      ],
      "label": "Assembly library orientation",
      "doc": "Purpose: Give the strand-specific library type for the assembly stage where supported.\nValue: Choose none, F, R, FR or RF to match library preparation and layout.\nIf omitted: The native Flow uses none.\nConditions: The pinned assembly passes non-none values to Trinity. rnaSPAdes accepts the setting at the wrapper but does not forward it. Separate library and alignment options configure other stages.\nExample: none suits the unstranded teaching libraries.",
      "inputBinding": {
        "position": 51,
        "prefix": "--ss-lib-type"
      },
      "taffish:cli": {
        "long": "--ss-lib-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "denovo_min_orf_aa",
      "type": "int?",
      "label": "Minimum predicted protein length",
      "doc": "Purpose: Set the minimum ORF amino-acid length for TransDecoder in de novo annotation.\nValue: Give a positive integer in amino acids.\nIf omitted: The native Flow uses 50.\nConditions: Checked by the umbrella even when the reference route skips this stage. An ORF call is a computational prediction.\nExample: 50 uses the published default for the classroom plant set.",
      "inputBinding": {
        "position": 52,
        "prefix": "--denovo-min-orf-aa"
      },
      "taffish:cli": {
        "long": "--denovo-min-orf-aa",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "50"
      }
    },
    {
      "id": "denovo_evalue",
      "type": "string?",
      "label": "Protein match E-value threshold",
      "doc": "Purpose: Set the E-value argument passed to DIAMOND in the de novo annotation subflow.\nValue: Use a numerical string in the format accepted by the pinned tool, for example 1e-5.\nIf omitted: The native Flow uses 1e-5.\nConditions: Only used by de novo annotation. The umbrella does not validate the numerical spelling; a hit is evidence of similarity.\nExample: 1e-5 uses the published default.",
      "inputBinding": {
        "position": 53,
        "prefix": "--denovo-evalue"
      },
      "taffish:cli": {
        "long": "--denovo-evalue",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1e-5"
      }
    },
    {
      "id": "denovo_max_target_seqs",
      "type": "int?",
      "label": "Reported protein targets",
      "doc": "Purpose: Set the maximum number of DIAMOND targets reported per predicted protein.\nValue: Supply a positive integer.\nIf omitted: The native Flow uses 1.\nConditions: The downstream GO transfer uses best hits. Increasing the report limit does not convert similarity into proof of function.\nExample: 1 uses the published target limit for the teaching example.",
      "inputBinding": {
        "position": 54,
        "prefix": "--denovo-max-target-seqs"
      },
      "taffish:cli": {
        "long": "--denovo-max-target-seqs",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "project_name",
      "type": "string?",
      "label": "Project name",
      "doc": "Purpose: Label the final static report.\nValue: Supply the display name as one string.\nIf omitted: The native Flow uses RNA-seq project.\nConditions: The launcher must receive a name containing spaces as one argument.\nExample: Plant shade comparison is the teaching report title.",
      "inputBinding": {
        "position": 55,
        "prefix": "--project-name"
      },
      "taffish:cli": {
        "long": "--project-name",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "RNA-seq project"
      }
    },
    {
      "id": "trim",
      "type": "boolean?",
      "label": "Trim reads",
      "doc": "Purpose: Enable trimming in the selected read-processing stages.\nValue: Use this presence-only switch.\nIf omitted: This switch stays off.\nConditions: Reference mode passes --trim to expression and to alignment on the both route. De novo passes it separately to assembly and expression; each begins from the original sample sheet.\nExample: Enable --trim to use trimmed reads in the teaching comparison.",
      "inputBinding": {
        "position": 56,
        "prefix": "--trim"
      },
      "taffish:cli": {
        "long": "--trim",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "off"
      }
    },
    {
      "id": "skip_fastqc",
      "type": "boolean?",
      "label": "Skip expression FastQC",
      "doc": "Purpose: Skip FastQC in the expression stage and in de novo assembly when selected.\nValue: Use this presence-only switch.\nIf omitted: This switch stays off.\nConditions: De novo forwards the switch to both assembly and expression. In reference both mode the separate alignment QC stage remains active.\nExample: Enable --skip-fastqc to skip the expression-stage FastQC reports.",
      "inputBinding": {
        "position": 57,
        "prefix": "--skip-fastqc"
      },
      "taffish:cli": {
        "long": "--skip-fastqc",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "off"
      }
    },
    {
      "id": "no_normalize",
      "type": "boolean?",
      "label": "Disable Trinity read normalization",
      "doc": "Purpose: Request the native Trinity normalization switch in the de novo assembly subflow.\nValue: Set the presence-only switch without a following value.\nIf omitted: This switch stays off.\nConditions: The setting affects Trinity. The rnaSPAdes command does not receive it. In reference mode there is no assembly stage.\nExample: Use --no-normalize to represent a pre-downsampled plant teaching input.",
      "inputBinding": {
        "position": 58,
        "prefix": "--no-normalize"
      },
      "taffish:cli": {
        "long": "--no-normalize",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "off"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace managed outputs",
      "doc": "Purpose: Allow reuse of an existing dedicated run directory.\nValue: Use this presence-only switch.\nIf omitted: This switch stays off.\nConditions: It removes the five entire managed subtrees 00_inputs to 04_reports and root run.manifest.json, including user files within the subtrees. This precedes table and child-stage checks. Other top-level items are outside the replacement list.\nExample: Use a fresh disposable directory in a teaching example that selects --force.",
      "inputBinding": {
        "position": 59,
        "prefix": "--force"
      },
      "taffish:cli": {
        "long": "--force",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "off"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "RNA-seq project directory",
      "doc": "The tree under the chosen relative output directory.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, failures and the final report and summary paths."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Manual native launcher controls -h/--help, -v/--version, --compile and --.",
      "Manual native @index-agat-convert-step: … @: forwards to @agat-convert-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @index-gffread-gtf-step: … @: forwards to @gffread-gtf-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @index-gffread-transcripts-step: … @: forwards to @gffread-transcripts-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @index-salmon-index-step: … @: forwards to @salmon-index-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @index-kallisto-index-step: … @: forwards to @kallisto-index-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @index-hisat2-build-step: … @: forwards to @hisat2-build-step: … @: in rnaseq-index-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-fastqc-pe-step: … @: forwards to @fastqc-pe-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-fastqc-se-step: … @: forwards to @fastqc-se-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-fastp-pe-step: … @: forwards to @fastp-pe-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-fastp-se-step: … @: forwards to @fastp-se-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-salmon-quant-pe-step: … @: forwards to @salmon-quant-pe-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-salmon-quant-se-step: … @: forwards to @salmon-quant-se-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-tximport-step: … @: forwards to @tximport-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-salmon-quantmerge-counts-step: … @: forwards to @salmon-quantmerge-counts-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-salmon-quantmerge-tpm-step: … @: forwards to @salmon-quantmerge-tpm-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @expression-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-fastp-pe-step: … @: forwards to @fastp-pe-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-fastp-se-step: … @: forwards to @fastp-se-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-hisat2-align-pe-step: … @: forwards to @hisat2-align-pe-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-hisat2-align-se-step: … @: forwards to @hisat2-align-se-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-sort-step: … @: forwards to @samtools-sort-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-index-step: … @: forwards to @samtools-index-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-quickcheck-step: … @: forwards to @samtools-quickcheck-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-flagstat-step: … @: forwards to @samtools-flagstat-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-idxstats-step: … @: forwards to @samtools-idxstats-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-mapq-filter-step: … @: forwards to @samtools-mapq-filter-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-samtools-mapq-index-step: … @: forwards to @samtools-mapq-index-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-alignment-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-samtools-quickcheck-step: … @: forwards to @samtools-quickcheck-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-gffread-bed-step: … @: forwards to @gffread-bed-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-samtools-flagstat-step: … @: forwards to @samtools-flagstat-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-samtools-idxstats-step: … @: forwards to @samtools-idxstats-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-rseqc-bam-stat-step: … @: forwards to @rseqc-bam-stat-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-rseqc-infer-experiment-step: … @: forwards to @rseqc-infer-experiment-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-rseqc-read-distribution-step: … @: forwards to @rseqc-read-distribution-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-qualimap-rnaseq-pe-step: … @: forwards to @qualimap-rnaseq-pe-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-qualimap-rnaseq-se-step: … @: forwards to @qualimap-rnaseq-se-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @alignment-qc-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-alignment-qc-flow. Takes effect only when that child executes the named step.",
      "Manual native @count-samtools-quickcheck-step: … @: forwards to @samtools-quickcheck-step: … @: in rnaseq-count-flow. Takes effect only when that child executes the named step.",
      "Manual native @count-featurecounts-step: … @: forwards to @featurecounts-step: … @: in rnaseq-count-flow. Takes effect only when that child executes the named step.",
      "Manual native @count-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-count-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-fastqc-pe-step: … @: forwards to @fastqc-pe-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-fastqc-se-step: … @: forwards to @fastqc-se-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-fastp-pe-step: … @: forwards to @fastp-pe-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-fastp-se-step: … @: forwards to @fastp-se-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-trinity-assembly-step: … @: forwards to @trinity-assembly-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-rnaspades-assembly-step: … @: forwards to @rnaspades-assembly-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-seqkit-filter-step: … @: forwards to @seqkit-filter-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-seqkit-stats-step: … @: forwards to @seqkit-stats-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-assembly-busco-step: … @: forwards to @busco-step: … @: in rnaseq-denovo-assembly-flow. The child requires a lineage; this umbrella does not supply one.",
      "Manual native @denovo-assembly-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-denovo-assembly-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-seqkit-transcript-stats-step: … @: forwards to @seqkit-transcript-stats-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-fastqc-pe-step: … @: forwards to @fastqc-pe-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-fastqc-se-step: … @: forwards to @fastqc-se-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-fastp-pe-step: … @: forwards to @fastp-pe-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-fastp-se-step: … @: forwards to @fastp-se-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-salmon-denovo-index-step: … @: forwards to @salmon-denovo-index-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-salmon-denovo-quant-pe-step: … @: forwards to @salmon-denovo-quant-pe-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-salmon-denovo-quant-se-step: … @: forwards to @salmon-denovo-quant-se-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-salmon-denovo-quantmerge-counts-step: … @: forwards to @salmon-denovo-quantmerge-counts-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-salmon-denovo-quantmerge-tpm-step: … @: forwards to @salmon-denovo-quantmerge-tpm-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-expression-multiqc-step: … @: forwards to @multiqc-step: … @: in rnaseq-denovo-expression-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-annotation-seqkit-transcript-stats-step: … @: forwards to @seqkit-transcript-stats-step: … @: in rnaseq-denovo-annotation-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-annotation-transdecoder-longorfs-step: … @: forwards to @transdecoder-longorfs-step: … @: in rnaseq-denovo-annotation-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-annotation-transdecoder-predict-step: … @: forwards to @transdecoder-predict-step: … @: in rnaseq-denovo-annotation-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-annotation-diamond-makedb-step: … @: forwards to @diamond-makedb-step: … @: in rnaseq-denovo-annotation-flow. Takes effect only when that child executes the named step.",
      "Manual native @denovo-annotation-diamond-blastp-step: … @: forwards to @diamond-blastp-step: … @: in rnaseq-denovo-annotation-flow. Takes effect only when that child executes the named step.",
      "Manual native @de-deseq2-step: … @: forwards to @deseq2-step: … @: in rnaseq-de-flow. Takes effect only when that child executes the named step.",
      "Manual native @de-deseq2-shrink-step: … @: forwards to @deseq2-shrink-step: … @: in rnaseq-de-flow. Takes effect only when that child executes the named step.",
      "Manual native @de-pca-step: … @: forwards to @pca-step: … @: in rnaseq-de-flow. Takes effect only when that child executes the named step.",
      "Manual native @de-de-plot-step: … @: forwards to @de-plot-step: … @: in rnaseq-de-flow. Takes effect only when that child executes the named step.",
      "Manual native @enrichment-enrichment-both-background-step: … @: forwards to @enrichment-both-background-step: … @: in rnaseq-enrichment-flow. Takes effect only when that child executes the named step.",
      "Manual native @enrichment-enrichment-both-step: … @: forwards to @enrichment-both-step: … @: in rnaseq-enrichment-flow. Takes effect only when that child executes the named step.",
      "Manual native @enrichment-enrichment-ora-background-step: … @: forwards to @enrichment-ora-background-step: … @: in rnaseq-enrichment-flow. The umbrella always supplies a required nonempty ranking. The stand-alone ORA-only branch cannot run here.",
      "Manual native @enrichment-enrichment-ora-step: … @: forwards to @enrichment-ora-step: … @: in rnaseq-enrichment-flow. The umbrella always supplies a required nonempty ranking. The stand-alone ORA-only branch cannot run here.",
      "Manual native @enrichment-enrichment-gsea-step: … @: forwards to @enrichment-gsea-step: … @: in rnaseq-enrichment-flow. Takes effect only when that child executes the named step.",
      "Manual native @enrichment-render-dotplot-step: … @: forwards to @render-dotplot-step: … @: in rnaseq-enrichment-flow. Takes effect only when that child executes the named step.",
      "Manual native @enrichment-render-extra-plots-step: … @: forwards to @render-extra-plots-step: … @: in rnaseq-enrichment-flow. Takes effect only when that child executes the named step."
    ],
    "missingOutputs": [
      "Subflow products, logs, plots and report assets are described within the single output Directory."
    ],
    "basis": "All 55 value options and 4 presence switches from the pinned source are bound. One Directory collects a run inside the CWL working area. File ports do not automatically stage files referenced inside a sample sheet. There are also 78 named native blocks, each empty by default, targeting ten subflows. They use the native launcher syntax and are documented as manual. No blocks target the report collector."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked the fixed package, short help, both languages of both manuals, mode/route conditions, primary report assets and subflow implementation for assembly settings, transcript matrices and GO inputs.",
        "Compared the fixed report collector implementation for de novo metric labels, mean estimated Salmon reads, missing alignment values, bilingual navigation, and retained asset paths.",
        "Compared all published native block declarations and child call sites in ten pinned subflows. Checked the collector version, embedded/offline viewing, native asset retention and conditional applicability."
      ],
      "evidence": "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf",
      "date": "2026-11-17"
    }
  ],
  "taffish:form": {
    "entry": {
      "kind": "callable",
      "targets": []
    },
    "aliases": [],
    "groups": [],
    "rules": [
      {
        "key": "featurecounts-needs-both",
        "severity": "error",
        "doc": "Select route both to supply featureCounts counts to DE.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "route"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "route"
              },
              "value": "both"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L488-L507"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "mode"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "reference"
                }
              ]
            },
            {
              "op": "eq",
              "ref": {
                "input": "de_source"
              },
              "value": "featurecounts"
            }
          ]
        }
      },
      {
        "key": "apeglm-needs-coefficient",
        "severity": "error",
        "doc": "Supply a nonempty DESeq2 coefficient for apeglm.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "coef"
              }
            },
            {
              "op": "ne",
              "ref": {
                "input": "coef"
              },
              "value": ""
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L617-L619"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "lfc_shrink"
          },
          "value": "apeglm"
        }
      },
      {
        "key": "dedicated-output",
        "severity": "error",
        "doc": "Choose a dedicated output path.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": ""
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": "."
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": ".."
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": "/"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L621-L624"
        ]
      },
      {
        "key": "nonempty-design",
        "severity": "error",
        "doc": "Supply a nonempty --design value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "design"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L534-L580"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "design"
          }
        }
      },
      {
        "key": "nonempty-contrast",
        "severity": "error",
        "doc": "Supply a nonempty --contrast value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "contrast"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L534-L580"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "contrast"
          }
        }
      },
      {
        "key": "nonempty-count-feature-type",
        "severity": "error",
        "doc": "Supply a nonempty --count-feature-type value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "count_feature_type"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L534-L580"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "count_feature_type"
          }
        }
      },
      {
        "key": "nonempty-count-attribute",
        "severity": "error",
        "doc": "Supply a nonempty --count-attribute value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "count_attribute"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L534-L580"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "count_attribute"
          }
        }
      },
      {
        "key": "nonempty-java-mem-size",
        "severity": "error",
        "doc": "Supply a nonempty --java-mem-size value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "java_mem_size"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L534-L580"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "java_mem_size"
          }
        }
      },
      {
        "key": "range-min-contig-len",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --min-contig-len.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_contig_len"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_contig_len"
          }
        }
      },
      {
        "key": "range-denovo-min-orf-aa",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --denovo-min-orf-aa.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "denovo_min_orf_aa"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "denovo_min_orf_aa"
          }
        }
      },
      {
        "key": "range-denovo-max-target-seqs",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --denovo-max-target-seqs.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "denovo_max_target_seqs"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "denovo_max_target_seqs"
          }
        }
      },
      {
        "key": "range-threads",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --threads.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "range-kmer",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --kmer.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "kmer"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "kmer"
          }
        }
      },
      {
        "key": "range-min-assigned-frags",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --min-assigned-frags.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_assigned_frags"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_assigned_frags"
          }
        }
      },
      {
        "key": "range-alignment-min-mapq",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --alignment-min-mapq.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "alignment_min_mapq"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "alignment_min_mapq"
          }
        }
      },
      {
        "key": "range-count-strand",
        "severity": "error",
        "doc": "Choose a value of at least 0 and at most 2 for --count-strand.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "count_strand"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "count_strand"
              },
              "value": 2
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "count_strand"
          }
        }
      },
      {
        "key": "range-count-min-assigned-reads",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --count-min-assigned-reads.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "count_min_assigned_reads"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "count_min_assigned_reads"
          }
        }
      },
      {
        "key": "range-qc-mapq",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --qc-mapq.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "qc_mapq"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "qc_mapq"
          }
        }
      },
      {
        "key": "range-infer-sample-size",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --infer-sample-size.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "infer_sample_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "infer_sample_size"
          }
        }
      },
      {
        "key": "range-min-count",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --min-count.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_count"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_count"
          }
        }
      },
      {
        "key": "range-min-samples",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --min-samples.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_samples"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_samples"
          }
        }
      },
      {
        "key": "range-top-var",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --top-var.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "top_var"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "top_var"
          }
        }
      },
      {
        "key": "range-top-heatmap",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --top-heatmap.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "top_heatmap"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "top_heatmap"
          }
        }
      },
      {
        "key": "range-enrichment-min-size",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --enrichment-min-size.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "enrichment_min_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_min_size"
          }
        }
      },
      {
        "key": "range-enrichment-max-size",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --enrichment-max-size.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "enrichment_max_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_max_size"
          }
        }
      },
      {
        "key": "range-enrichment-top-n",
        "severity": "error",
        "doc": "Choose a value of at least 1 for --enrichment-top-n.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "enrichment_top_n"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_top_n"
          }
        }
      },
      {
        "key": "range-enrichment-seed",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --enrichment-seed.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "enrichment_seed"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_seed"
          }
        }
      },
      {
        "key": "range-padj-cutoff",
        "severity": "error",
        "doc": "Choose a value of at least 0 and at most 1 for --padj-cutoff.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "padj_cutoff"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "padj_cutoff"
              },
              "value": 1
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "padj_cutoff"
          }
        }
      },
      {
        "key": "range-lfc-cutoff",
        "severity": "error",
        "doc": "Choose a value of at least 0 for --lfc-cutoff.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "lfc_cutoff"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "lfc_cutoff"
          }
        }
      },
      {
        "key": "range-enrichment-pvalue-cutoff",
        "severity": "error",
        "doc": "Choose a value of at least 0 and at most 1 for --enrichment-pvalue-cutoff.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "enrichment_pvalue_cutoff"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "enrichment_pvalue_cutoff"
              },
              "value": 1
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L531-L615"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_pvalue_cutoff"
          }
        }
      },
      {
        "key": "reference-needs-genome",
        "severity": "error",
        "doc": "Supply --genome for reference mode.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "genome"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "mode"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "reference"
            }
          ]
        }
      },
      {
        "key": "reference-needs-annotation",
        "severity": "error",
        "doc": "Supply --annotation for reference mode.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "annotation"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "mode"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "reference"
            }
          ]
        }
      },
      {
        "key": "reference-needs-gene-sets",
        "severity": "error",
        "doc": "Supply --gene-sets for reference mode.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "gene_sets"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "mode"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "reference"
            }
          ]
        }
      },
      {
        "key": "denovo-needs-protein-db",
        "severity": "error",
        "doc": "Supply --protein-db for de novo mode.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "protein_db"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-needs-go-map",
        "severity": "error",
        "doc": "Supply --go-map for de novo mode.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "go_map"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-omit-genome",
        "severity": "error",
        "doc": "Omit --genome in de novo mode.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "defined",
            "ref": {
              "input": "genome"
            }
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-omit-annotation",
        "severity": "error",
        "doc": "Omit --annotation in de novo mode.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "defined",
            "ref": {
              "input": "annotation"
            }
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-omit-gene-sets",
        "severity": "error",
        "doc": "Omit --gene-sets in de novo mode.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "defined",
            "ref": {
              "input": "gene_sets"
            }
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-omit-background",
        "severity": "error",
        "doc": "Omit --background in de novo mode.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "defined",
            "ref": {
              "input": "background"
            }
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L646-L654"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-salmon-route",
        "severity": "error",
        "doc": "Use the Salmon route in de novo mode.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "route"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "route"
              },
              "value": "salmon"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L493-L495"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-salmon-source",
        "severity": "error",
        "doc": "Use the Salmon transcript count source in de novo mode.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "de_source"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "de_source"
              },
              "value": "salmon"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L502-L504"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "trinity-minimum-length",
        "severity": "error",
        "doc": "Trinity requires a minimum contig length of at least 100 nucleotides.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_contig_len"
          },
          "value": 100
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1046-L1075",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/v0.2.0-r1/src/main.taf#L207-L211"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mode"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "denovo"
                }
              ]
            },
            {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "assembler"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "assembler"
                  },
                  "value": "trinity"
                }
              ]
            },
            {
              "op": "defined",
              "ref": {
                "input": "min_contig_len"
              }
            }
          ]
        }
      },
      {
        "key": "max-with-default-min",
        "severity": "error",
        "doc": "The omitted minimum is 2. Set a maximum of at least 2.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "enrichment_max_size"
          },
          "value": 2
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L597-L604"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "enrichment_max_size"
              }
            },
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "enrichment_min_size"
                }
              }
            }
          ]
        }
      },
      {
        "key": "min-with-default-max",
        "severity": "error",
        "doc": "The omitted maximum is 500. Set a minimum of at most 500.",
        "assert": {
          "op": "le",
          "ref": {
            "input": "enrichment_min_size"
          },
          "value": 500
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L597-L604"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "enrichment_min_size"
              }
            },
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "enrichment_max_size"
                }
              }
            }
          ]
        }
      }
    ],
    "scenarios": [
      {
        "key": "salmon",
        "level": "basic",
        "kind": "analysis",
        "label": "Quantify with Salmon and compare plant groups",
        "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a paired-end sheet for this example. DE uses the Salmon/tximport matrix. All three reference routes produce DE, ORA/GSEA, the main project report and the companion interpretation guide.",
        "context": {
          "stdin": "unused",
          "doc": "Choose the local files and preserve relative paths from the FASTQ sheet to the reads."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "mode"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "route"
          },
          {
            "input": "de_source"
          },
          {
            "input": "library_type"
          },
          {
            "input": "indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "enrichment_min_size"
          },
          {
            "input": "enrichment_max_size"
          },
          {
            "input": "enrichment_pvalue_cutoff"
          },
          {
            "input": "enrichment_padj_method"
          },
          {
            "input": "enrichment_top_n"
          },
          {
            "input": "enrichment_seed"
          },
          {
            "input": "project_name"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "select-route-salmon",
            "severity": "error",
            "doc": "Select the analysis route for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "route"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "route"
                  },
                  "value": "salmon"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L488-L507"
            ]
          },
          {
            "key": "select-matrix-salmon",
            "severity": "error",
            "doc": "Select the source matrix for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "de_source"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "de_source"
                  },
                  "value": "salmon"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1027-L1158"
            ]
          },
          {
            "key": "select-reference",
            "severity": "error",
            "doc": "Select reference mode or leave --mode unset for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "mode"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "reference"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L483-L486"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a paired-end sheet for this example. DE uses the Salmon/tximport matrix. Open 04_reports/rnaseq_report.html under the chosen fresh output directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-shade-report"
              }
            ]
          },
          {
            "key": "transcript-indexes",
            "doc": "Build both transcript indexes for the same four teaching libraries, quantify with Salmon, trim and omit expression FastQC. Provide a new directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-index-options"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "indexer"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "library_type"
                },
                "value": "A"
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 31
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "counts_from_abundance"
                },
                "value": "lengthScaledTPM"
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "mode"
                },
                "value": "reference"
              }
            ]
          },
          {
            "key": "design-and-de",
            "doc": "For a teaching dataset with both light levels in each batch and light as the reference level, use a batch-adjusted contrast. Confirm that the named coefficient exists in the fitted design.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ batch + condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-model-options"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "salmon"
              },
              {
                "ref": {
                  "input": "sample_column"
                },
                "value": "sample"
              },
              {
                "ref": {
                  "input": "gene_column"
                },
                "value": "gene_id"
              },
              {
                "ref": {
                  "input": "padj_cutoff"
                },
                "value": 0.05
              },
              {
                "ref": {
                  "input": "lfc_cutoff"
                },
                "value": 1.0
              },
              {
                "ref": {
                  "input": "fit_type"
                },
                "value": "local"
              },
              {
                "ref": {
                  "input": "lfc_shrink"
                },
                "value": "apeglm"
              },
              {
                "ref": {
                  "input": "coef"
                },
                "value": "condition_shade_vs_light"
              },
              {
                "ref": {
                  "input": "min_count"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "min_samples"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "top_var"
                },
                "value": 100
              },
              {
                "ref": {
                  "input": "top_heatmap"
                },
                "value": 20
              }
            ]
          }
        ],
        "results": [
          "run-directory",
          "html-report",
          "interpretation-guide",
          "inputs",
          "reference",
          "expression",
          "de-lists",
          "enrichment",
          "filtered-inputs",
          "figures",
          "audit",
          "replace",
          "diagnostics",
          "embedded-report-materials"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.en.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.zh.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L847-L890",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1017-L1167",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L851-L891"
        ]
      },
      {
        "key": "both-salmon",
        "level": "basic",
        "kind": "analysis",
        "label": "Add alignment QC and use Salmon counts for DE",
        "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a homogeneous paired-end sheet for this example. DE uses the Salmon/tximport matrix. All three reference routes produce DE, ORA/GSEA, the main project report and the companion interpretation guide.",
        "context": {
          "stdin": "unused",
          "doc": "Choose the local files and preserve relative paths from the FASTQ sheet to the reads."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "mode"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "route"
          },
          {
            "input": "de_source"
          },
          {
            "input": "library_type"
          },
          {
            "input": "indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
          },
          {
            "input": "rna_strandness"
          },
          {
            "input": "alignment_min_mapq"
          },
          {
            "input": "count_strand"
          },
          {
            "input": "count_feature_type"
          },
          {
            "input": "count_attribute"
          },
          {
            "input": "count_min_assigned_reads"
          },
          {
            "input": "qc_mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "enrichment_min_size"
          },
          {
            "input": "enrichment_max_size"
          },
          {
            "input": "enrichment_pvalue_cutoff"
          },
          {
            "input": "enrichment_padj_method"
          },
          {
            "input": "enrichment_top_n"
          },
          {
            "input": "enrichment_seed"
          },
          {
            "input": "project_name"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "route"
          }
        ],
        "rules": [
          {
            "key": "select-route-both",
            "severity": "error",
            "doc": "Select the analysis route for this usage.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "route"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "route"
                  },
                  "value": "both"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L488-L507"
            ]
          },
          {
            "key": "select-matrix-salmon",
            "severity": "error",
            "doc": "Select the source matrix for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "de_source"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "de_source"
                  },
                  "value": "salmon"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1027-L1158"
            ]
          },
          {
            "key": "select-reference",
            "severity": "error",
            "doc": "Select reference mode or leave --mode unset for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "mode"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "reference"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L483-L486"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a homogeneous paired-end sheet for this example. DE uses the Salmon/tximport matrix. Open 04_reports/rnaseq_report.html under the chosen fresh output directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-paired-salmon"
              },
              {
                "ref": {
                  "input": "route"
                },
                "value": "both"
              }
            ]
          },
          {
            "key": "unstranded-pairs",
            "doc": "For paired-end, unstranded teaching libraries, keep Salmon as the DE source and configure the alignment, count and independent QC modules.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-paired-qc"
              },
              {
                "ref": {
                  "input": "route"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "rna_strandness"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "alignment_min_mapq"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "count_strand"
                },
                "value": 0
              },
              {
                "ref": {
                  "input": "count_feature_type"
                },
                "value": "exon"
              },
              {
                "ref": {
                  "input": "count_attribute"
                },
                "value": "gene_id"
              },
              {
                "ref": {
                  "input": "count_min_assigned_reads"
                },
                "value": 5
              },
              {
                "ref": {
                  "input": "qc_mapq"
                },
                "value": 20
              },
              {
                "ref": {
                  "input": "infer_sample_size"
                },
                "value": 10000
              },
              {
                "ref": {
                  "input": "java_mem_size"
                },
                "value": "4G"
              },
              {
                "ref": {
                  "input": "sequencing_protocol"
                },
                "value": "non-strand-specific"
              }
            ]
          }
        ],
        "results": [
          "run-directory",
          "html-report",
          "interpretation-guide",
          "inputs",
          "reference",
          "expression",
          "alignment",
          "count-matrix",
          "de-lists",
          "enrichment",
          "filtered-inputs",
          "figures",
          "audit",
          "replace",
          "diagnostics",
          "embedded-report-materials"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.en.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.zh.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L847-L890",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1017-L1167",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L851-L891"
        ]
      },
      {
        "key": "both-featurecounts",
        "level": "basic",
        "kind": "analysis",
        "label": "Add alignment QC and use featureCounts counts for DE",
        "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a homogeneous paired-end sheet for this example. DE uses the featureCounts matrix. All three reference routes produce DE, ORA/GSEA, the main project report and the companion interpretation guide.",
        "context": {
          "stdin": "unused",
          "doc": "Choose the local files and preserve relative paths from the FASTQ sheet to the reads."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "mode"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "route"
          },
          {
            "input": "de_source"
          },
          {
            "input": "library_type"
          },
          {
            "input": "indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
          },
          {
            "input": "rna_strandness"
          },
          {
            "input": "alignment_min_mapq"
          },
          {
            "input": "count_strand"
          },
          {
            "input": "count_feature_type"
          },
          {
            "input": "count_attribute"
          },
          {
            "input": "count_min_assigned_reads"
          },
          {
            "input": "qc_mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "enrichment_min_size"
          },
          {
            "input": "enrichment_max_size"
          },
          {
            "input": "enrichment_pvalue_cutoff"
          },
          {
            "input": "enrichment_padj_method"
          },
          {
            "input": "enrichment_top_n"
          },
          {
            "input": "enrichment_seed"
          },
          {
            "input": "project_name"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "route"
          },
          {
            "input": "de_source"
          }
        ],
        "rules": [
          {
            "key": "select-route-both",
            "severity": "error",
            "doc": "Select the analysis route for this usage.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "route"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "route"
                  },
                  "value": "both"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L488-L507"
            ]
          },
          {
            "key": "select-matrix-featurecounts",
            "severity": "error",
            "doc": "Select the source matrix for this usage.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "de_source"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "de_source"
                  },
                  "value": "featurecounts"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1027-L1158"
            ]
          },
          {
            "key": "select-reference",
            "severity": "error",
            "doc": "Select reference mode or leave --mode unset for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "mode"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "reference"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L483-L486"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use four independent classroom plant libraries, two light and two shade, with matching metadata, reference annotation and offline gene sets. Use a homogeneous paired-end sheet for this example. DE uses the featureCounts matrix. Open 04_reports/rnaseq_report.html under the chosen fresh output directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-paired-counts"
              },
              {
                "ref": {
                  "input": "route"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "featurecounts"
              }
            ]
          },
          {
            "key": "background-and-plots",
            "doc": "Select featureCounts DE, restrict enrichment to a local universe and name the report. Use an unused, dedicated teaching directory for the presence-only replacement option.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-genes.gff3"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-pathways.gmt"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-counts-universe"
              },
              {
                "ref": {
                  "input": "route"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "featurecounts"
              },
              {
                "ref": {
                  "input": "background"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-universe.tsv"
                }
              },
              {
                "ref": {
                  "input": "enrichment_min_size"
                },
                "value": 3
              },
              {
                "ref": {
                  "input": "enrichment_max_size"
                },
                "value": 150
              },
              {
                "ref": {
                  "input": "enrichment_pvalue_cutoff"
                },
                "value": 0.1
              },
              {
                "ref": {
                  "input": "enrichment_padj_method"
                },
                "value": "BH"
              },
              {
                "ref": {
                  "input": "enrichment_top_n"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "enrichment_seed"
                },
                "value": 17
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Plant shade comparison"
              },
              {
                "ref": {
                  "input": "force"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "run-directory",
          "html-report",
          "interpretation-guide",
          "inputs",
          "reference",
          "expression",
          "alignment",
          "count-matrix",
          "de-lists",
          "enrichment",
          "filtered-inputs",
          "figures",
          "audit",
          "replace",
          "diagnostics",
          "embedded-report-materials"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.en.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual.zh.md#L40-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L847-L890",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1017-L1167",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L645",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L851-L891"
        ]
      },
      {
        "key": "denovo-transcripts",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare assembled transcripts without a genome reference",
        "doc": "Select explicit denovo mode to assemble reads, quantify assembled transcripts and compare the two teaching groups at transcript level. Supply a local plant protein FASTA and the corresponding GO map. The Flow derives its own GMT and background. Read 04_reports/rnaseq_report.html and keep the surrounding tree for linked results.",
        "context": {
          "stdin": "unused",
          "doc": "Both the FASTQ sheet and the local protein resources are files. Preserve the layout of the sheet and its reads."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "mode"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "protein_db"
          },
          {
            "input": "go_map"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "route"
          },
          {
            "input": "de_source"
          },
          {
            "input": "library_type"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "enrichment_min_size"
          },
          {
            "input": "enrichment_max_size"
          },
          {
            "input": "enrichment_pvalue_cutoff"
          },
          {
            "input": "enrichment_padj_method"
          },
          {
            "input": "enrichment_top_n"
          },
          {
            "input": "enrichment_seed"
          },
          {
            "input": "assembler"
          },
          {
            "input": "max_memory"
          },
          {
            "input": "min_contig_len"
          },
          {
            "input": "ss_lib_type"
          },
          {
            "input": "denovo_min_orf_aa"
          },
          {
            "input": "denovo_evalue"
          },
          {
            "input": "denovo_max_target_seqs"
          },
          {
            "input": "project_name"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "no_normalize"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "mode"
          },
          {
            "input": "protein_db"
          },
          {
            "input": "go_map"
          }
        ],
        "rules": [
          {
            "key": "select-denovo",
            "severity": "error",
            "doc": "Explicitly select de novo mode for this usage.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mode"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "denovo"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L483-L486"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use four paired libraries from classroom plants, two light and two shade, local protein FASTA plus a matching GO map. Leave the genome and GMT fields empty. Open the report beside its interpretation guide.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-transcript-report"
              },
              {
                "ref": {
                  "input": "mode"
                },
                "value": "denovo"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-proteins.faa"
                }
              },
              {
                "ref": {
                  "input": "go_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-protein-go.tsv"
                }
              }
            ]
          },
          {
            "key": "assembly-settings",
            "doc": "Use teaching reads of one layout. Select the native Trinity settings for a pre-downsampled classroom dataset; all supplied resource and sequence values are for illustration.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-assembly-options"
              },
              {
                "ref": {
                  "input": "mode"
                },
                "value": "denovo"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-proteins.faa"
                }
              },
              {
                "ref": {
                  "input": "go_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-protein-go.tsv"
                }
              },
              {
                "ref": {
                  "input": "assembler"
                },
                "value": "trinity"
              },
              {
                "ref": {
                  "input": "max_memory"
                },
                "value": "4G"
              },
              {
                "ref": {
                  "input": "min_contig_len"
                },
                "value": 200
              },
              {
                "ref": {
                  "input": "ss_lib_type"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "no_normalize"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              }
            ]
          },
          {
            "key": "annotation-settings",
            "doc": "Use local plant teaching resources and the published annotation limits. The GO terms give evidence transferred from matching proteins. Inspect the transcript IDs and counts before interpreting the grouped results.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-paired-samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:shade:light"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-annotation-options"
              },
              {
                "ref": {
                  "input": "mode"
                },
                "value": "denovo"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-proteins.faa"
                }
              },
              {
                "ref": {
                  "input": "go_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/leaf-teaching-protein-go.tsv"
                }
              },
              {
                "ref": {
                  "input": "assembler"
                },
                "value": "rnaspades"
              },
              {
                "ref": {
                  "input": "denovo_min_orf_aa"
                },
                "value": 50
              },
              {
                "ref": {
                  "input": "denovo_evalue"
                },
                "value": "1e-5"
              },
              {
                "ref": {
                  "input": "denovo_max_target_seqs"
                },
                "value": 1
              }
            ]
          }
        ],
        "results": [
          "run-directory",
          "html-report",
          "interpretation-guide",
          "inputs",
          "de-lists",
          "enrichment",
          "filtered-inputs",
          "figures",
          "audit",
          "assembled-transcripts",
          "transcript-matrices",
          "transcript-annotation",
          "replace",
          "diagnostics",
          "denovo-report-metrics",
          "embedded-report-materials"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L638-L654",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1034-L1158",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual-denovo.en.md#L64-L103",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/docs/manual-denovo.zh.md"
        ]
      }
    ],
    "results": [
      {
        "key": "run-directory",
        "label": "Find the entire run",
        "doc": "The dedicated directory contains the 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports subtrees and root run.manifest.json. Preserve this structure for sharing.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L677-L721"
        ],
        "output": "run_directory"
      },
      {
        "key": "html-report",
        "label": "Read the project report",
        "doc": "Open 04_reports/rnaseq_report.html. The bilingual main page embeds the guide, displayed PNGs, collected text tables and available QC child pages. The standalone guide remains beside it. Preserve the complete tree for original PNG/PDF downloads, fallback HTML bundles and dependencies that could not be embedded. A child page marked embedded may still reference a missing asset or an image through a relative URL in its CSS. The report overview depends on the mode and available outputs.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L471-L477",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1309-L1349",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2121-L2132",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2166-L2181",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1321-L1398",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2303-L2307",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2465-L2469"
        ]
      },
      {
        "key": "interpretation-guide",
        "label": "Read the bilingual interpretation guide",
        "doc": "The main report embeds its interpretation guide, which is also written separately to 04_reports/report_interpretation.html and 03_results/report/04_reports/report_interpretation.html. Read the offline bilingual guide for study design, QC, plots and statistics. The top summary uses top_interpretation; the child run.manifest.json uses outputs.interpretation_guide. The root run.manifest.json records top_report and provides no separate guide key.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1309-L1349",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1436-L1440",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1512-L1541",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1690-L1740"
        ]
      },
      {
        "key": "inputs",
        "label": "Locate the input audit",
        "doc": "00_inputs/standard_inputs.tsv records the input locations. Both modes copy samples.tsv and metadata.tsv. Reference mode also snapshots the GMT and an optional background. De novo mode copies protein_db.faa and go_map.tsv under 00_inputs. Sharing the whole run tree also shares those resource snapshots. The umbrella does not copy the FASTQ, genome or annotation here.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L758-L788"
        ]
      },
      {
        "key": "reference",
        "label": "Use the generated reference",
        "doc": "03_results/reference/03_results/ contains salmon_index/info.json, tx2gene.tsv and annotation/genes.gtf. The both analysis route also builds hisat2_index/genome; the optional both transcript indexer additionally requests Kallisto.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L847-L890"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "mode"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "reference"
            }
          ]
        }
      },
      {
        "key": "expression",
        "label": "Use the Salmon matrix",
        "doc": "The reference routes produce Salmon quantification and 03_results/expression/03_results/matrices/gene_counts.tsv. It feeds DE unless featurecounts is selected.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L892-L926"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "mode"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "reference"
            }
          ]
        }
      },
      {
        "key": "alignment",
        "label": "Find the alignment branch",
        "doc": "On route both, 03_results/alignment/ contains sorted BAMs and 04_reports/bam_files.tsv. Their list feeds 03_results/alignment_qc/ (SAMtools, RSeQC and Qualimap summaries) and 03_results/count/.",
        "kind": "directory",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L928-L1003"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "route"
          },
          "value": "both"
        }
      },
      {
        "key": "count-matrix",
        "label": "Find featureCounts gene counts",
        "doc": "03_results/count/03_results/matrices/gene_counts.tsv is produced on route both. It feeds DE only when featurecounts is explicitly selected.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1004-L1158"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "route"
          },
          "value": "both"
        }
      },
      {
        "key": "de-lists",
        "label": "Inspect DE and its ranked gene lists",
        "doc": "03_results/de/ holds the DESeq2 module. Under its 03_results/gene_lists/ open significant_genes.tsv and ranked_genes.tsv. The latter supplies ranking scores. Check 04_reports/flow_summary.tsv in the top directory for the actual counts_file. The same filenames hold gene features in reference mode and assembled transcript features in de novo mode. Keep the feature IDs from the selected matrix.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1027-L1209",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1150-L1174"
        ]
      },
      {
        "key": "enrichment",
        "label": "Inspect ORA and GSEA tables",
        "doc": "03_results/enrichment/03_results/enrichment/ora_results.tsv and gsea_results.tsv contain the two analyses. Reference mode uses annotation gene IDs, a user GMT and an optional background. De novo uses assembled transcript IDs and the GMT and background generated by the annotation subflow.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1253-L1283"
        ]
      },
      {
        "key": "filtered-inputs",
        "label": "Audit the optional background restriction",
        "doc": "02_intermediate/enrichment_inputs/ stores significant_genes.background.tsv, ranked_genes.background.tsv and background_filter.tsv. The top report copies the summary to 04_reports/enrichment_background_filter.tsv. A filtered ranking with no data rows stops the Flow. This happens automatically in de novo mode using its generated transcript background.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1210-L1252"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "background"
              }
            },
            {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mode"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "denovo"
                }
              ]
            }
          ]
        }
      },
      {
        "key": "figures",
        "label": "Open the collected plots",
        "doc": "03_results/plots/png/ and pdf/ store both formats for 14 expected plot roles, nine DE and five enrichment. 04_reports/plot_files.tsv records each original path, copy and byte size. A missing or empty required plot stops collection.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L403-L462"
        ]
      },
      {
        "key": "audit",
        "label": "Review provenance and failures",
        "doc": "04_reports/ contains subflows.tsv, commands.sh, versions.tsv, methods.txt and flow_summary.tsv. The root run.manifest.json records inputs, routes, dependencies and paths. Collector project_summary.tsv and collected_files.tsv are copied when nonempty. 01_logs/steps/ includes individual step logs and explicit skipped-branch entries.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1341-L1544"
        ]
      },
      {
        "key": "assembled-transcripts",
        "label": "Locate the filtered transcript FASTA",
        "doc": "03_results/denovo_assembly/03_results/transcripts/assembled_transcripts.filtered.fa supplies the sequences to both local de novo downstream subflows. Distinct assembled records can represent isoforms or fragments of one gene.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1046-L1089"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "transcript-matrices",
        "label": "Read transcript-level counts and TPM",
        "doc": "03_results/denovo_expression/03_results/matrices/ contains transcript_counts.tsv and transcript_tpm.tsv. The count table, keyed by transcript_id, enters DE. The umbrella supplies no transcript-to-gene mapping.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1091-L1121"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "transcript-annotation",
        "label": "Inspect local similarity evidence and GO inputs",
        "doc": "03_results/denovo_annotation/ records predicted proteins and local similarity-based annotation. Its 03_results/gene_sets/denovo_go.gmt and denovo_background.tsv supply enrichment automatically. The background is derived from transcript IDs associated with predicted proteins. At least one GO set is needed. Inspect evidence and coverage before interpreting any assigned term.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1124-L1156"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "denovo-report-metrics",
        "label": "Read the de novo report metrics",
        "doc": "Open 03_results/report/04_reports/key_metrics.tsv or inspect the metric cards in the main report. In the standard de novo route the collector labels the DE source as de novo transcript counts. Avg Salmon reads is the mean estimated_num_reads across samples from denovo_expression/04_reports/expression_summary.tsv. It describes quantification against assembled transcripts. If absent, Avg mapped %, featureCounts assigned and QC assigned tags display N/A (de novo). Numerical zero remains a value. Read the collector rows labelled Tested genes, Significant genes and Up / down genes as transcript features on this route. The umbrella copies selected summary tables to 04_reports but leaves key_metrics.tsv in the collector directory.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1309-L1354",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1433-L1530",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1538-L1637",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2420-L2435"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "denovo"
            }
          ]
        }
      },
      {
        "key": "replace",
        "label": "Account for managed replacement",
        "doc": "Using --force in an existing dedicated directory clears the full contents of the five named subtrees and removes run.manifest.json. Later validation or a failed stage can leave a partial run.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L634-L684"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "force"
          },
          "value": true
        }
      },
      {
        "key": "diagnostics",
        "label": "Follow progress and completion",
        "doc": "Progress and failures go to stderr and to 01_logs/flow.log once initialized. Successful final messages identify the top report and the flow summary.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L261-L272",
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1558-L1559"
        ]
      },
      {
        "key": "embedded-report-materials",
        "label": "Inspect embedded and fallback report files",
        "doc": "Under 03_results/report/04_reports/, embedded_html_reports.tsv records the status of collected child pages. The main HTML carries available embedded child pages, tables and displayed PNGs. Original copies for audit and download remain under 03_results/report/03_results/collected_html/, collected_tables/ and collected_plots/. Relative references inside a child page or its CSS can still need the original files. PDF downloads and external destinations also remain separate.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-standard-flow/blob/54ac107a934f7772bfafa90bdb7c6e1e7210acd4/src/main.taf#L1324-L1356",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1321-L1398",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2422-L2435",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2465-L2469"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "Four basic usages separate reference indexing, count source and explicit de novo assembly. Global rules represent mode resources, forbidden de novo inputs, the two Salmon settings, relevant numeric bounds and the conditional Trinity requirement. Native lexical, cross-field and file-content checks, cohort suitability, resource availability, external file staging and downstream runtime behavior remain separate. Each manual @step-name: … @: supplies arguments to a named downstream invocation. A block cannot enable its stage. For example, with reference indexer both, the optional @index-kallisto-index-step: -k 25 @: reaches Kallisto separately from the top-level --kmer. Ordinary runs need no block. Keep the managed files, identifiers and report paths intact when supplying advanced options."
    }
  }
}
