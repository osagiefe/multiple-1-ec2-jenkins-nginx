# multiple-ec2-jenkins-nginx
You have been asked to provision ten (10) AWS EC2 instances remote machines with Ubuntu of type t2 micro using any suitable method Now install nginx webserver on half of the remote machines while you are to install Jenkins software on the rest machines using any suitable tools How will you go about this? Please state the workflow.

# Workflow:
- Login to AWS (AWS configure)
- Create an IAM user and grant permission to create an EC2 instance
- Write two shell script (nginx.sh and jenkins.sh) to install respective file at ec2 provision 
- Write a Terraform manifest 
- Deploy Terraform
- Verify server creation in AWS GUI
- Destroy resources

# AWS Resources created
<img width="1865" height="737" alt="Image" src="https://github.com/user-attachments/assets/1a1b2e8d-4f13-47f2-b998-78ff18701767" />

# Images of Jenkins Server
<img width="923" height="742" alt="Image" src="https://github.com/user-attachments/assets/d6a77095-f455-474c-a654-e3e9e40caac7" />

# Image of nginx server
<img width="1864" height="746" alt="Image" src="https://github.com/user-attachments/assets/e78e0c26-d211-4ac2-afa3-c8f546265a66" />

<img width="904" height="414" alt="Image" src="https://github.com/user-attachments/assets/16957873-0454-4391-9dd8-adb7de657125" />
