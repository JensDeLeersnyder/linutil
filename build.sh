#!/bin/bash
sudo rm -rf target
cargo build --workspace
./target/debug/linutil