FROM gcc:latest
COPY . .
RUN make
CMD ["./isOddApp"]
