project="project-GyJ8Z08JVByxBJyxb0fBx56P"

SUFFIX=WES


dx run swiss-army-knife \
    -iin="${project}:/Genotypes/Whole Genome Regression/ukb22418_array_pruned_for_WGR.${SUFFIX}.bgen" \
    -iin="${project}:/Genotypes/Whole Genome Regression/ukb22418_array_pruned_for_WGR.${SUFFIX}.sample" \
    -iin="${project}:/Phenotypes/covariates_processed.${SUFFIX}.tsv" \
    -iin="${project}:/Phenotypes/phenotypes_LDL.tsv" \
    -imount_inputs=true \
    -icmd="
    tmp_dir=\$(mktemp -d) ;

    regenie \
        --step 1 \
        --bgen ukb22418_array_pruned_for_WGR.${SUFFIX}.bgen \
        --sample ukb22418_array_pruned_for_WGR.${SUFFIX}.sample \
        --ref-first \
        --covarFile covariates_processed.${SUFFIX}.tsv \
        --phenoFile phenotypes_LDL.tsv \
        --bsize 1000 \
        --qt \
        --apply-rint \
        --gz \
        --verbose \
        --lowmem \
        --lowmem-prefix \${tmp_dir}/tmp_rg \
        --out wgr_fit_${SUFFIX} ;
    " \
    --destination "${project}:/REGENIE/Step 1/${SUFFIX}/LoFs_LDL/" \
    --instance-type mem2_ssd2_v2_x32 \
    --priority high \
    --name "REGENIE Step 1_LDL (LoFs - ${SUFFIX})" \
    --yes
