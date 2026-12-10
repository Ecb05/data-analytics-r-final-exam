# Program 3: Matrix operations using values entered by the user
# Concepts: matrix dimensions, row/column indexing, nested loops, %*%, solve(), t(), det()

m <- as.integer(readline("Enter number of rows: "))
n <- as.integer(readline("Enter number of columns: "))
if (is.na(m) || is.na(n) || m < 1 || n < 1) stop("Rows and columns must be positive integers.")

read_matrix <- function(label, rows, cols) {
  result <- matrix(0, nrow = rows, ncol = cols)
  cat("Enter", label, "elements row by row:\n")
  for (i in seq_len(rows)) {
    for (j in seq_len(cols)) {
      value <- suppressWarnings(as.numeric(readline(sprintf("%s[%d,%d]: ", label, i, j))))
      if (is.na(value)) stop("Please enter numeric matrix elements only.")
      result[i, j] <- value
    }
  }
  result
}

A <- read_matrix("A", m, n)
B <- read_matrix("B", m, n)
cat("\nMatrix A:\n"); print(A)
cat("\nMatrix B:\n"); print(B)
cat("\nAddition (A + B):\n"); print(A + B)
cat("\nSubtraction (A - B):\n"); print(A - B)

if (nrow(A) == ncol(B)) {
  cat("\nMatrix multiplication (A %*% B):\n"); print(A %*% B)
} else {
  cat("\nA %*% B is not possible: columns of A must equal rows of B.\n")
}

if (nrow(A) == ncol(A)) {
  if (abs(det(A)) > .Machine$double.eps) {
    cat("\nInverse of A:\n"); print(solve(A))
    cat("\nMatrix division A %*% inverse(A):\n"); print(A %*% solve(A))
  } else {
    cat("\nA has no inverse because its determinant is zero (singular matrix).\n")
  }
} else {
  cat("\nInverse is possible only for a square matrix.\n")
}
cat("\nTranspose of A:\n"); print(t(A))
