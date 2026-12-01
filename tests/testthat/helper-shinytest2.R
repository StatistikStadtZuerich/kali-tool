# reactable stores a hash ("dataKey") of its data and columns definitions.
# the hash differs between devtools::test() (load_all()) and devtools::check() (installed package) although the table content is identical
# replace has with fixec placeholder before comparing snapshots
fix_reactable_key <- function(lines) {
  sub('"dataKey": "[0-9a-f]+"', '"dataKey": "<hash>"', lines)
}

# Start app in a headless Chrome browser
# tests/testthat/helper-shinytest2.R
start_kali_app <- function(name) {
  app_dir <- if (testthat::is_checking()) {
    run_app()                      # R CMD check: KALI ist installiert
  } else {
    testthat::test_path("../..")   # devtools::test(): app.R im Projektordner
  }

  shinytest2::AppDriver$new(
    app_dir = app_dir,
    name = name,
    seed = 123,
    height = 953,
    width = 1619,
    load_timeout = 60000
  )
}

