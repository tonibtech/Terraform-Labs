# Azure Service Status Website — Terraform

## Project Overview

This project demonstrates how to provision and manage Azure cloud infrastructure using Terraform.

I built a simple service status website hosted on Azure Storage to practice Infrastructure as Code (IaC), automate cloud resource deployment, and apply Terraform best practices.

The goal was to create a repeatable deployment that could be provisioned, validated, and destroyed entirely through Terraform rather than manually configuring resources in the Azure Portal.

## Project Screenshot

![Azure Service Status Website](screenshots/status-page.png)

*Example service status webpage deployed using Terraform and Azure Storage.*

## Technologies Used

- **Terraform:** Infrastructure provisioning and management
- **Microsoft Azure:** Cloud infrastructure and static website hosting
- **Azure Storage:** Hosting HTML files through the static website feature
- **Azure CLI:** Authentication and resource verification
- **GitHub Codespaces:** Cloud-based development environment
- **Git/GitHub:** Version control and source code management

## Infrastructure Architecture

The Terraform configuration provisions:

1. **Azure Resource Group** — Organizes the project's cloud resources.
2. **Azure Storage Account** — Provides the infrastructure for static website hosting.
3. **Static Website Hosting** — Enables the Azure Storage `$web` container for website content.
4. **Storage Blobs** — Uploads `index.html` and `404.html` to the website container.
5. **Terraform Outputs** — Returns useful deployment information, including the website endpoint.

## Terraform Concepts Demonstrated

This project allowed me to practice:

- **Infrastructure as Code:** Defining cloud resources using Terraform configuration files.
- **Variables:** Making configurations reusable and easier to customize.
- **Providers:** Configuring Terraform to interact with Microsoft Azure.
- **Resource Dependencies:** Managing the order in which related infrastructure resources are provisioned.
- **`for_each` and Locals:** Managing multiple website files through a single resource definition.
- **Outputs:** Retrieving information about deployed resources.
- **State Management:** Understanding how Terraform tracks deployed infrastructure.
- **Infrastructure Lifecycle:** Using `terraform plan`, `apply`, and `destroy` to manage resources.
- **Version Control:** Tracking infrastructure changes with Git and GitHub.

## Deployment Steps

The following commands can be used to reproduce the project.

**1. Authenticate with Azure**

```bash
az login --use-device-code
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
```

**2. Navigate to the project directory**

```bash
cd projects/azure-status-page
```

**3. Initialize Terraform**

```bash
terraform init
```

**4. Format and validate the configuration**

```bash
terraform fmt
terraform validate
```

**5. Preview the infrastructure changes**

```bash
terraform plan
```

**6. Deploy the infrastructure**

```bash
terraform apply
```

**7. Retrieve the website URL**

```bash
terraform output -raw website_url
```

Once deployed, the website can be accessed using the Azure Storage static website endpoint.

## Cost Considerations

This project uses Azure Storage static website hosting to keep infrastructure costs low.

After testing the deployment and capturing the results, I destroy the Azure resources using:

```bash
terraform destroy
```

This allows the Terraform configurations and project documentation to remain available on GitHub without requiring the website to stay deployed.

## What I Learned

This project helped me strengthen my understanding of Terraform beyond certification concepts by working through the complete infrastructure lifecycle.

I practiced defining reusable configurations, managing Azure resources, troubleshooting provider configurations, validating deployments, and cleaning up cloud infrastructure.

It also reinforced the importance of maintaining organized Terraform code, using version control, and documenting infrastructure so deployments can be reproduced consistently.

## Future Improvements

Potential enhancements include:

- Automating Terraform formatting and validation using GitHub Actions.
- Adding more advanced Terraform modules.
- Incorporating infrastructure security checks into the development workflow.
- Expanding the project to include additional Azure services.

---

**Note:** This is a learning and portfolio project. The status information displayed on the website is illustrative and does not represent real-time production service monitoring.
