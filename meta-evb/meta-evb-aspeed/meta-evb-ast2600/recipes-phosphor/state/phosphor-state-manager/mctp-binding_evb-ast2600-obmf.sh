#!/bin/sh

# Remove existing endpoint
busctl call au.com.codeconstruct.MCTP1 /au/com/codeconstruct/mctp1/networks/1/endpoints/9 au.com.codeconstruct.MCTP.Endpoint1 Remove
busctl call au.com.codeconstruct.MCTP1 /au/com/codeconstruct/mctp1/networks/1/endpoints/10 au.com.codeconstruct.MCTP.Endpoint1 Remove

# Do MCTP discover
systemctl restart mctpd
