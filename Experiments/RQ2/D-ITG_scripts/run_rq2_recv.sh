#This script uses and extends existing third-party material obtained from 
#https://figshare.com/s/b4f6b58da221341989dc
DIR="~/PATH"
LOG="LOG"

# Internet receiver 1
bash -i -l -c 'sshpass  \
ssh -oStrictHostKeyChecking=no sdn@10.0.0.102 \
"cd '$DIR' && \
D-ITG-2.8.1-r1023/bin/ITGRecv" &'
