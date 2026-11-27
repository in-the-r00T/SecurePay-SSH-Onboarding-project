# SecurePay-SSH-Onboarding-project

**This is an individual project administered by Reduzer School to gauge the grasp of the following concepts:**
1. SSH(Secure Shell) for remote acess management
2. Bash scripting for automating tasks
3. File permisions to ensure the student secures their work environment
4. Git and Github to ensure the student understands version control
5. Documentation using coomit messages, in-file comments and README.md markdown file to explain what the student is doing in the project for future reference.
6. Bonus on SSH automation using Puppet manifests

## Task 0:  Generate Your Credentials (Create an SSH Key Pair)
- **File:** 0-create_ssh_key_pair
    - In this task, I created a shell script that generates a 4096-bit rsa key pair named school & school.pub secured with a password.
    - I verified they key pair existed using the commands ls -l school school.pub
    - I also verified the public key to be shared to the admin met the requirements by running command ssh-keygen -l -f school.pub

**Usage:**
```
Running ls -l ~/.ssh/school ~/.ssh/school.pub should show both files, and ssh-keygen -l -f ~/.ssh/school.pub should report a 4096-bit RSA key.
```

## Task 1: Submit Your Public Key for Registration
- **File:** 1-submit_public_key.sh
    - In this task, I created a shell script that checks if the public key school.pub exists; if true it displays its contents and a custom reminder to user to ONLY SUBMIT PUBLIC KEYS. If the public key does not exist the script returns 1 and prints a custom error telling the user the key was not found.
    - While creating this script, the reminder to only submit public keys got me thinking how to not upload my private key to my git repositoy.
    - I created a subfolder and moved the ekys there. I also updated the .gitignore file telling git to ignore uploading any keys not ending with ".pub" .
    - I ran the script and it worked perfectly. My private key was not tracked by git.
    - Next step is to submit the key to admin by sharing this github repository.
    - The key was approved and I was able to login to the remote machine.

**Usage:**
- Running ./1-submit_public_key.sh prints the public key followed by a security reminder such as:
```
ssh-rsa AAAAB3Nza... user@host
REMINDER: Send ONLY this public key. Never share your private key.
```

## Task 2: Connect Using Your Private Key
- **File:** 2-use_a_private_key.sh
    - In this task, I create a bash script that uses SSH to connect to my given server.
    - The connect uses my private key located at ~/.ssh/school .
    - The script should land me directly into the remote server without asking for a password. To do that, I added **PasswordAuthentication no** to ~/.ssh/config
    - I also used **ssh-add ~/.ssh/school** to store the passphrase to my private key so that I don't get a prompt on every connection when I'm using my account.

**Usage:**
- Running ./2-use_a_private_key.sh drops you into a shell prompt on the remote server without asking for a password.


## Task 3: Streamlining the Workflow (Client Configuration File)
- **File:** 3-ssh_config.sh
    - This script automates the process of connecting to the remote server. Instead of typing out *ssh -i ~/.ssh/school <your-username>@<IP>* I just type ssh school.
    - The automation is achieved by configuring ~/.ssh/config to use the path for the private key ~/.ssh/school. Password authentication is also explicitly disabled by setting it to *no* .

**Usage:**
- Run *ssh -v <your-username>@<server-ip>* . You should see the client attempting to use the school identity file and explicitly disabling password authentication.


## Task 4: Grant Access to the Deployment System
- **Directory:** 0x0B-ssh (Project Submission)
    - This is a directory containing the following files:
        - 0-create_ssh_key_pair.sh
        - 1-submit_public_key.sh
        - 2-use_a_private_key.sh
        - 3-ssh_config.sh
        - 100-puppet_ssh_config.pp
        - README.md explaining how to use the scripts
    - The folder will be uploaded to a public repository on github and the link submitted in submission of the project.

- **Usage:** 
1. Create the folder 0x0B-ssh under parent folder *securepay-ssh* . 
2. Copy all files to this directory.
3. Initialize a git repository.
4. Create an empty repository on GitHub.com called securepay-ssh
5. Synchronize the local git repo with the remote and push the folder to GitHub. **REMINDER: Don't push your private key to GitHub!**


## Automation with Puppet
- **File:** 100-puppet_ssh_config.pp
    - This is a puppet manifest file to automate the security of SSH operations. It ensures the SSH config file (from Task 3) is enforced via configuration management, so that if a developer manually changes their SSH config, Puppet reverts it to the set compliant state.
    - The manifest file hereinabove ensures that the SSH clietn configuration is set to : 
1. Use the private key ~/.ssh/school .
2. Refuse password authentication.
    - **Verification:** Running puppet apply 100-puppet_ssh_config.pp should report a successful catalog application, and ~/.ssh/config should contain the enforced settings.


