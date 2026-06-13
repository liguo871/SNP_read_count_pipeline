#!/bin/bash
#ls ./STAR2_files/*_star_outAligned.out.sam | xargs -n 1 -P 6 -I {} /bin/bash ./Scripts/4_sam2bam.sh {} &

file=$1

pref=${file/_star_outAligned.out.sam/}
samtools_input=${file}
p1=${pref}"-uniq.bam"
p2=${pref}"-uniq.sorted"
p3=${p2}".bam"
p4=${pref}".count"

samtools view -bS ${samtools_input} > ${p1} &&
samtools sort ${p1} ${p2} &&
htseq-count -s no -t gene -i ID -f bam ${p3} /data/Users/wuying/files/rice.gff3 > ${p4}
