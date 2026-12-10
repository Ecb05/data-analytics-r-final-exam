# Program 6 - Dimensionality reduction using PCA (house dataset)

## Aim
Apply Principal Component Analysis (PCA) to numeric house features (Price, SqFt, Bedrooms, Bathrooms) and inspect the components and their explained variance.

## Concepts involved
- **Dimensionality reduction:** represents data using fewer derived variables while retaining as much variation as possible.
- **PCA:** creates orthogonal (uncorrelated) principal components, ordered by the amount of variance they explain.
- **Standardization:** `scale()` centers variables and scales them to comparable units; this matters because Price and room counts have very different magnitudes.
- **`prcomp()`:** performs PCA using singular value decomposition. `rotation` contains component loadings; `x` contains transformed observation scores.
- **Explained variance:** `summary(pca_result)` reports standard deviations, proportion of variance, and cumulative proportion.
- **Scree plot:** plots component variances to help assess how many components to retain.
- **Biplot:** displays observations and variable directions/loadings in the component plane.

## Libraries and installation
This repository's PCA implementation uses base R only (`scale()`, `prcomp()`, `summary()`, `screeplot()`, `biplot()`). The source PDF installs `ggplot2` and `caret`, but they are not needed by the shown PCA code.

## RStudio steps
1. Open `program.R` and click **Source**.
2. Read the PCA summary, loading matrix, and scores in the Console.
3. Find the **Plots** pane for the scree plot and biplot. Use **Zoom** to enlarge them.
4. The sample house data is embedded in the script, so no external file is required.

## Interpretation
- A loading indicates how strongly an original variable contributes to a component.
- A score gives the position of an observation in the component coordinate system.
- A larger proportion of variance means that component explains more of the original variability.
- A scree plot often shows a sharp bend (elbow); components before that bend may capture most of the variation.

## Note about the supplied PDF
The PDF calls `scale(data_numeric)` and then calls `prcomp(..., center=TRUE, scale.=TRUE)`, which scales a second time. This runnable version standardizes once with `scale()` and passes `scale.=FALSE` to `prcomp()`, avoiding redundant scaling while preserving the intended PCA workflow.

## Viva practice
1. Expand PCA. Principal Component Analysis.
2. Why is scaling important? Features have different units and ranges; without scaling, high-magnitude variables may dominate.
3. What is a principal component? A linear combination of original variables that captures variance, with components mutually orthogonal.
4. What is stored in `rotation`? The component loading vectors.
5. What is stored in `x`? The observation scores in principal-component space.
