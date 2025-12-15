#!/bin/bash

echo "Creating CPU load for 30 seconds..."

for i in {1..4}; do
  yes > /dev/null &
done

sleep 30

killall yes

echo "CPU load finished. Check Netdata dashboard."
