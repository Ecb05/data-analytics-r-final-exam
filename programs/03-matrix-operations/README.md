# Program 3 - Matrix operations from user input

## Aim
Read two matrices from the user and perform addition, subtraction, multiplication, inverse, transpose, and division using matrix/vector concepts in R.

## Concepts involved
- **Matrix:** a two-dimensional homogeneous data structure created by `matrix()`.
- **Dimensions:** `nrow()` and `ncol()` give row and column counts.
- **Indexing:** `A[i, j]` accesses a value at row `i`, column `j`.
- **Nested loops:** the outer loop reads rows and the inner loop reads columns.
- **Matrix addition/subtraction:** `A + B` and `A - B`; both matrices must have compatible dimensions (here both are entered with the same dimensions).
- **Matrix multiplication:** `A %*% B`; number of columns in A must equal number of rows in B.
- **Determinant and inverse:** `det(A)` and `solve(A)`; inverse exists only for a square, nonsingular matrix.
- **Transpose:** `t(A)` swaps rows and columns.
- **Matrix division in this lab:** the PDF implements division as `A %*% inverse(A)`.

## Libraries and installation
No extra packages. `matrix()`, `det()`, `solve()`, and `t()` are base R functions.

## RStudio steps
1. Open the repository project and open `program.R`.
2. Click **Source**. The program will prompt in the **Console**.
3. Enter positive integer dimensions.
4. Enter every element of matrix A, followed by every element of matrix B, one prompt at a time.
5. Review each result in the Console.

Example: for a 2 x 2 matrix A, enter `2` rows, `2` columns, then A values `1, 3, 5, 2`; then enter B values when prompted.

**Important:** use a square matrix if you want to demonstrate inverse and the PDF's division operation. A non-square matrix can still be transposed and, depending on dimensions, multiplied.

## Key formula / conditions
- Addition/subtraction: same dimensions.
- Multiplication: `(m x n) %*% (n x p) = (m x p)`.
- Inverse: square matrix and determinant not equal to zero.
- Transpose: `(m x n)` becomes `(n x m)`.
- The identity check is `A %*% solve(A)`, which should be approximately an identity matrix (small floating-point errors can appear).

## Viva practice
1. What is a matrix? A rectangular arrangement of elements of the same type in rows and columns.
2. Difference between `*` and `%*%`? `*` is element-wise multiplication; `%*%` is matrix multiplication.
3. When does an inverse exist? For a square matrix with non-zero determinant.
4. What does `solve(A)` return? The inverse of A when A is invertible; it can also solve linear systems.
5. What does transpose do? Interchanges rows and columns.
