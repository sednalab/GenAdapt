#This script uses and extends existing third-party material obtained from 
#https://figshare.com/s/b4f6b58da221341989dc
DIR="~/PATH"
LOG="LOG"

# IOC Video
bash -i -l -c 'sshpass -p password \
ssh -oStrictHostKeyChecking=no genadapt@10.0.0.1 \
"cd '$DIR' && \
D-ITG-2.8.1-r1023/bin/ITGRecv -l '$LOG'_video" &'

# IOC Audio
bash -i -l -c 'sshpass -p password \
ssh -oStrictHostKeyChecking=no genadapt@10.0.0.2 \
"cd '$DIR' && \
D-ITG-2.8.1-r1023/bin/ITGRecv -l '$LOG'_audio" &'

# IOC Sensor
bash -i -l -c 'sshpass -p password \
ssh -oStrictHostKeyChecking=no genadapt@10.0.0.4 \
"cd '$DIR' && \
D-ITG-2.8.1-r1023/bin/ITGRecv -l '$LOG'_sensor" &'
