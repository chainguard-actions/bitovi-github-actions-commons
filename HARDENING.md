<!-- markdownlint-disable -->

# Hardening Report: bitovi--github-actions-commons/v2.0.8

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **bitovi--github-actions-commons/v2.0.8** was hardened automatically. 6 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

action.yaml composite steps use mutable tag refs instead of full 40-char commit SHAs: 'uses: actions/checkout@v4' (Checkout if required step) and 'uses: actions/upload-artifact@v4' (Archive production artifacts step).

Locations:

- `action.yaml:1405`
- `action.yaml:1872`

### script-injection (severity: high)

Rule (b): in the 'Deploy with BitOps' step, the env var GITHUB_ACTION_PATH (set from ${{ github.action_path }} in the step's env block) is expanded without quotes: '$GITHUB_ACTION_PATH/operations/_scripts/deploy/deploy.sh' and '$GITHUB_ACTION_PATH/operations/_scripts/deploy/export_vars.sh'. It should be written as "$GITHUB_ACTION_PATH"/operations/....

Locations:

- `action.yaml:1810`

### script-injection (severity: high)

Rule (b): in the 'Generate Summary Output' step, 'run: $GITHUB_ACTION_PATH/operations/_scripts/deploy/summary.sh' expands the workflow-supplied GITHUB_ACTION_PATH env var without quotes. It should be "$GITHUB_ACTION_PATH/operations/_scripts/deploy/summary.sh".

Locations:

- `action.yaml:1866`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed action.yaml without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/action.yaml b/action.yaml
index 2ee4856..10f85dd 100644
--- a/action.yaml
+++ b/action.yaml
@@ -40,7 +40,7 @@ inputs:
   tf_state_bucket_destroy:
     description: 'Force purge and deletion of S3 bucket defined. Any file contained there will be destroyed. `tf_stack_destroy` must also be `true`'
     required: false
-  tf_state_bucket_provider: 
+  tf_state_bucket_provider:
     description: 'Bucket provider for tfstate storage.'
     required: false
     default: 'aws'
@@ -56,7 +56,6 @@ inputs:
   ansible_start_docker_timeout:
     description: 'Ammount of time in seconds it takes Ansible to mark as failed the startup of docker. Defaults to `300`'
     required: false
-
   # GitHub Deployment repo inputs
   gh_deployment_input_terraform:
     description: 'Folder to store Terraform files to be included during Terraform execution.'
@@ -74,10 +73,9 @@ inputs:
   gh_deployment_action_input_ansible_extra_vars_file:
     description: 'Relative path to file from project root to Ansible vars file to be applied into the Action Ansible execution. '
     required: false
-  gh_deployment_input_helm_charts: 
+  gh_deployment_input_helm_charts:
     description: 'Relative path to the folder from project containing Helm charts to be installed. Could be uncompressed or compressed (.tgz) files.'
     required: false
-
   # GitHub Action repo inputs
   gh_action_repo:
     description: 'URL of calling repo'
@@ -95,7 +93,6 @@ inputs:
   gh_action_input_helm_charts:
     description: 'Relative path to the folder from action containing Helm charts to be installed. Could be uncompressed or compressed (.tgz) files.'
     required: false
-
   # AWS Specific
   aws_access_key_id:
     description: 'AWS access key ID'
@@ -116,7 +113,6 @@ inputs:
   aws_additional_tags:
     description: 'A JSON object of additional tags that will be included on created resources. Example: `{"key1": "value1", "key2": "value2"}`'
     required: false
-
   # ENV files
   env_aws_secret:
     description: 'Secret name to pull env variables from AWS Secret Manager, could be a comma separated list, read in order. Expected JSON content.'
@@ -130,7 +126,6 @@ inputs:
   env_ghv:
     description: '`.env` file to be used with the app from Github variables'
     required: false
-
   # EC2 Instance
   aws_ec2_instance_create:
     description: 'Define if an EC2 instance should be created'
@@ -150,7 +145,7 @@ inputs:
   aws_ec2_iam_instance_profile:
     description: 'The AWS IAM instance profile to use for the EC2 instance'
     required: false
-  aws_ec2_instance_type: 
+  aws_ec2_instance_type:
     description: 'The AWS Instance type'
     required: false
   aws_ec2_instance_root_vol_size:
@@ -180,7 +175,6 @@ inputs:
   aws_ec2_additional_tags:
     description: 'A JSON object of additional tags that will be included on created resources. Example: `{"key1": "value1", "key2": "value2"}`'
     required: false
-
   # AWS VPC Inputs
   aws_vpc_create:
     description: 'Define if a VPC should be created'
@@ -218,7 +212,6 @@ inputs:
   aws_vpc_additional_tags:
     description: 'A JSON object of additional tags that will be included on created resources. Example: `{"key1": "value1", "key2": "value2"}`'
     required: false
-
   # AWS Route53 Domains abd Certificates
   aws_r53_enable:
     description: 'Enables the usage of Route53 to manage DNS records.'
@@ -241,19 +234,18 @@ inputs:
   aws_r53_create_root_cert:
     description: 'Generates and manage the root cert for the application'
     required: false
-  aws_r53_create_sub_cert: 
+  aws_r53_create_sub_cert:
     description: 'Generates and manage the sub-domain certificate for the application'
     required: false
   aws_r53_additional_tags:
     description: 'A JSON object of additional tags that will be included on created resources. Example: `{"key1": "value1", "key2": "value2"}`'
     required: false
-
   # AWS ELB
   aws_elb_create:
     description: 'Create a load balancer and map ports to the EC2 instance.'
     required: false
   aws_elb_security_group_name:
-    description:  'The name of the ELB s
... (truncated)
```

Locations:

- `action.yaml`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed operations/_scripts/deploy/deploy.sh without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/operations/_scripts/deploy/deploy.sh b/operations/_scripts/deploy/deploy.sh
index 651dfe1..f9edc09 100755
--- a/operations/_scripts/deploy/deploy.sh
+++ b/operations/_scripts/deploy/deploy.sh
@@ -8,16 +8,16 @@ function alpha_only() {
 }
 
 echo "::group::In Deploy"
-GITHUB_REPO_NAME=$(echo $GITHUB_REPOSITORY | sed 's/^.*\///')
+GITHUB_REPO_NAME=$(echo "$GITHUB_REPOSITORY" | sed 's/^.*\///')
 
 # Ensuring variable is set to true
-if [ "$(alpha_only $ANSIBLE_SKIP)" == "true" ]; then
+if [ "$(alpha_only "$ANSIBLE_SKIP")" == "true" ]; then
   ANSIBLE_SKIP="true"
 fi
 
 # Validating if Terraform is set to destroy, and avoid Ansible
 TERRAFORM_COMMAND=""
-if [ "$(alpha_only $TF_STACK_DESTROY)" == "true" ]; then
+if [ "$(alpha_only "$TF_STACK_DESTROY")" == "true" ]; then
   TERRAFORM_COMMAND="destroy"
   ANSIBLE_SKIP="true"
 fi
@@ -30,26 +30,26 @@ else
 fi
 
 # Generate Github identifiers vars
-export GITHUB_IDENTIFIER="$($GITHUB_ACTION_PATH/operations/_scripts/generate/generate_identifier.sh)"
-export GITHUB_IDENTIFIER_SS="$($GITHUB_ACTION_PATH/operations/_scripts/generate/generate_identifier.sh 30)"
+export GITHUB_IDENTIFIER="$("$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_identifier.sh")"
+export GITHUB_IDENTIFIER_SS="$("$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_identifier.sh" 30)"
 
 # Generate buckets identifiers and check them agains AWS Rules 
-export TF_STATE_BUCKET="$(/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_buckets_identifiers.sh tf | xargs)"
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/deploy/check_bucket_name.sh $TF_STATE_BUCKET
+export TF_STATE_BUCKET="$(/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_buckets_identifiers.sh" tf | xargs)"
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/deploy/check_bucket_name.sh" "$TF_STATE_BUCKET"
 #export AWS_ELB_ACCESS_LOG_BUCKET_NAME="$(/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_buckets_identifiers.sh lb | xargs)"
 #/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/deploy/check_bucket_name.sh $AWS_ELB_ACCESS_LOG_BUCKET_NAME
 
 # Generate the provider.tf file
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_provider.sh
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_provider.sh"
 
 # Generate terraform variables
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_vars_terraform.sh
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_vars_terraform.sh"
 
 # Generate app repo
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_app_repo.sh ansible/clone_repo
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_app_repo.sh" ansible/clone_repo
 
 # Generate bitops config
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_bitops_config.sh
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_bitops_config.sh"
 # If nothing was generated, then we don't have an instance or cluster to connect. Exit.
 if [ ! -s "$GITHUB_ACTION_PATH/operations/deployment/bitops.config.yaml" ]; then
   echo "There is nothing to be created or destroyed. Exiting."
@@ -57,20 +57,21 @@ if [ ! -s "$GITHUB_ACTION_PATH/operations/deployment/bitops.config.yaml" ]; then
 fi
 
 # Generate bitops incoming repos config if any
-/bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_bitops_incoming.sh
+/bin/bash "$GITHUB_ACTION_PATH/operations/_scripts/generate/generate_bitops_incoming.sh"
 
 # Generate bitops incoming repos config
+BITOPS_EXTRA_ENV_VARS_FILE_ARGS=()
 if [ -n "$GH_ACTION_REPO" ] && [ -n "$BITOPS_EXTRA_ENV_VARS_FILE" ]; then
-  if [ -s $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE ]; then
-    cat $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE
-    BITOPS_EXTRA_ENV_VARS_FILE="--env-file $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE"
+  if [ -s "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE" ]; then
+    cat "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE"
+    BITOPS_EXTRA_ENV_VARS_FILE_ARGS=(--env-file "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VA
... (truncated)
```

Locations:

- `operations/_scripts/deploy/deploy.sh`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed operations/_scripts/deploy/export_vars.sh without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/operations/_scripts/deploy/export_vars.sh b/operations/_scripts/deploy/export_vars.sh
index d867476..210b99e 100755
--- a/operations/_scripts/deploy/export_vars.sh
+++ b/operations/_scripts/deploy/export_vars.sh
@@ -5,9 +5,12 @@ echo "::group::Passing vars to GH"
 if [[ "$TF_STACK_DESTROY" != "true" ]]; then
   BO_OUT="$GITHUB_ACTION_PATH/operations/bo-out.env"
   echo "Check for $BO_OUT"
-  if [ -s $BO_OUT ]; then
+  if [ -s "$BO_OUT" ]; then
     echo "Outputting bo-out.env to GITHUB_OUTPUT"
-    cat $BO_OUT >> $GITHUB_OUTPUT
+    while IFS= read -r line || [ -n "$line" ]; do
+      safe=$(printf '%s' "$line" | tr -d '\n\r')
+      printf '%s\n' "$safe" >> "$GITHUB_OUTPUT"
+    done < "$BO_OUT"
   else
     echo "BO_OUT is not a file or it's empty"
   fi

```

Locations:

- `operations/_scripts/deploy/export_vars.sh`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses, script-injection, prior-fix

**Notes:**

Pinned actions/checkout and actions/upload-artifact to commit SHAs (# v4). In action.yaml, quoted the $GITHUB_ACTION_PATH script paths in the 'Deploy with BitOps' and 'Generate Summary Output' steps. Redid the earlier fixes: in deploy.sh I quoted the path and variable expansions, moved the optional --env-file flag into a bash array so the flag and its path stay separate arguments, and pinned the bitovi/bitops:2.6.0 image by digest. BITOPS_EXTRA_ENV_VARS is still unquoted on purpose, as upstream had it: it is a list of docker arguments that needs splitting into separate words. In export_vars.sh I quoted BO_OUT and now copy bo-out.env into GITHUB_OUTPUT line by line, stripping CR/LF from each line, instead of a bare cat. I couldn't see the whole earlier action.yaml patch because it was cut off. The visible part is mostly whitespace, and I re-applied every security change I could identify. No tests were run.

