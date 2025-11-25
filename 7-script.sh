#!/bin/bash
#
#####
#name:Hadeed
#Date:11/22/2025
#to print number of S  in mississipi

x=mississipi
grep -o s <<< $x | wc -l
