project="project-GyJ8Z08JVByxBJyxb0fBx56P"

input_file_names=()
chromosomes=(19)
for chrom in "${chromosomes[@]}"
do
    input_file_names+=("-iin=${project}:/Bulk/Exome sequences/Population level exome OQFE variants, BGEN format - final release/ukb23159_c${chrom}_b0_v1.bgen")
    input_file_names+=("-iin=${project}:/Bulk/Exome sequences/Population level exome OQFE variants, BGEN format - final release/ukb23159_c${chrom}_b0_v1.sample")
done

SUFFIX=WES
FAM_FILE=filtered_genotyped_individuals_${SUFFIX}.fam

trait_loco_files=()
for trait_num in $(seq 1)
do
    trait_loco_files+=("-iin=${project}:/REGENIE/Step 1/${SUFFIX}/LoFs_LDL/wgr_fit_${SUFFIX}_${trait_num}.loco.gz")
done

dx run swiss-army-knife \
    "${input_file_names[@]}" \
    -iin="${project}:/Individuals/${FAM_FILE}" \
    -iin="${project}:/Phenotypes/covariates_processed.${SUFFIX}.tsv" \
    -iin="${project}:/Phenotypes/phenotypes_LDL.tsv" \
    -iin="${project}:/create_annot/lof_annotations_final.tsv" \
    -iin="${project}:/create_annot/lof_sets.tsv" \
    -iin="${project}:/create_annot/lof_masks.tsv" \
    -iin="${project}:/REGENIE/Step 1/WES/LoFs_LDL/wgr_fit_WES_pred.list" \
    "${trait_loco_files[@]}" \
    -imount_inputs=true \
    -icmd="
    tmp_dir=\$(mktemp -d) ;

    sed s/\\\\/.*\\\\///g wgr_fit_${SUFFIX}_pred.list > \${tmp_dir}/wgr_fit_${SUFFIX}_pred.list ;
    chromosomes=(19) ;
    for chrom in \"\${chromosomes[@]}\" ;
    do

        regenie \
            --step 2 \
            --bgen ukb23159_c\${chrom}_b0_v1.bgen \
            --sample ukb23159_c\${chrom}_b0_v1.sample \
            --keep ${FAM_FILE} \
            --ref-first \
            --covarFile covariates_processed.${SUFFIX}.tsv \
            --phenoFile phenotypes_LDL.tsv \
            --anno-file lof_annotations_final.tsv \
            --set-list lof_sets.tsv \
            --aaf-bins 0.01 \
            --mask-def lof_masks.tsv \
            --write-mask \
            --pred \${tmp_dir}/wgr_fit_${SUFFIX}_pred.list \
            --bsize 400 \
            --qt \
            --apply-rint \
            --gz \
            --verbose \
            --extract-setlist "ENSG00000130164" \
            --out \${tmp_dir}/fit_out_\${chrom} ;

        mv \${tmp_dir}/fit_out_\${chrom}_masks.bed UKB_LoF_\${chrom}.bed ;
        mv \${tmp_dir}/fit_out_\${chrom}_masks.bim UKB_LoF_\${chrom}.bim ;
        mv \${tmp_dir}/fit_out_\${chrom}_masks.fam UKB_LoF_\${chrom}.fam ;

    done ;

    cut -d ' ' -f 1 wgr_fit_${SUFFIX}_pred.list > \${tmp_dir}/fields.txt ;

    while read field ;
    do 

        echo \"CHROM GENPOS ID ALLELE0 ALLELE1 A1FREQ N TEST BETA SE CHISQ LOG10P EXTRA\" > \${tmp_dir}/\${field}.regenie.header ;

        gzip \${tmp_dir}/\${field}.regenie.header ;

        chrom_file_names=() ;
        for chrom in \"\${chromosomes[@]}\" ;
        do

            gunzip -c \${tmp_dir}/fit_out_\${chrom}_\${field}.regenie.gz | sed '1,2d' | gzip > \${tmp_dir}/fit_out_\${chrom}_\${field}_no_header.regenie.gz ;

            rm \${tmp_dir}/fit_out_\${chrom}_\${field}.regenie.gz ;
            
            chrom_file_names+=(\"\${tmp_dir}/fit_out_\${chrom}_\${field}_no_header.regenie.gz\") ;
            
        done ;

        cat \${tmp_dir}/\${field}.regenie.header.gz \${chrom_file_names[@]} > \${field}.${SUFFIX}.regenie.gz ;

    done <\${tmp_dir}/fields.txt;
    " \
    --destination "${project}:/REGENIE/Step 2/" \
    --instance-type mem2_ssd2_v2_x8 \
    --priority high \
    --name "REGENIE Step 2_LDL (LoF)" \
    --yes
