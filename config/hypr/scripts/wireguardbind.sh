#!/bin/bash

# Define the WireGuard interfaces you want to toggle
VPN_INTERFACE_1="wg0"
VPN_INTERFACE_2="wg1"

# Function to check if an interface is up
is_interface_up() {
    wg show | grep -q "interface: $1"
}

# Check the status of each interface and toggle accordingly
if is_interface_up "$VPN_INTERFACE_1"; then
    sudo wg-quick down "$VPN_INTERFACE_1"
    sudo wg-quick up "$VPN_INTERFACE_2"
    notify-send "WireGuard" "Switched to Oslo"
elif is_interface_up "$VPN_INTERFACE_2"; then
    sudo wg-quick down "$VPN_INTERFACE_2"
    sudo wg-quick up "$VPN_INTERFACE_1"
    notify-send "WireGuard" "Switched to Seattle"
else
    # If neither is up, start the first one
    sudo wg-quick up "$VPN_INTERFACE_1"
    notify-send "WireGuard" "Connected to Seattle"
fi
