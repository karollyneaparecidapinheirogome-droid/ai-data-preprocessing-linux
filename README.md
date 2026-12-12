# AI Training Data Preprocessing Pipeline (Linux CLI)

## Overview
A lightweight, reproducible data cleaning and preprocessing pipeline built with native Linux command-line tools (`bash`, `grep`, `sort`, `uniq`, `cut`) to sanitize multilingual datasets (`PT-BR`, `EN`, `ES`) prior to AI model training and RLHF evaluation.

## Pipeline Features
- **Deduplication:** Removes exact duplicate prompt entries using `sort -u`.
- **Quality Filtering:** Discards empty, malformed, or invalid records (`grep ",valid"`).
- **Multilingual Analytics:** Automatically summarizes dataset distribution across Portuguese, English, and Spanish.

## Usage
```bash
chmod +x clean_pipeline.sh
./clean_pipeline.sh
```
