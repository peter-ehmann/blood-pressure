library(dplyr)
library(downloadthis)
library(DT)

show_dataset <- function(dataset) {

  df <- read.csv(dataset)

  button <- df |>
    download_this(
      output_name = "BP_raw_data",
      output_extension = ".csv",
      button_label = " Download CSV",
      button_type = "primary",
      has_icon = TRUE,
      icon = "fa fa-save",
      csv2 = FALSE
    )
  
  preview <- df |>
    datatable(
      filter = "top",
      rownames = FALSE,
      options = list(
        dom = "ltipr",
        pageLength = 25,
        lengthMenu = c(25, 50, 100, 200)
      )
    )
  
  return(
    list(button, preview)
  )

}