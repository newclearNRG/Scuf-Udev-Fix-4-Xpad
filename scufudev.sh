#!/bin/bash
# statement to detect if new_id exists - it gives true if it DOESN'T exist thanks to "!"
# starts xpad if it doesn't
if [ ! -e /sys/bus/usb/drivers/xpad/new_id ]
then
	/sbin/modprobe xpad
fi
#
# check if device is already in new_id file
# adds it to file if it isn't
if ! grep -Fxq "1b1c $1" /sys/bus/usb/drivers/xpad/new_id
then
	/bin/echo "0x1b1c 0x$1" | /bin/tee /sys/bus/usb/drivers/xpad/new_id
fi
