🚀 DevSecOps CI/CD Pipeline

Automating Secure Software Delivery with Docker, GitHub Actions, Trivy & Render

<p align="center">
  <a href="https://devsecops-pipeline-1-127p.onrender.com/dashboard/">
    <strong>🌐 LIVE DASHBOARD</strong>
  </a>
  &nbsp; | &nbsp;
  <a href="https://github.com/tanishkacd/devsecops-pipeline">
    <strong>💻 GitHub Repository</strong>
  </a>
</p>

⸻

📌 Overview

The DevSecOps CI/CD Pipeline is an automated software delivery project that integrates security scanning into the continuous integration and continuous deployment process.

The project demonstrates how application code can be containerized, scanned for vulnerabilities, published as a Docker image, and deployed through an automated GitHub Actions workflow.

It follows the Shift-Left Security approach, identifying potential security vulnerabilities early in the software development lifecycle rather than waiting until deployment.

The application also includes a web-based dashboard that visualizes vulnerability scan history, security severity levels, and commit-wise scan results.

✨ Key Features

* Automated CI/CD: GitHub Actions automates the build, security scanning, image publishing, and deployment workflow.
* Docker Containerization: Packages the Flask application into a portable Docker image.
* Automated Security Scanning: Trivy scans Docker images for known vulnerabilities.
* Security Gate: Configures the pipeline to fail when qualifying HIGH or CRITICAL vulnerabilities are detected.
* Docker Hub Integration: Publishes Docker images after successful pipeline stages.
* Cloud Deployment: Hosts the application on Render.
* Security Dashboard: Displays vulnerability statistics, scan history, commit IDs, and severity-wise analysis.
* Non-root Container Execution: Runs the application using a dedicated non-root user.

🛠️ Technology Stack

Category	Technologies
Backend	Python, Flask
Frontend	HTML, CSS, JavaScript
Containerization	Docker
CI/CD	GitHub Actions
Security Scanning	Trivy
Container Registry	Docker Hub
Cloud Deployment	Render
Version Control	Git, GitHub

🏗️ CI/CD Pipeline Architecture

The project implements an automated four-stage GitHub Actions workflow.

             Developer
                 |
                 |
           Git Push to GitHub
                 |
                 v
        +-------------------+
        |   GitHub Actions  |
        +-------------------+
                 |
                 v
        +-------------------+
        |   1. BUILD        |
        |                   |
        | Build Docker Image|
        +-------------------+
                 |
                 v
        +-------------------+
        | 2. SECURITY SCAN  |
        |                   |
        | Trivy Image Scan  |
        | Vulnerability Check|
        +-------------------+
                 |
                 v
        +-------------------+
        | 3. PUSH           |
        |                   |
        | Publish Docker    |
        | Image to Registry |
        +-------------------+
                 |
                 v
        +-------------------+
        | 4. DEPLOY         |
        |                   |
        | Deployment Stage  |
        +-------------------+
                 |
                 v
        +-------------------+
        |   Render Cloud    |
        |                   |
        | Live Application  |
        +-------------------+
                 |
                 v
        +-------------------+
        | Security Dashboard|
        |                   |
        | Scan History      |
        | Vulnerability Data|
        +-------------------+

🔄 Pipeline Stages Explained

1. Build Stage

* Checks out the latest source code.
* Builds the application Docker image.
* Prepares the image for security analysis.

2. Security Scan Stage

* Uses Trivy to scan the Docker image.
* Identifies operating system and Python package vulnerabilities.
* Evaluates HIGH and CRITICAL vulnerability findings.
* Applies the configured security gate.

3. Push Stage

* Publishes the Docker image to Docker Hub.
* Makes the image available for deployment.

4. Deploy Stage

* Executes the configured deployment workflow.
* Supports the deployment process for the Render-hosted application.

🔐 Security Implementation

Security is integrated directly into the CI/CD workflow.

Trivy Vulnerability Scanning

Trivy is used to identify vulnerabilities in:

* Operating system packages.
* Python dependencies.
* Docker container images.

The security scanning configuration includes:

* HIGH and CRITICAL severity checks.
* Ignoring vulnerabilities without available fixes.
* Automated pipeline failure for qualifying security findings.

Docker Security Practices

* Uses a lightweight Python base image.
* Updates system packages during image creation.
* Upgrades Python packaging tools.
* Runs the application as a non-root user.
* Uses Docker image scanning before publishing.

📊 Security Dashboard

The project includes a web-based dashboard for visualizing security scan results.

Dashboard Features

* Vulnerability severity distribution.
* Critical, HIGH, MEDIUM, and LOW vulnerability counts.
* Historical security scan records.
* Commit-wise vulnerability tracking.
* Scan timestamps.
* Visual representation of security trends.

🌐 Live Application

Open DevSecOps Security Dashboard

The dashboard provides visibility into the security scanning history generated by the CI/CD workflow.

📂 Project Structure

devsecops-pipeline/
│
├── .github/
│   └── workflows/
│       └── pipeline.yml
│
├── app/
│   ├── app.py
│   └── requirements.txt
│
├── dashboard/
│
├── history/
│
├── Dockerfile
├── .dockerignore
├── README.md
└── .gitignore

Note: The structure above highlights the main project components.

⚙️ Run Locally

Prerequisites

Make sure you have installed:

* Python 3.11+
* Docker
* Git
* Trivy

1. Clone the Repository

git clone https://github.com/tanishkacd/devsecops-pipeline.git

2. Navigate to the Project

cd devsecops-pipeline

3. Build the Docker Image

docker build -t devsecops-demo .

4. Run the Container

docker run -d -p 5000:5000 --name devsecops-app devsecops-demo

5. Access the Application

Open your browser:

http://localhost:5000

6. Scan the Docker Image Using Trivy

trivy image --ignore-unfixed --severity HIGH,CRITICAL devsecops-demo:latest

Review the scan report to identify vulnerabilities.

🚀 Deployment

The application is deployed using Render.

Live Dashboard:

https://devsecops-pipeline-1-127p.onrender.com/dashboard/

The GitHub Actions workflow automates the configured build, security scanning, image publishing, and deployment stages.

📈 Project Highlights

* Implemented an automated four-stage CI/CD pipeline using GitHub Actions.
* Integrated Trivy for container vulnerability assessment.
* Implemented Docker-based application containerization.
* Configured automated security gates for HIGH and CRITICAL vulnerabilities.
* Integrated Docker Hub for container image publishing.
* Deployed a Flask-based application on Render.
* Developed a dashboard for historical vulnerability tracking and visualization.

🎯 Learning Outcomes

Through this project, I gained practical experience in:

* DevSecOps principles and Shift-Left Security.
* CI/CD pipeline automation.
* Docker containerization and image hardening.
* Vulnerability assessment using Trivy.
* GitHub Actions workflow configuration.
* Container registry integration.
* Cloud application deployment.
* Security monitoring and visualization.

🔮 Future Enhancements

* Integrate static application security testing (SAST).
* Add software composition analysis (SCA).
* Introduce automated secret detection.
* Generate and publish Software Bill of Materials (SBOM).
* Add automated security notifications.
* Improve vulnerability remediation tracking.
* Integrate advanced monitoring and alerting.

👩‍💻 Author

Tanishka Shandilya

B.Tech – Computer Science & Engineering

Interested in Software Engineering, Cloud Computing, AI, and DevSecOps.

⸻

<p align="center">
  ⭐ If you find this project interesting, consider starring the repository!
</p>




