library(conflicted)
library(bench)
library(Rcpp)
library(rextendr)


## Get Flags for cpp
Rcpp:::CxxFlags() |> print()

## Get info on rust toolchain
rust_sitrep()


r_for = function(n) {
  s = 0; for (i in seq_len(n)) {s = s + 1 / i}; s
}
r_vec = function(n) sum(1 / seq_len(n))
Rcpp::cppFunction("double r_cpp(int n) {
  double s = 0; for (int i = 1; i <= n; ++i) {s += 1.0 / i;} return s;
}")  # Compilation takes a few seconds here
rextendr::rust_function("fn r_rs(n: i64) -> f64 {
  let mut s = 0.0; for i in 1..=n {s = s + 1.0 / i as f64;} return s;
}")  # Compilation takes a few seconds here

n = 1000000L
df = bench::mark(r_for(n), r_vec(n), r_cpp(n), r_rs(n))
df
