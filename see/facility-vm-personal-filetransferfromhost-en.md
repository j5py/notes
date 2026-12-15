




# File Transfer from a Windows Host to a Linux Virtual Machine



Since copy/paste functionality between the host machine and VMs doesn't always work and creating a shared folder isn't always desirable, here's a quick way to resolve transfers between OSs.




## Creating a Python Server from the Windows Host



### Open the Command Prompt Terminal
> **Command Prompt**: from `Windows + R` enter `cmd` (then `Enter`, or `Ctrl + Shift` and `Enter` to be **Administrator**)



### Check the Windows Host Machine IP for Later


```
ipconfig
```
> IPv4 address of the Wi-Fi network



### Prepare a Specific Directory to Serve Files with Python


```
mkdir <directoryName>
cd <directoryName>
```
> From the directory, use `dir` to list the files and `del <fileName>` to delete one

> **Warning**: the server exposes the whole directory to every device on the same network. In a classroom sharing one Wi-Fi, anyone could browse its content, so create a new directory and place only the file to transfer in it


```
notepad <fileName>
```
> Edit and save the file, and go back in Command Prompt


### Start a Python Server with a Single Command


```
python -m http.server 8000
```
> Interrupt it with `Ctrl + C` as soon as the transfer is done



## Accessing the File from the Linux Virtual Machine
> Works with a Bridge network, and usually with NAT as well


```
wget http://<hostMachineIP>:8000/<fileName>
```