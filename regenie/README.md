Scripts to perform exome-wide association tests using [REGENIE](https://www.nature.com/articles/s41588-021-00870-7#Sec2) for the Low density lipoprotein phenotype(Field ID [30780](https://biobank.ndph.ox.ac.uk/showcase/field.cgi?id=30780))
Bash scripts to be run on command line tool with `dx-toolkit` installed <br>
On terminal: <br>
- Login to your dna nexus project using `dx login` <br>
Run `bash script.sh` <br>
a) `process_LDL_pheno.ipynb` - process [LDL direct](https://biobank.ndph.ox.ac.uk/showcase/search.cgi?wot=0&srch=30780&yfirst=2000&ylast=2025) phenotype data for analysis. Instance 0 was chosen <br> b) `process_covar_WES_ind.ipynb` - process covariates file including age (`p21022`),
sex (`p31`),
age × sex,
age²,
20 genotyping PCs (`p22009`),
WES batch (`p32050`),
20 rare protein-coding variant PCs <br> c) Run `step1` and `step2` <br>
c) `filter_genotypes_for_wgr.sh` - filter genotype data for whole genome regression analyses for regenie step1 <br>
d) Run `regenie_step1_lofs.sh` <br>
e) Run `regenie_step2_lofs_ldl_all.sh` - burden test analyses for all protein-coding genes <br>
f) Run `regenie_step2_lofs_ldlr_ldl.sh` - burden test analyses for LDLR gene <br>

The below scripts are helper scripts to extract gene information, and find chromosome and ENSG IDs (They are independent of the above pipeline) <br>

To extract gene specific information from the .regenie file <br>
```bash
awk 'NR==1 || $3 ~ /^ENSG00000130164/ || $3 ~ /^ENSG00000084674/ {gsub(/ +/, ","); print}' ldl_adjusted_regression.WES.regenie > ldl_adjusted_ldlr_apob.csv
```
<br>
To find chromosome & ENSG ID of a gene -  <code>find_chrom_gene.ipynb</code> 
