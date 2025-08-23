#!/bin/bash
sudo rm -rf target
cargo build --release --workspace
./target/release/linutil