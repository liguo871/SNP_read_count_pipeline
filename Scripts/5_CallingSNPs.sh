#!/bin/bash 
#nohup ls ./STAR2_files/*uniq.bam | nohup xargs -n 1 -I {} -P 6 /bin/bash ./Scripts/5_CallingSNPs.sh {} &

file=$1
pref=${file/-uniq.bam/}
samtools_input=$pref"-uniq.sorted.bam"
p1=$pref".vcf"
p2=$pref".filtered.vcf"

samtools index $samtools_input && \
/data/software/01-anaconda3/envs/wuying/bin/bcftools \
mpileup -f /data/Users/liguo/Partitioning_project/files/MSU7.fa \
-R /data/Users/liguo/Partitioning_project/files/9311_depth5_snp_position_list.txt \
-a AD,DP -O v $samtools_input | /data/software/01-anaconda3/envs/wuying/bin/bcftools call -mO v -o $p1 && \
perl -nle '(/^#/ or /0\/0/ or /0\/1/ or /1\/1/) and print' $p1 > $p2

