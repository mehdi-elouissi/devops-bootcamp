# Foundations
Here I am working on Linux commands and getting deep in them.

My choice was to start with the book of **The Linux Command Line, 7th Internet Edition**
and then I started playing **OverTheWire** levels, I am stopping at level 20 for now so I can move to different aspects and touch more commands along the learning path.

## Linux commands that I found helpful in the first 20 bandit level are:
```
- **find** and its argument and learned how to find by user,by group, by owner, by size, setui programs, modified date, hiding errors.
- **cat, file, strings, head, wc, reset** this commands are for reading and inspecting files
- **grep** to search for files and its arguments like ignoring cases, line numbers and so on.
- **> & | , sort, uniq ** for pipes and redirection and comparing, for redirecting outputs from a to inputs in b, throwing away errors or hiding them.
- **base64, tr, gunzip, gzip, tar** compression,decompression, encoding, decoding.
- **chmod, chown, id, ls -l** dealing with permissions, changing ownership, giving or deleting permissions, getting to know the octal concept.
- **nc, openssl, nmap, ss** Networking and ports, testing raw connections, TLS connections, testing open ports, and ports listening on the machine.

and **SSH** commands of course.

```


## System Report bash script
In DevOps, monitoring is important, so I started the journey with a bash script that execute some linux commands

You will find the script under the name ``sysreport.sh`

to use the script simple do: **./sysreport.sh**
the script accept a threshold as an argument and it's default is 80%

Some usage examples:
./sysreport.sh; echo "exit code: $?" => This will give you exit code of 0 if everything is okay.
You can change threshold like this: ./sysreport.sh 60 ; here the script will compare to a 60% of threshold and gives you warnings if the disk usage for example attended the 60%.


Example of output:
```
System report for lab, 2026-12-22 12:18
Disk threshold: 80%

=== UPTIME ===
The machine's uptime is: up 16 hours, 11 minutes

=== CPU ===
Number of cores: 2
Load average (1, 5, 15 min): 0.10 0.10 0.04

=== MEMORY ===
Total memory: 3.8Gi, usage: 13%
Available memory: 3.3Gi, used memory: 511Mi

=== DISK ===
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        19G  2.6G   16G  14% /
Disk usage of /: 14%

=== TOP 5 PROCESSES BY CPU ===
    PID USER     COMMAND         %CPU %MEM
 167654 ubuntu   sshd-session     0.6  0.1
 175732 root     snapd            0.3  1.6
 175319 ubuntu   bash             0.0  0.1
 175707 root     fwupd            0.0  1.2
    628 root     multipathd       0.0  0.4

=== LISTENING PORTS ===
Netid       State        Recv-Q       Send-Q                    Local Address:Port               Peer Address:Port       
udp         UNCONN       0            0                            127.0.0.54:53                      0.0.0.0:*          
udp         UNCONN       0            0                         127.0.0.53%lo:53                      0.0.0.0:*          
udp         UNCONN       0            0                  192.168.252.3%enp0s1:68                      0.0.0.0:*          
udp         UNCONN       0            0                             127.0.0.1:323                     0.0.0.0:*          
udp         UNCONN       0            0                                 [::1]:323                        [::]:*          
tcp         LISTEN       0            4096                         127.0.0.54:53                      0.0.0.0:*          
tcp         LISTEN       0            4096                      127.0.0.53%lo:53                      0.0.0.0:*          
tcp         LISTEN       0            4096                            0.0.0.0:22                      0.0.0.0:*          
tcp         LISTEN       0            4096                               [::]:22                         [::]:*          

=== RESULT ===
OK: disk usage 14% is below the 80% threshold
```


