Scripts to estimate rare variant PCs from UK-Biobank whole-exome sequencing data using [`FlashPCA`](https://github.com/gabraham/flashpca). <br>
The below scripts require [dx-toolkit](https://documentation.dnanexus.com/downloads) installed on your local command line tool. <br>
To be run in the following order : <br>
1) `flashpca_docker.sh` - downloads flashpca docker image from [docker hub](https://hub.docker.com/r/nikhilmilind/flashpca2) and creates a new image in your UKB-RAP project. To be run on UKB-RAP . <br><br>
2) `filter_exome_rare_variants_for_PCs.sh` - variant filtering to include only variants with minor allele frequency (MAF) < 0.01 & minor allele count (MAC) > 20 <br> The _filtered_genotyped_individuals_WES.fam_ file for this analysis generated through the `individuals_for_analysis.ipynb` script which is deposited in `data_extraction_projectspecific` folder . To be run locally on CLI (eg: terminal) with `dxtoolkit` installed. <br><br>
3) `estimate_fine_structures_PCs.sh` - estimate principal components. To be run locally on CLI with `dxtoolkit` installed. 
