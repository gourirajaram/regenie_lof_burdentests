project="project-GyJ8Z08JVByxBJyxb0fBx56P"

input_file_names=()
chromosomes=( $(seq 1 22) X Y )
for chrom in "${chromosomes[@]}"
do
    input_file_names+=("-iin=${project}:/Bulk/Exome sequences/Population level exome OQFE variants, BGEN format - final release/ukb23159_c${chrom}_b0_v1.bgen")
    input_file_names+=("-iin=${project}:/Bulk/Exome sequences/Population level exome OQFE variants, BGEN format - final release/ukb23159_c${chrom}_b0_v1.sample")
done

SUFFIX=WES
FAM_FILE=filtered_genotyped_individuals_${SUFFIX}.fam

# 1. Create a temporary directory
# 2. Filter each chromosome to MAC > 20, MAF < 0.01
# 4. Merge all chromosome binary files into one
dx run swiss-army-knife \
    "${input_file_names[@]}" \
    -iin="${project}:/Individuals/${FAM_FILE}" \
    -imount_inputs=true \
    -icmd="
    tmp_dir=\$(mktemp -d) ;
    
    chromosomes=( \$(seq 1 22) X Y ) ;
    for chrom in \"\${chromosomes[@]}\" ;
        do plink2 \
            --bgen ukb23159_c\${chrom}_b0_v1.bgen ref-first \
            --sample ukb23159_c\${chrom}_b0_v1.sample \
            --mac 20 \
            --max-maf 0.01 \
            --memory 30000 \
            --threads 8 \
            --make-pgen \
            --out \${tmp_dir}/ukb23159_c\${chrom}_b0_v1_filtered ;
    done ;
    
    touch \${tmp_dir}/ukb23159_list.txt ;
    for chrom in \"\${chromosomes[@]}\" ;
        do echo \"\${tmp_dir}/ukb23159_c\${chrom}_b0_v1_filtered\" >> \${tmp_dir}/ukb23159_list.txt ;
    done ;
    
    plink2 \
        --memory 30000 \
        --threads 8 \
        --pmerge-list \${tmp_dir}/ukb23159_list.txt \
        --thin-count 300000 \
        --keep ${FAM_FILE} \
        --make-bed \
        --out \${tmp_dir}/ukb23159_exome_filtered_for_fine_structure_PCs.${SUFFIX} ;

    mv \${tmp_dir}/ukb23159_exome_filtered_for_fine_structure_PCs.${SUFFIX}.bed ./ ;
    mv \${tmp_dir}/ukb23159_exome_filtered_for_fine_structure_PCs.${SUFFIX}.bim ./ ;
    mv \${tmp_dir}/ukb23159_exome_filtered_for_fine_structure_PCs.${SUFFIX}.fam ./ ;
    " \
    --destination "${project}:/Genotypes/Rare Variant PCs/" \
    --instance-type mem2_ssd2_x8 \
    --priority high \
    --name "Filter Exome Rare Variants for PCs" \
    --yes
