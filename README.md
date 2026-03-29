# Homebrew Tap for Locus

Genomic data packaging, integrity verification, and repository deposition.

## Install

```bash
brew install shandley/locus/locus
```

## Usage

```bash
locus package ./delivery/ --organism "Homo sapiens"
locus verify ./delivery/
locus deposit ./delivery/ --target sra --bioproject PRJNA999999
```

See the [main repository](https://github.com/shandley/locus) for full documentation.
