### Burden tests
This is a subset of the scripts I'd run for my project "Leveraging interactions to identify key genes associated with complex traits" as a research associate at the [Mostafavi Lab, NYU Langone](https://www.mostafavilab.org/). <br><br>
Burden tests are statistical tests that evaluate whether the aggregate effects of rare variants (generally LoFs, or missense variants) within a specific genomic region are significantly associated with a disease, trait or phenotype. [REGENIE](https://www.nature.com/articles/s41588-021-00870-7) is a tool to perform burden tests that fits a whole-genome regression model to measure polygenic background effects, and tests individual variants' association with a phenotype after adjusting for the background effects. <br><br>
The pipeline in this repository details steps to perform burden tests on UK Biobank traits using loss-of-function variants. It has been adapted primarily from the below papers:<br><br>
a) Milind, N., Smith, C. J., Zhu, H., Spence, J. P., & Pritchard, J. K. (2024). Buffering and non-monotonic behavior of gene dosage response curves for human complex traits. Cell Genomics https://www.cell.com/cell-genomics/fulltext/S2666-979X(26)00083-2 <br>
b) Mbatchou, J., Barnard, L., Backman, J. et al. Computationally efficient whole-genome regression for quantitative and binary traits. Nat Genet 53, 1097–1103 (2021). https://doi.org/10.1038/s41588-021-00870-7

Scripts specific to regenie-based burden tests for the project ___Leveraging interactions to identify key trait genes___ <br> 
To be implemented in the following order: <br>
a) `data_extraction`  - extract and collate phenotypes and covariates data for analyses <br>
b) `wes_rare_variant_pcs` - calculate PCs of exome rare variants using [`FlashPCA`](https://github.com/gabraham/flashpca) <br>
c) `annotations` - annotate variants using [VEP](https://genomebiology.biomedcentral.com/articles/10.1186/s13059-016-0974-4) & [LOFTEE plugin](https://github.com/konradjk/loftee). Create required annotation files for REGENIE analyses <br>
d) `regenie` - run [REGENIE](https://www.nature.com/articles/s41588-021-00870-7) for gene-based rare variant burden analyses <br> <br>

**References** <br>
- https://dnanexus.gitbook.io/uk-biobank-rap/science-corner/burden-testing-with-wes
- https://github.com/gourirajaram/ukbrap_guide - guide on using the various tools on the UKB-RAP platform
