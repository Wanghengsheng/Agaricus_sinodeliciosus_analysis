#! /usr/bin/perl -w

opendir(myDir,"clean")||die();
while(my $sample_name=readdir(myDir))
{
  if($sample_name=~/_1.fq/i)
  {
    $sample_name=~s/\_1.fq//; 
########STEP 2: KRAKEN-CLASSIFY A SAMPLE AND GENERATE A REPORT FILE
##Bracken is compatible with Kraken 1.0 or Kraken 2.0. 
##Kraken 2.0 combines report generation into the main classification command with the addition of flag --report:

system ("kraken2 --db /data2/database/kraken2-db --threads 24 --report kreport2/$sample_name\_kreport2 --paired clean/$sample_name\_1.fq clean/$sample_name\_2.fq > kraken2/$sample_name.kraken2");
system ("rm -rf kraken2/$sample_name.kraken2");
			

########STEP 3: BRACKEN [ABUNDANCE ESTIMATION]
#Bracken can be run using either the bracken shell script or the est_abundance python script. The shell script will check that the database contains all necessary files. The python script requires specification of the exact path to the database files.

  }
}
closedir(myDir);







