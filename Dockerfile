# Start from the official Go image
FROM golang:1.25.0

# Set working directory inside container
WORKDIR /app

# Copy go.mod and go.sum files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy the rest of the application code
COPY . .

# Build the Go app
RUN go build -o main .

# Expose port 8080 to outside world
EXPOSE 8080

# Run the app
CMD ["./main"]