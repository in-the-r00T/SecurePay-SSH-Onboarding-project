# SecurePay-SSH-Onboarding-project

**This is an individual project administered by Reduzer School to gauge the grasp of the following concepts:**
1. SSH(Secure Shell) for remote acess management
2. Bash scripting for automating tasks
3. File permisions to ensure the student secures their work environment
4. Git and Github to ensure the student understands version control
5. Documentation using coomit messages, in-file comments and README.md markdown file to explain what the student is doing in the project for future reference.

## Task 0:  Generate Your Credentials (Create an SSH Key Pair)
- **File:** 0-create_ssh_key_pair
    - In this task, I created a shell script that generates a 4096-bit rsa key pair named school & school.pub secured with a password.
    - I verified they key pair existed using the commands ls -l school school.pub
    - I also verified the public key to be shared to the admin met the requirements by running command ssh-keygen -l -f school.pub

## Task 1: Submit Your Public Key for Registration
- **File:** 1-submit_public_key.sh
    - In this task, I created a shell script that checks if the public key school.pub exists; if true it displays its contents and a custom reminder to user to ONLY SUBMIT PUBLIC KEYS. If the public key does not exist the script returns 1 and prints a custom error telling the user the key was not found.
    - While creating this script, the reminder to only submit public keys got me thinking how to not upload my private key to my git repositoy.
    - I created a subfolder and moved the ekys there. I also updated the .gitignore file telling git to ignore uploading any keys not ending with ".pub" .
    - I ran the script and it worked perfectly. My private key was not tracked by git.
    - Next step is to submit the key to admin by sharing this github repository.

## Task 2; Connect Using Your Private Key
- **File:** 2-use_a_private_key.sh


