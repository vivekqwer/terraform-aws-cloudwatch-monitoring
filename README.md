# AWS CloudWatch Monitoring with Terraform
> Infrastructure-as-Code observability stack: CloudWatch dashboards, EC2/ECS alarms, and SNS email alerts.

## 📌 Overview
This project provisions a complete monitoring and alerting layer for AWS workloads using Terraform. It builds a CloudWatch dashboard that visualizes EC2 CPU, EC2 status checks, and ECS service CPU/memory, defines metric alarms for each of those signals, and wires alarm state changes to an SNS topic that delivers email notifications to an on-call engineer. Everything is parameterized through variables so the same module can target any instance, cluster, service, region, or threshold.

## 🏗️ Architecture
![Architecture](architecture.svg)

EC2 instances and ECS services emit metrics to CloudWatch. CloudWatch renders those metrics on a dashboard and evaluates them against metric alarms. When an alarm breaches its threshold (or recovers), it publishes to an SNS topic, which fans the message out to an email subscription so an engineer is notified immediately.

## 🛠️ Tech Stack
- Terraform (>= 1.5)
- AWS Provider (~> 5.0)
- Amazon CloudWatch (Dashboards + Metric Alarms)
- Amazon SNS (Topic + Email Subscription)
- Amazon EC2 and Amazon ECS (monitored resources)

## ✅ Prerequisites
- Terraform >= 1.5 installed
- AWS CLI configured with credentials (`aws configure`)
- An existing EC2 instance id to monitor
- An existing ECS cluster name and service name to monitor
- A valid email address to receive alerts (`alert_email`)

## 🚀 How to Deploy
```bash
terraform init
terraform plan
terraform apply
```
Provide the required variables (for example via a `terraform.tfvars` file or `-var` flags): `alert_email`, `ec2_instance_id`, `ecs_cluster_name`, `ecs_service_name`. After `apply`, AWS sends a subscription confirmation email to `alert_email` — you MUST open that email and click "Confirm subscription" before SNS will deliver any alarm notifications.

## 🧹 Cleanup
```bash
terraform destroy
```

## 💡 Skills Demonstrated
- Infrastructure-as-Code with Terraform on AWS
- CloudWatch dashboard authoring via `jsonencode` dashboard bodies
- Metric alarm design for EC2 (CPU, status checks) and ECS (CPU, memory)
- Event-driven alerting with SNS topics and email subscriptions
- Parameterized, reusable modules with input validation and meaningful outputs
