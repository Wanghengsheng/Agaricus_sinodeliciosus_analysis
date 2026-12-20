#!/usr/bin/perl -w
use strict;

my $inputFile = "name.txt";
my $outputFile = "run_sortmerna-hisat2-all.sh";
open FD_IN,$inputFile or die "open $inputFile error! $!";
open FD_OUT,">$outputFile" or die "open $outputFile error! $!";

while(my $file=<FD_IN>)
{
if($file){	
chomp $file;
my $file_name=$file;
$file_name=~s/raw\///;
$file_name=~s/.R1.fq.gz//;
      
print FD_OUT "
fastp -i raw/$file_name.R1.fq.gz -I raw/$file_name.R2.fq.gz -o clean/$file_name.1.fq -O clean/$file_name.2.fq -q 20 -u 50 -l 40 -n 7 -e 20 -3 --thread 16  -j  quality/$file_name.json -h quality/$file_name.html

rm index/kvdb/* -rf
rm index/readb/* -rf


sortmerna --index 0 --threads 24 \\
--ref rRNA_databases/silva-bac-16s-id90.fasta \\
--ref rRNA_databases/silva-bac-23s-id98.fasta \\
--ref rRNA_databases/silva-arc-16s-id95.fasta \\
--ref rRNA_databases/silva-arc-23s-id98.fasta \\
--ref rRNA_databases/silva-euk-18s-id95.fasta \\
--ref rRNA_databases/silva-euk-28s-id98.fasta \\
--ref rRNA_databases/rfam-5s-database-id98.fasta \\
--ref rRNA_databases/rfam-5.8s-database-id98.fasta \\
--workdir index \\
--reads clean/$file_name.1.fq \\
--reads clean/$file_name.2.fq \\
--aligned \"NR\/$file_name\_rRNA\" --other \"NR\/$file_name\_clean\" --paired_in --fastx  --out2

rm index/kvdb/* -rf
rm index/readb/* -rf

rm clean/$file_name.1.fq -rf
rm clean/$file_name.2.fq -rf
#rm NR/*clean* -rf
pigz NR\/*.fq



 ";
}        
}
close FD_IN;
close FD_OUT;


