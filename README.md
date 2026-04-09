# 🔐 Secure Cloud Architecture – UpScale RealEstate

![AWS](https://img.shields.io/badge/AWS-Cloud-orange)
![Terraform](https://img.shields.io/badge/IaC-Terraform-blue)
![Security](https://img.shields.io/badge/Security-Zero%20Trust-red)
![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)

---

## 🚀 Overview

This project demonstrates a **production-grade secure cloud architecture** built on AWS using Terraform.
It implements **Zero Trust security principles**, ensuring that all access is authenticated, authorized, and monitored.

The system secures real estate operations such as listings, tenant management, and analytics through a **serverless and identity-driven architecture**.

---

## 🏗️ Architecture

```text
User → Cognito (Authentication)
        ↓
     JWT Token
        ↓
API Gateway (Authorization)
        ↓
Lambda (Backend Logic)
        ↓
S3 (Storage) + RDS (Private Database)
```

---

## 🖼️ Architecture Diagram

> (Add your diagram here)

```
![Architecture](./screenshots/architecture.png)
```

---

## 🌍 Live API Endpoint

```
https://jv61x32l27.execute-api.us-east-1.amazonaws.com
```

---

## 🧰 Tech Stack

* **Cloud Provider:** AWS
* **Infrastructure as Code:** Terraform
* **Compute:** AWS Lambda
* **API Layer:** API Gateway
* **Authentication:** Amazon Cognito (JWT)
* **Storage:** Amazon S3 (Encrypted)
* **Database:** Amazon RDS (Private Subnet)
* **Networking:** VPC (Public & Private Subnets)
* **Security:** IAM (Least Privilege)
* **Monitoring:** CloudTrail & GuardDuty

---

## 🔒 Security Features

* ✅ JWT-based authentication using Cognito
* ✅ API Gateway authorization (Zero Trust model)
* ✅ IAM least-privilege access policies
* ✅ Private subnet isolation for database (RDS)
* ✅ S3 encryption + public access blocked
* ✅ Secure VPC networking (no direct DB exposure)
* ✅ Continuous monitoring (CloudTrail, GuardDuty)

---

## ⚙️ Deployment

```bash
terraform init
terraform plan
terraform apply
```

---

## 🧪 API Testing

### Request

```bash
curl https://jv61x32l27.execute-api.us-east-1.amazonaws.com/test \
  -H "Authorization: Bearer <JWT_TOKEN>"
```

---

### ✅ Response

```
"Secure Lambda is running 🚀"
```

---

## 📸 Screenshots

### 🔧 Terraform Deployment

![Terraform](./screenshots/terraform.png)

### 🔐 Cognito Authentication

![Cognito](./screenshots/cognito.png)

### 🌍 API Success Response

![API](./screenshots/api.png)

---

## 📂 Project Structure

```
.
├── iam.tf
├── vpc.tf
├── lambda.tf
├── api.tf
├── auth.tf
├── s3.tf
├── variables.tf
├── outputs.tf
├── README.md
```

---

## 🎯 Key Achievements

* Built a **secure serverless architecture** using AWS
* Implemented **Zero Trust security model**
* Automated infrastructure using **Terraform (IaC)**
* Integrated **JWT authentication with Cognito**
* Secured API access via **API Gateway authorizers**
* Designed **private networking for sensitive resources**

---

## 🚀 Why This Project Matters

This project reflects real-world cloud security practices used in enterprise environments, including:

* Identity-based access control
* Secure API design
* Infrastructure automation
* Threat monitoring and logging

It demonstrates the ability to design and deploy **scalable, secure cloud systems**.

---

## 👨‍💻 Author

**Taiwo Justice Olorunlana**
Cloud Security Engineer

---

## ⭐ If You Found This Useful

Give this repo a ⭐ — it helps others discover secure cloud practices!
