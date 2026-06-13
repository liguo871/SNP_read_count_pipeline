#!/bin/bash 
#nohup ls ./STAR2_files/*uniq.bam | nohup xargs -n 1 -I {} -P 6 /bin/bash ./Scripts/6_bcftools_DP5\&10_vcf.sh {} &

file=$1
pref=${file/-uniq.bam/}
input=$pref".filtered.vcf"
p1=$pref"_DP5.vcf"
p2=$pref"_DP10.vcf"

/data/software/01-anaconda3/envs/wuying/bin/bcftools filter -i 'INFO/DP>5' $input -O v -o $p1 && \
/data/software/01-anaconda3/envs/wuying/bin/bcftools filter -i 'INFO/DP>10' $input -O v -o $p2
