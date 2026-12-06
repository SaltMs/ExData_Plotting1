data_file <- "household_power_consumption.txt"

if (!file.exists(data_file)) {
  data_url <- "https://archive.ics.uci.edu/static/public/235/individual%2Bhousehold%2Belectric%2Bpower%2Bconsumption.zip"
  zip_file <- tempfile(fileext = ".zip")
  download.file(data_url, zip_file, mode = "wb")
  data_file <- unzip(zip_file, files = data_file, exdir = tempdir())
}

power <- read.csv(data_file, sep = ";", na.strings = c("?", ""))
power <- subset(power, Date %in% c("1/2/2007", "2/2/2007"))

png("plot1.png", width = 480, height = 480, bg = "white")
hist(power$Global_active_power, col = "red", main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()
