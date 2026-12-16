# Download NHANES 2017-2018 data
# Source: CDC National Center for Health Statistics

dir.create("data-raw/nhanes",
  recursive = TRUE,
  showWarnings = FALSE
)

base_url <- "https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/"

files <- c(
  "DEMO_J.xpt",
  "SLQ_J.xpt",
  "DPQ_J.xpt"
)

for (f in files) {
  download.file(
    url = paste0(base_url, f),
    destfile = file.path("data-raw/nhanes", f),
    mode = "wb"
  )
}

# Check downloaded files
list.files("data-raw/nhanes")
