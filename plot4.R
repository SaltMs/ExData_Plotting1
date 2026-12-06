data_file <- "household_power_consumption.txt"

if (!file.exists(data_file)) {
  data_url <- "https://archive.ics.uci.edu/static/public/235/individual%2Bhousehold%2Belectric%2Bpower%2Bconsumption.zip"
  zip_file <- tempfile(fileext = ".zip")
  download.file(data_url, zip_file, mode = "wb")
  data_file <- unzip(zip_file, files = data_file, exdir = tempdir())
}

power <- read.csv(data_file, sep = ";", na.strings = c("?", ""))
power <- subset(power, Date %in% c("1/2/2007", "2/2/2007"))

datetime <- as.POSIXct(paste(power$Date, power$Time),
                       format = "%d/%m/%Y %H:%M:%S", tz = "UTC")
days <- as.POSIXct(c("2007-02-01", "2007-02-02", "2007-02-03"), tz = "UTC")
day_labels <- c("Thu", "Fri", "Sat")

png("plot4.png", width = 480, height = 480, bg = "white")
par(mfrow = c(2, 2))

plot(datetime, power$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power", xaxt = "n")
axis(1, at = days, labels = day_labels)
plot(datetime, power$Voltage, type = "l",
     xlab = "datetime", ylab = "Voltage", xaxt = "n")
axis(1, at = days, labels = day_labels)

plot(datetime, power$Sub_metering_1, type = "l", xlab = "",
     ylab = "Energy sub metering", xaxt = "n")
axis(1, at = days, labels = day_labels)
lines(datetime, power$Sub_metering_2, col = "red")
lines(datetime, power$Sub_metering_3, col = "blue")
legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"), lty = 1, bty = "n")

plot(datetime, power$Global_reactive_power, type = "l",
     xlab = "datetime", ylab = "Global_reactive_power", xaxt = "n")
axis(1, at = days, labels = day_labels)
dev.off()
