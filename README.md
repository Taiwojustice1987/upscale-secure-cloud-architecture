#  Secure Cloud Architecture – UpScale RealEstate

##  Overview

This project demonstrates the design and implementation of a **secure, scalable cloud architecture** for the UpScale RealEstate platform using **AWS and Terraform (Infrastructure as Code)**.

The solution follows **Zero Trust security principles**, ensuring that all components are authenticated, authorized, and securely isolated.

---

##  Live Architecture Flow

User → Cognito (Authentication) → API Gateway → Lambda → (S3 / RDS inside VPC)

✔ Secure JWT Authentication
✔ Private Subnet Isolation
✔ Zero Trust Access Model

---

##  Technologies Used

* Amazon Web Services (AWS)
* Terraform (Infrastructure as Code)
* AWS Lambda (Serverless Compute)
* API Gateway (Secure API Layer)
* Amazon Cognito (Authentication & Authorization)
* Amazon S3 (Secure Storage)
* Amazon RDS (Private Database)
* IAM (Identity & Access Management)
* CloudTrail & GuardDuty (Monitoring & Threat Detection)

---

##  Architecture Components

###  Networking (VPC)

* Custom VPC with **public and private subnets**
* Internet Gateway for controlled public access
* Private subnet for backend services and database
* Security groups enforcing strict inbound/outbound rules

###  Authentication (Cognito)

* User authentication using **Amazon Cognito User Pools**
* JWT-based authentication for API access
* Secure user management with verified identities

###  API Layer (API Gateway)

* HTTP API configured with **JWT authorizer**
* Secure routing of requests to backend services
* Authorization enforced on all endpoints

###  Compute (Lambda)

* Serverless backend for handling application logic
* Integrated with API Gateway
* Executes only upon authenticated requests

###  Storage (S3)

* Secure S3 bucket with:

  * Server-side encryption
  * Versioning enabled
  * Public access blocked

###  Database (RDS)

* Deployed in **private subnet**
* No public exposure
* Accessible only through secure application layer

###  Monitoring & Security

* CloudTrail enabled for auditing
* GuardDuty for threat detection
* IAM roles follow **least privilege principle**

---

##  Key Highlights

* Implemented **Zero Trust Architecture** using AWS services
* Secured APIs using **JWT authentication (Cognito)**
* Built serverless backend with **Lambda + API Gateway**
* Enforced **private subnet isolation** for sensitive resources
* Applied **least-privilege IAM policies**
* Automated infrastructure provisioning using **Terraform**
* Designed system for **scalability, security, and reliability**

---

##  Screenshots

###  Terraform Deployment

![Terraform](./screenshots/terraform.png)

### 🔐 Cognito Authentication

![Cognito](./screenshots/cognito.png)

### 🌍 API Success Response

![API](./screenshots/api.png)

### 🏗️ VPC Architecture

![VPC](./screenshots/vpc.png)

### 🖼️ Architecture Diagram

![Architecture](./screenshots/architecture.png)

---

##  Project Structure

```
.
├── iam.tf
├── vpc.tf
├── lambda.tf
├── api.tf
├── auth.tf
├── s3.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── index.js
├── screenshots/
│   ├── terraform.png
│   ├── cognito.png
│   ├── api.png
│   ├── vpc.png
│   └── architecture.png
└── README.md
```

---

##  Testing & Validation

* Successfully authenticated users via Cognito
* Generated JWT tokens and authorized API requests
* Verified secure API response:

```
"Secure Lambda is running 🚀"
```

---

##  Outcome

The system is fully functional and demonstrates:

* Secure authentication and authorization
* Network isolation and protection
* End-to-end request validation
* Production-style cloud architecture design

---

## Conclusion

This project showcases the ability to design and implement **enterprise-grade cloud security solutions** using AWS and Terraform.

It highlights practical experience in:

* Cloud security architecture
* Infrastructure automation
* Secure API design
* Zero Trust implementation

---

## ⭐ If You Found This Useful

Feel free to ⭐ star the repository or connect for collaboration opportunities.
