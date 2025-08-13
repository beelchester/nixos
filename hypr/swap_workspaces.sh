#!/usr/bin/env bash

EXTERNAL="HDMI-A-1"
INTERNAL="eDP-1"

# Check if external monitor is connected
if hyprctl monitors | grep -q "$EXTERNAL"; then
  # External monitor is connected — move workspaces 1–7 there
  for i in {1..7}; do
    hyprctl dispatch moveworkspacetomonitor $i $EXTERNAL
  done
else
  # External monitor is disconnected — move workspaces 1–7 to internal
  for i in {1..7}; do
    hyprctl dispatch moveworkspacetomonitor $i $INTERNAL
  done
fi

