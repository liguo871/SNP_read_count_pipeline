#!/bin/bash 
#nohup ls ./STAR2_files/*uniq.bam | nohup xargs -n 1 -I {} -P 6 /bin/bash ./Scripts/8_perl2genesnpcount.sh {} &

file=$1
pref=${file/-uniq.bam/}
input1=$pref"_DP5_read.txt"
input2=$pref"_DP10_read.txt"
p1=$pref"_DP5_genesnpcount.txt"
p2=$pref"_DP10_genesnpcount.txt"

perl /data/Users/liguo/Partitioning_project/homoeolog_analysis/homeolog_analysis_perl_scripts/modified.pl \
/data/Users/liguo/Partitioning_project/homoeolog_analysis/homeolog_analysis_perl_scripts/SNP_gene.bed \
$input1 > $p1 && \
perl /data/Users/liguo/Partitioning_project/homoeolog_analysis/homeolog_analysis_perl_scripts/modified.pl \
/data/Users/liguo/Partitioning_project/homoeolog_analysis/homeolog_analysis_perl_scripts/SNP_gene.bed \
$input2 > $p2
