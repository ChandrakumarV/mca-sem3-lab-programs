# Big Data — R Setup

## 1. Install R (once per PC)

Run `R-4.6.2-win.exe` from the project root. Add this folder to your Windows user **Path** (adjust for your installation):

```text
C:\Program Files\R\R-4.6.2\bin
```

Reopen PowerShell and check:

```powershell
R.exe --version
```

## 2. Start R

Run in PowerShell; change the path if needed:

```powershell
cd E:\Partical\big_data
R.exe
```

## 3. Install packages (once)

Run inside R:

```r
install.packages(c("readxl", "writexl", "arules", "cluster"),
                 repos = "https://cloud.r-project.org")
```

## 4. Run any program

Run these individually inside R:

```r
source("1_numerical_operations.R")
source("2_data_import_export.R")
source("3_matrix_operations.R")
source("4_association_mining_clustering.R")
source("5_data_preprocessing.R")
source("6_simple_linear_regression.R")
source("7_market_basket_apriori.R")
source("8_stock_time_series.R")
```

- Program 1 needs this interactive R session: enter numbers such as `10 20 30 40` when prompted.
- Programs 6 and 8 show plots.
- Program 2 creates or overwrites `data.csv`, `data.txt`, and `data.xlsx` in the current folder.

Clear the R console:

```r
shell("cls")
```

```r
cat("\014")
```

Exit R:

```r
q(save = "no")
```

Next time, repeat steps 2 and 4.
