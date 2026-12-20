mkdir clean
mkdir NR
mkdir quality

#sh make_sortmerna_db.sh

ls raw/*.R1.fq.gz >name.txt

perl generate_sortmerna.pl
sh run_sortmerna-hisat2-all.sh

