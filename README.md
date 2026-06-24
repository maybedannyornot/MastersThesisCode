# Master's Thesis Code
This repository contains the scripts used to conduct the analyses for the master's thesis titled “Analysis of ionizing radiation-induced genomic changes in _Monascus purpureus_ in the context of bioactive pigments biosynthesis”

```
.
├── GDmarg2mut.sh
├── pipeline.py
└── README.md
```

## GDmarg2mut.sh
The _GDmarg2mut.sh_ file contains a simple bash script that adds records to GenomeDiff format files, converting marginal predictions into mutation predictions. The GenomeDiff format is used to store results from breseq (Deatherage & Barrick, 2014). GenomeDiff files contain several types of records. RA (read alignment) records are created for all identified mutations (regardless of whether they are considered certain or marginal predictions). Based on these, additional records are generated for mutation predictions. To export results from the GD format to the VCF format, all variants must be classified as mutation predictions. To achieve this, the script generates the missing records, causing a change in the mutation classification.

## pipeline.py
The _pipeline.py_ file contains a modified version of the pipeline created by Sulman et al. for annotation of 12 Fungi Associated with Fruit Tree Decline Syndrome in Ontario (Sulman et al., 2025). I used this pipeline in the annotation process for the _Monascus purpureus_ strains I analyzed. The full code provided by the authors can be found [here](https://github.com/Ellouzlab/Fun_pipeline). You can read more about their project [here](https://doi.org/10.1038/s41597-025-05192-5).

## Simple Variant Annotator
I also used the SVA tool, which has already been published in a separate repository and can be found [here](https://github.com/maybedannyornot/SVA).

# References
Deatherage, D. E., & Barrick, J. E. (2014). Identification of mutations in laboratory evolved microbes from next-generation sequencing data using breseq. Methods in Molecular Biology (Clifton, N.J.), 1151, 165–188. https://doi.org/10.1007/978-1-4939-0554-6_12

Sulman, M., Ilyukhin, E., Villanueva, O., Nguyen, H. D. T., Ali, S., & Ellouze, W. (2025). De novo Genome Assembly and Annotation of 12 Fungi Associated with Fruit Tree Decline Syndrome in ON, Canada. Scientific Data, 12(1), 1098. https://doi.org/10.1038/s41597-025-05192-5
