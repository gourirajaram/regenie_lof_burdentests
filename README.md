Scripts specific to regenie-based burden tests for the project ___Leveraging interactions to identify key trait genes___ <br> 
To be implemented in the following order: <br>
a) `data_extraction_projectspecific`  - extract and collate phenotypes and covariates data for analyses <br>
b) `wes_rare_variant_pcs` - calculate PCs of exome rare variants using [`FlashPCA`](https://github.com/gabraham/flashpca) <br>
c) `annotations` - annotate variants using [VEP](https://genomebiology.biomedcentral.com/articles/10.1186/s13059-016-0974-4) & [LOFTEE plugin](https://github.com/konradjk/loftee). Create required annotation files for REGENIE analyses <br>
d) `regenie` - run [REGENIE](https://www.nature.com/articles/s41588-021-00870-7) for gene-based rare variant burden analyses <br> 

**References** <br>
- Milind, N., Smith, C. J., Zhu, H., Spence, J. P., & Pritchard, J. K. (2024). Buffering and non-monotonic behavior of gene dosage response curves for human complex traits. medRxiv. https://doi.org/10.1101/2024.11.11.24317065 <br>
- https://dnanexus.gitbook.io/uk-biobank-rap/science-corner/burden-testing-with-wes
