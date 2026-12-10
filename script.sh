#!/bin/bash

LOG1=log-vanilla.txt
LOG2=log-modprobed.txt
while ! /usr/bin/systemd-analyze >/dev/null 2>&1; do
	sleep 1
done 
if [ $(uname -r) ==  '6.12.111-vanila' ]; then
	sleep 1	
	/usr/bin/systemd-analyze >> $LOG1 2>&1
	echo "__________" >> $LOG1
       	systemd-analyze blame >> $LOG1
	echo "__________" >> $LOG1
	slabtop -o | head -n 20 >> $LOG1
	echo "__________" >> $LOG1
	free >> $LOG1
	echo "__________" >> $LOG1
	journalctl -b -p 3 >> $LOG1
else 
	sleep 1
	/usr/bin/systemd-analyze >> $LOG2 2>&1
	echo "__________" >> $LOG2
	systemd-analyze blame >> $LOG2
	echo "__________" >> $LOG2 
	slabtop -o | head -n 20 >> $LOG2
	echo "__________" >> $LOG2
	free >> $LOG2
	echo "__________" >> $LOG2
	journalctl -b -p 3 >> $LOG2
fi
read -r num < num.txt
if [ $num -le 10 ]; then
	((num++))
	echo $num > num.txt
	/usr/sbin/reboot
fi

