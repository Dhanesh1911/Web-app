# Terraform Notes

## 1. Basic workflow
- terraform init: downloads providers into .terraform/, creates .terraform.lock.hcl
- terraform fmt: fixes indentation and alignment (does not fix wrong values)
- terraform validate: checks syntax (run init first)
- terraform plan: shows what will change, changes nothing
- terraform apply: creates or changes resources, asks for yes
- terraform apply -auto-approve: skips the yes question (single hyphen)
- terraform destroy: deletes everything in the state
- terraform destroy -target=aws_vpc.demo: deletes only that resource

## 2. State commands
- terraform show: shows all resources in the state in readable form
- terraform state list: lists resource addresses in the state
- terraform state show ADDRESS: full details of one resource
- terraform state rm ADDRESS: removes it from state only, AWS resource stays
- terraform state pull: prints the full state JSON
- terraform apply -refresh-only: updates the state from the real AWS (old command: terraform refresh)
- terraform force-unlock LOCK_ID: opens a stuck lock after a crash
- terraform taint ADDRESS: marks resource to be recreated on next apply
- terraform untaint ADDRESS: removes that mark
- terraform import ADDRESS ID: adds an existing AWS resource into the state (main.tf block must already exist)

## 3. Version rules
- required_version: Terraform CLI version, checked at init
- required_providers: provider source and version range
- .terraform.lock.hcl: exact provider version, commit it to Git

## 4. Variable priority (high to low)
1. -var on command line
2. -var-file and *.auto.tfvars
3. terraform.tfvars
4. TF_VAR_name environment variable
5. default in variables.tf
6. Terraform asks you to type it

## 5. Lifecycle and dependencies
- create_before_destroy: create new first, then delete old
- prevent_destroy: blocks destroy inside Terraform
- ignore_changes: ignores manual changes to the listed attributes
- depends_on: forces creation order

## 6. Other concepts
- count: index numbers (count.index)
- for_each: map or set (each.key, each.value)
- locals: fixed values inside code, used as local.name
- data source: reads existing resources, creates nothing
- module: reusable code folder, called with source
- sensitive = true: hides value on screen only, state still has it

## 7. Backend (remote state)
- S3 bucket stores state, key is the path inside the bucket
- DynamoDB table with partition key LockID (String) locks the state
- Newer option: use_lockfile = true, no DynamoDB needed
- If backend settings change: terraform init -migrate-state or -reconfigure

## 8. Git rules
Push: *.tf files, .terraform.lock.hcl, .gitignore
Never push: .terraform/, *.tfstate, *.tfstate.*, *.tfvars with secrets
