# PegPin

PegPin provisions an OCI Always Free web VM in a private subnet, a public flexible load balancer, an Autonomous Transaction Processing database, and an Object Storage bucket. The VM has no public IP; its NAT gateway provides outbound internet access without allowing inbound connections to the VM.

## Local run

Create `infra/terraform.tfvars` with values for the required Terraform variables. Set `admin_cidr` to your public IP in `/32` form to allow SSH; leave it empty to omit SSH ingress. Configure `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and `AWS_ENDPOINT_URL_S3` (using the OCI namespace endpoint) for the Object Storage backend before initializing. Then run:

```text
cd infra
terraform init
terraform plan
```

HTTPS on port 443 needs a certificate, which is not included here.

## Remote state bootstrap

Before the first run, create a private Object Storage bucket named `pegpin-terraform-state` in `us-sanjose-1` and enable versioning. The Terraform S3 backend cannot create its own bucket. This same bucket can hold app objects: state is stored at `pegpin/terraform.tfstate`; keep app objects under a separate prefix such as `assets/`. The bucket-creation module is not instantiated, so Terraform will not create another bucket. Create an OCI Customer Secret Key for the workflow identity with access to the bucket, and configure:

- GitHub environment variable or secret `OCI_OBJECT_STORAGE_NAMESPACE`
- GitHub secrets `OCI_S3_ACCESS_KEY` and `OCI_S3_SECRET_KEY`

The workflow uses these credentials only for state access. The plan job previews changes; on pushes to `main`, the apply job creates and applies a fresh saved plan against the same remote state.

The active workflow lives in the repository-root `.github/workflows/pegpin-infra.yml`, as required by GitHub Actions. The nested `.github/workflows/infra.yml` is retained with the project files but is not discovered by GitHub.

## CI secrets

- `OCI_TENANCY_OCID`
- `OCI_USER_OCID`
- `OCI_FINGERPRINT`
- `OCI_COMPARTMENT_OCID`
- `OCI_KEY_FILE`
- `VM_SSH_PUBLIC_KEY`
- `DB_ADMIN_PASSWORD`
- `OCI_S3_ACCESS_KEY`
- `OCI_S3_SECRET_KEY`

## Always Free capacity

Check current Always Free limits and NAT gateway/data-transfer charges in the OCI console before applying. A free VM may fail with "out of host capacity" in one availability domain; try another.
