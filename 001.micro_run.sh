##min 账户kraken2.0.8

if [ ! -d kraken2  ];then
  mkdir kraken2
fi

if [ ! -d kreport2  ];then
  mkdir kreport2
fi


#perl 01.Trimmomatic_clean-pair_default.pl 2>01.Trimmomatic_run.log

########STEP 1: BRACKEN-BUILD
###Step #1a: Search all library input sequences against the database using:
#kraken2 --db=${KRAKEN2_DB} --threads=10 <( find -L ${KRAKEN_DB}/library \( -name "*.fna" -o -name "*.fasta" -o -name "*.fa" \) -exec cat {} + ) > database.kraken

cat clean/*_1.fq >ALL_READS.1.fastq
cat clean/*_2.fq >ALL_READS.2.fastq

kraken2 --db=/data2/database/kraken2-db --threads=36 --paired ALL_READS.1.fastq ALL_READS.2.fastq> database.kraken

#rm *.fastq -rf

##Step #1b: Compute the classifications for each perfect read of ${READ_LENGTH} base pairs from one of the input sequences.
#./kmer2read_distr --seqid2taxid ${KRAKEN_DB}/seqid2taxid.map --taxonomy ${KRAKEN_DB}/taxonomy --kraken database.kraken --output database${READ_LEN}mers.kraken -k ${KMER_LEN} -l ${READ_LEN} -t ${THREADS}

kmer2read_distr --seqid2taxid /data2/database/kraken2-db/seqid2taxid.map --taxonomy /data2/database/kraken2-db/taxonomy --kraken database.kraken --output database100mer.kraken -k 35 -l 100 -t 40

##Step #1c: Generate kmer distribution file from the.
#python generate_kmer_distribution.py -i database${READ_LEN}mers.kraken; -o database${READ_LEN}mers.kmer_distrib

generate_kmer_distribution.py -i database100mer.kraken -o database100mers.kmer_distrib

rm -rf database.kraken
rm -rf database100mer.kraken

########STEP 2: KRAKEN-CLASSIFY A SAMPLE AND GENERATE A REPORT FILE
##Bracken is compatible with Kraken 1.0 or Kraken 2.0. 
##Kraken 2.0 combines report generation into the main classification command with the addition of flag --report:

#kraken2 --db=${KRAKEN2_DB} --threads ${THREADS} --report ${SAMPLE}.kreport2 ${SAMPLE} > ${SAMPLE}.kraken2

perl 02.step2_step3_run.pl    ##所有的序列也内嵌放在一起分析多样性了




##把多样性结果拆分
if [ ! -d bracken ];then
  mkdir bracken
fi

rm -rf bracken/*
cd bracken

mkdir C
mkdir D
mkdir F
mkdir G
mkdir O
mkdir P
mkdir S
cd ..




if [ ! -d kreport2-seperate  ];then
  mkdir kreport2-seperate
fi

rm -rf kreport2-seperate/*
cd kreport2-seperate
mkdir C
mkdir D
mkdir F
mkdir G
mkdir O
mkdir P
mkdir S
cd ..

if [ ! -d OTU ];then
  mkdir OTU
fi
rm -rf OTU/*
cd OTU
mkdir C
mkdir D
mkdir F
mkdir G
mkdir O
mkdir P
mkdir S
cd ..

cd kreport2
ls *_kreport2 >../kreport2_name.txt
cd ..
perl generate_report.pl
sh report.sh

#conda中一起安装
#megahit -1 ALL_READS.1.fastq -2 ALL_READS.1.fastq -t 32 -o metagenome --min-contig-len 500










