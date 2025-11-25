#!/bin/bash


##########
#Name:Hadeed Ahmed
#Date:11/22/2025
#to print the number divisible by 3 and 5 not 15
#########
#
for i in {1..100};
do
	if ([ `expr $i % 3` == 0 ] || [ `expr $i % 5` == 0 ]) && [ `expr $i % 15` != 0 ]; then
		echo "$i"
	fi
done

