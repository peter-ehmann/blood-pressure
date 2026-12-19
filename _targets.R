# Created by use_targets().
# Follow the comments below to fill in this target script.
# Then follow the manual to check and run the pipeline:
#   https://books.ropensci.org/targets/walkthrough.html#inspect-the-pipeline

# Load packages required to define the pipeline
library(quarto)
library(qs2)
library(targets)
library(tarchetypes)

# Set target options
tar_option_set(format = "qs")

# source helper functions in R/
tar_source()

# Replace the target list below with your own:
list(
  tar_target(
    name = dataset_,
    command = "data/BP_raw_data.csv",
    format = "file"
  ),
  tar_target(
    name = show_dataset_,
    command = show_dataset(dataset_)
  )
)