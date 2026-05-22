# terraform-1-practise
Terraform-1-Practise

#When you are not able to push the code to GITHub

Error:
remote: error: File .terraform/providers/.../terraform-provider-aws_v6.45.0_x5.exe is 862.07 MB; this exceeds GitHub's file size limit of 100.00 MB


#This command forcefully removes the folder from Git's current tracking index without deleting the actual files from #your computer.
git rm -r --cached .terraform

#Fix your .gitignore file
.terraform/
*.tfstate
*.tfstate.backup
.terraform.lock.hcl

#Clear the historical commit cache
#Because that 862 MB file is trapped inside your previous local commits, standard commits won't fix it. We need to #reset your local commit index back to match your remote repository, clean it, and make a fresh commit.


# 1. Reset your staging index back to the last successful save point
git reset --soft origin/main

# 2. Re-add everything (this time it will respect the updated .gitignore rules!)
git add .

# 3. Commit the clean code files
git commit -m "chore: add production terraform blueprints and gitignore fixes"

# Push to GITHub
git push origin main
