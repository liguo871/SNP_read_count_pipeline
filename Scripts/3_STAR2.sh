#!/bin/bash                                                                                                             

star=/data/Users/wuying/Transcriptome_gene_silence_active/programs/STAR-2.6.1a/bin/Linux_x86_64/STAR
index=/data/Users/liguo/liantao_220629_STAR/index_2pass/

for i in `ls ./Raw_Data/ | grep '.*_1.fq.gz'`
	do
		pref=${i/1.fq.gz/}
		p1="./Raw_Data/"${pref}"1.fq.gz"
		p2="./Raw_Data/"${pref}"2.fq.gz"
		star_out="./STAR2_files/"${pref}"star_out"

		${star} --runThreadN 15 --genomeDir $index --readFilesCommand zcat \
		--outFilterMismatchNoverReadLmax 0.05 --outFilterMultimapNmax 1 --outFilterMismatchNmax 8 \
		--readFilesIn ${p1} ${p2} --outFileNamePrefix ${star_out}
		done

