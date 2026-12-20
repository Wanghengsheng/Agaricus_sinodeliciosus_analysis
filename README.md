Scripts (as delivered, unmodified)
==================================
run-sortmerna.sh          stage 1 master script (from 序列拆分/): creates clean/, NR/,
                          quality/, lists raw/*.R1.fq.gz -> generate_sortmerna.pl -> runs the
                          command file
generate_sortmerna.pl     stage 1 command generator: for each sample, fastp then SortMeRNA
                          (8 SILVA/Rfam rRNA databases; --paired_in --fastx --out2)
001.micro_run.sh          stage 2 master script (from metagenome/, GBK comments): runs the
                          Bracken-build Kraken2/k-mer steps, calls 02.step2_step3_run.pl,
                          then the Bracken/kreport2mpa report steps
02.step2_step3_run.pl     stage 2 per-sample Kraken2: kraken2 --db /data2/database/kraken2-db
                          --threads 24 --report kreport2/<sample>_kreport2 --paired
                          clean/<sample>_1.fq clean/<sample>_2.fq > kraken2/<sample>.kraken2
                          (per-read output then deleted)

Software and parameters for every step: ../04_environment/software_versions.txt
Bracken-related scripts/outputs (not used): ../03_not_used_bracken/
