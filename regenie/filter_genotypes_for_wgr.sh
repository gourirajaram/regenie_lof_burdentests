project="project-GyJ8Z08JVByxBJyxb0fBx56P"

input_file_names=()
chromosomes=( $(seq 1 22) XY )
for chrom in "${chromosomes[@]}"
do
    input_file_names+=("-iin=${project}:/Bulk/Genotype Results/Genotype calls/ukb22418_c${chrom}_b0_v2.bed")
    input_file_names+=("-iin=${project}:/Bulk/Genotype Results/Genotype calls/ukb22418_c${chrom}_b0_v2.bim")
    input_file_names+=("-iin=${project}:/Bulk/Genotype Results/Genotype calls/ukb22418_c${chrom}_b0_v2.fam")
done

SUFFIX=WES
FAM_FILE=filtered_genotyped_individuals_${SUFFIX}.fam

# 1. Create a temporary directory
# 2. Perform LD pruning with a 1000 variant window, 100 variant slide, and r^2 < 0.9 prune cut off
# 3. Filter each chromosome to MAF > 0.01, Genotyping Missingness < 0.10, HWE p-value > 1E-15  and save
# 4. Merge all chromosome binary files into one
dx run swiss-army-knife \
    "${input_file_names[@]}" \
    -iin="${project}:/Individuals/${FAM_FILE}" \
    -imount_inputs=true \
    -icmd="
    tmp_dir=\$(mktemp -d) ;
    
    chromosomes=( \$(seq 1 22) XY ) ;
    for chrom in \"\${chromosomes[@]}\" ;
        do plink2 \
            --bfile ukb22418_c\${chrom}_b0_v2 \
            --indep-pairwise 1000 100 0.9 \
            --memory 31000 \
            --threads 16 \
            --out \${tmp_dir}/ukb22418_c\${chrom}_b0_v2 ;
        plink2 \
            --bfile ukb22418_c\${chrom}_b0_v2 \
            --extract \${tmp_dir}/ukb22418_c\${chrom}_b0_v2.prune.in \
            --maf 0.01 \
            --geno 0.10 \
            --hwe 1E-15 \
            --memory 31000 \
            --threads 16 \
            --make-pgen \
            --out \${tmp_dir}/ukb22418_c\${chrom}_b0_v2_pruned ;
    done ;
    
    touch \${tmp_dir}/ukb22418_list.txt ;
    for chrom in \"\${chromosomes[@]}\" ;
        do echo \"\${tmp_dir}/ukb22418_c\${chrom}_b0_v2_pruned\" >> \${tmp_dir}/ukb22418_list.txt ;
    done ;
    
    plink2 \
        --memory 31000 \
        --threads 16 \
        --pmerge-list \${tmp_dir}/ukb22418_list.txt \
        --keep ${FAM_FILE} \
        --export bgen-1.2 'bits=8' \
        --out \${tmp_dir}/ukb22418_array_pruned_for_WGR.${SUFFIX} ;

    mv \${tmp_dir}/ukb22418_array_pruned_for_WGR.${SUFFIX}.bgen ./ ;
    mv \${tmp_dir}/ukb22418_array_pruned_for_WGR.${SUFFIX}.sample ./ ;
    " \
    --destination "${project}:/Genotypes/Whole Genome Regression/" \
    --instance-type mem1_ssd1_v2_x16 \
    --priority high \
    --name "Filter Genotypes for WGR" \
    --yes
