# Multi-stage build for Vehicle ECU Simulator

# Stage 1: Build
FROM gcc:13 AS builder

WORKDIR /app

RUN apt-get update && apt-get install -y cmake && rm -rf /var/lib/apt/lists/*

COPY CMakeLists.txt .
COPY src/ src/
COPY include/ include/

RUN mkdir build && cd build && cmake .. && make -j$(nproc)

# Stage 2: Runtime
FROM debian:bookworm-slim

WORKDIR /app

COPY --from=builder /app/build/vehicle_simulator .

CMD ["./vehicle_simulator"]
