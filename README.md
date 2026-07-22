# Koi Behavior Analysis

This project analyzes koi fish behavioral responses to two stimuli: a human hand and a simulated crane predator stimulus.

The project is meant to show a complete small-data workflow: define behavioral categories, clean observations, calculate proportions, visualize group differences, and interpret a chi-square test with appropriate limits.

## Project Goal

Compare koi behavioral responses between a familiar human stimulus and a simulated predatory stimulus.

## Behavioral Categories

- Approach
- Flee
- Unbothered

## Tools Used

- R
- dplyr
- tidyr
- ggplot2
- Chi-square testing
- Microsoft Word for manuscript drafting

## Statistical Note

For a 2-by-3 comparison of stimulus type by behavior category, the chi-square degrees of freedom should be:

```text
(rows - 1) * (columns - 1) = (2 - 1) * (3 - 1) = 2
```

The chi-square test should be run on behavior counts, not on percentage summaries. The R script now builds a stimulus-by-behavior count table before running `chisq.test()`.

## Interpretation Guardrail

The manuscript and README should consistently state the same observed direction: koi were descriptively more unbothered by the human-hand stimulus and showed a stronger fleeing response to the simulated crane.

The statistical result should also be described carefully: a non-significant chi-square result means this dataset did not provide strong evidence of a difference between response distributions. It does not prove the two stimuli have identical effects.

## What I Did

- Organized categorical behavior observations.
- Calculated behavior proportions by stimulus condition.
- Visualized response patterns in R.
- Interpreted the chi-square test with attention to sample size, degrees of freedom, and non-significant results.

## Next Cleanup Before Featuring

- Keep the project framed as a small observational analysis, not a definitive animal-behavior study.
- Add raw or de-identified example data if the repository is intended to be fully reproducible.
- Consider adding exported figures directly to the repository for quick reviewer inspection.
