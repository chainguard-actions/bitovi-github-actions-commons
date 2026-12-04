<!-- markdownlint-disable -->

# Hardening Report: bitovi--github-actions-commons/v2.0.9

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **bitovi--github-actions-commons/v2.0.9** was hardened automatically. 7 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

Two composite action steps in action.yaml use a version tag instead of a full 40-character commit SHA: 'uses: actions/checkout@v4' (step 'Checkout if required') and 'uses: actions/upload-artifact@v4' (step 'Archive production artifacts'). Pin both to commit SHAs. Line numbers are approximate.

Locations:

- `action.yaml:1040`
- `action.yaml:1640`

### script-injection (severity: high)

Rule (b): the 'Deploy with BitOps' step sets GITHUB_ACTION_PATH from ${{ github.action_path }} in env, then expands it unquoted in its run: block: '$GITHUB_ACTION_PATH/operations/_scripts/deploy/deploy.sh' and '$GITHUB_ACTION_PATH/operations/_scripts/deploy/export_vars.sh'. Double-quote both: "$GITHUB_ACTION_PATH/operations/...". Line number is approximate.

Locations:

- `action.yaml:1595`

### script-injection (severity: high)

Rule (b): the 'Generate Summary Output' step runs 'run: $GITHUB_ACTION_PATH/operations/_scripts/deploy/summary.sh'. GITHUB_ACTION_PATH comes from github.action_path and is expanded without quotes. Quote it: "$GITHUB_ACTION_PATH/operations/_scripts/deploy/summary.sh". Line number is approximate.

Locations:

- `action.yaml:1635`

### github-env-injection (severity: high)

The deploy step runs operations/_scripts/deploy/export_vars.sh, which appends the whole bo-out.env file to $GITHUB_OUTPUT with no newline sanitization and no random delimiter: 'cat $BO_OUT >> $GITHUB_OUTPUT'. bo-out.env is built from 'terraform output' (generate-outputs.sh), and those values come from workflow-controlled action inputs such as resource identifiers, domains and tags. A value containing a newline could add extra outputs or overwrite existing ones. Each value should go through printf '%s' ... | tr -d '\n\r' before it is written, or be written between random heredoc delimiters. The unquoted $BO_OUT and $GITHUB_OUTPUT should also be quoted.

Locations:

- `operations/_scripts/deploy/export_vars.sh:10`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed action.yaml without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/action.yaml b/action.yaml
index 926b2be..950e0da 100644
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
index 651dfe1..0a0b8ca 100755
--- a/operations/_scripts/deploy/deploy.sh
+++ b/operations/_scripts/deploy/deploy.sh
@@ -60,10 +60,11 @@ fi
 /bin/bash $GITHUB_ACTION_PATH/operations/_scripts/generate/generate_bitops_incoming.sh
 
 # Generate bitops incoming repos config
+BITOPS_EXTRA_ENV_VARS_FILE_ARGS=()
 if [ -n "$GH_ACTION_REPO" ] && [ -n "$BITOPS_EXTRA_ENV_VARS_FILE" ]; then
-  if [ -s $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE ]; then
-    cat $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE
-    BITOPS_EXTRA_ENV_VARS_FILE="--env-file $GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE"
+  if [ -s "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE" ]; then
+    cat "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE"
+    BITOPS_EXTRA_ENV_VARS_FILE_ARGS=(--env-file "$GH_ACTION_REPO/$BITOPS_EXTRA_ENV_VARS_FILE")
   else
     echo "File $BITOPS_EXTRA_ENV_VARS_FILE missing or empty"
   fi
@@ -96,9 +97,10 @@ if [ -s "$GITHUB_WORKSPACE/$ENV_REPO" ] && [ -n "$ENV_REPO" ]; then
 fi
 
 # Bypass all the 'BITOPS_' ENV vars to docker
-for i in $(env | grep BITOPS_); do
-  BITOPS_EXTRA_ENV_VARS="${BITOPS_EXTRA_ENV_VARS} -e ${i}"
-done
+BITOPS_EXTRA_ENV_VARS_ARGS=()
+while IFS= read -r i; do
+  BITOPS_EXTRA_ENV_VARS_ARGS+=(-e "$i")
+done < <(env | grep BITOPS_)
 
 if [[ $(alpha_only "$BITOPS_CODE_ONLY") == "true" ]]; then
    exit 0
@@ -121,9 +123,9 @@ docker run --rm --name bitops \
 -e TF_STATE_BUCKET="${TF_STATE_BUCKET}" \
 -e TF_STATE_BUCKET_DESTROY="${TF_STATE_BUCKET_DESTROY}" \
 -e DEFAULT_FOLDER_NAME="_default" \
-${BITOPS_EXTRA_ENV_VARS_FILE} \
-${BITOPS_EXTRA_ENV_VARS} \
--v $(echo $GITHUB_ACTION_PATH)/operations:/opt/bitops_deployment \
+"${BITOPS_EXTRA_ENV_VARS_FILE_ARGS[@]}" \
+"${BITOPS_EXTRA_ENV_VARS_ARGS[@]}" \
+-v "${GITHUB_ACTION_PATH}/operations:/opt/bitops_deployment" \
 bitovi/bitops:2.6.0
 BITOPS_RESULT=$?
 echo "::endgroup::"

```

Locations:

- `operations/_scripts/deploy/deploy.sh`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed operations/_scripts/deploy/export_vars.sh without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/operations/_scripts/deploy/export_vars.sh b/operations/_scripts/deploy/export_vars.sh
index d867476..a39a0df 100755
--- a/operations/_scripts/deploy/export_vars.sh
+++ b/operations/_scripts/deploy/export_vars.sh
@@ -7,7 +7,10 @@ if [[ "$TF_STACK_DESTROY" != "true" ]]; then
   echo "Check for $BO_OUT"
   if [ -s $BO_OUT ]; then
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

**Fixes applied:** unpinned-uses, script-injection, github-env-injection, prior-fix

**Notes:**

Pinned actions/checkout@v4 to 11d5960a326750d5838078e36cf38b85af677262 and actions/upload-artifact@v4 to ea165f8d65b6e75b540449e92b4886f43607fa02, with the tag kept as a comment. Added double quotes around the $GITHUB_ACTION_PATH script calls in the 'Deploy with BitOps' and 'Generate Summary Output' steps. The summary step's run: value is now a single-quoted YAML string so the shell receives the quoted path. export_vars.sh now quotes $BO_OUT and $GITHUB_OUTPUT. It reads bo-out.env one line at a time, strips CR/LF, skips empty lines and writes only plain key=value lines, so 'name<<DELIM' heredoc injection can't get through. Re-applied the earlier deploy.sh fix: the --env-file option and the BITOPS_* variables passed to docker are now built as bash arrays from quoted values, and the -v volume path is quoted. The earlier action.yaml patch was mostly whitespace cleanup; its security changes were the SHA pinning and quoting, which are now in place again. I didn't run anything to test these changes.

