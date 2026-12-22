We installed multipass and ran it with 2 CPUS, 4G Memory and 20 GB disk.
IP address: 192.168.252.3



### Configuration
1. I created a private ssh key with the command ssh-keygen -t rsa
2. I copied the generated public key to our ubuntu server image from multipass and putted it in **~/.ssh/authorized_keys**
3. Just for making my life easy I added in my mac in the **~/.ssh/config** file a shortcut
```
Host lab
   Hostname 192.168.252.3
   User ubuntu
   IdentityFile ~/.ssh/devops_id_rsa
```
So instead of doing each time **ssh ubuntu@192.168.252.3**  we do directly **ssh lab**


