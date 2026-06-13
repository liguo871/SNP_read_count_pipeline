#!/bin/bash 
#nohup ls ./STAR2_files/*uniq.bam | nohup xargs -n 1 -I {} -P 6 /bin/bash ./Scripts/7_vcf2read.sh {} &

file=$1
pref=${file/-uniq.bam/}
input1=$pref"_DP5.vcf"
input2=$pref"_DP10.vcf"
p1=$pref"_DP5_read.txt"
p2=$pref"_DP10_read.txt"

perl -nlae 'next if /^#/;print "$F[0]\t$F[1]\t$F[3]\t$F[4]\t$1\t0" if /:(\d+)$/;print "$F[0]\t$F[1]\t$F[3]\t$F[4]\t$1\t$2" if /:(\d+),(\d+)$/' $input1 > $p1 && \
perl -nlae 'next if /^#/;print "$F[0]\t$F[1]\t$F[3]\t$F[4]\t$1\t0" if /:(\d+)$/;print "$F[0]\t$F[1]\t$F[3]\t$F[4]\t$1\t$2" if /:(\d+),(\d+)$/' $input2 > $p2
