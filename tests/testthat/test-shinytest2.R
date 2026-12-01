test_that("check resetting of list choice", {
  app <- start_kali_app("abfrage1")
  withr::defer(app$stop())
  app$expect_values(transform = fix_reactable_key)

  # check resetting of list input when another input is changed
  initial_list_choice <- app$get_value(input = "input_module-select_liste")
  app$set_inputs(`input_module-select_liste` = "Schweizerische Volkspartei – SVP")
  new_list_choice <- app$get_value(input = "input_module-select_liste")
  expect_false(initial_list_choice == new_list_choice)
  app$set_inputs(`input_module-select_year` = "2010")
  # this should reset the list choice
  reset_list_choice <- app$get_value(input = "input_module-select_liste")
  expect_equal(initial_list_choice, reset_list_choice)

  # make main results appear
  app$click("ActionButtonId")
  app$wait_for_idle()
  # click on row
  app$set_inputs(
    `results_1-show_details` = 6,
    priority_ = "event"
  )
  app$wait_for_idle()
  # check all values
  app$expect_values(transform = fix_reactable_key)

  # check observe in main app: reset show_inputs when some input is changed
  # after a row has been clicked
  app$set_inputs(`input_module-wahlstatus_radio_button` = "gewählt", wait_ = TRUE)
  expect_equal(app$get_value(input = "results_1-show_details"), 0)
  app$wait_for_idle()

  app$expect_values(transform = fix_reactable_key)

  # click another row
  app$set_inputs(
    `results_1-show_details` = 1,
    priority_ = "event"
  )
  app$wait_for_idle()
  app$expect_values(transform = fix_reactable_key)
})

test_that("{shinytest2} recording: test-download", {
  app <- start_kali_app("abfrage2")
  withr::defer(app$stop())

  app$click("ActionButtonId")
  app$wait_for_idle()
  app$set_inputs(`input_module-select_year` = "2022")
  app$set_inputs(`input_module-select_liste` = "SP – Sozialdemokratische Partei")
  app$set_inputs(`input_module-wahlstatus_radio_button` = "gewählt")

  app$expect_download("download_1-csv_download")
  app$expect_values(transform = fix_reactable_key)


})
