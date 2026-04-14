# Experiment 9.2 — React Docker + GitHub Actions CI/CD

## What is included

- `Dockerfile`: multi-stage build for a production-ready React app
- `.github/workflows/docker-ci-cd.yml`: GitHub Actions pipeline to install, build, and push the image to Docker Hub
- Minimal Vite-based React app for local testing and deployment

## How to run locally

1. Install dependencies:
   ```bash
   npm install
   ```
2. Start development server:
   ```bash
   npm run dev
   ```

## Build and test the production image locally

1. Build the app locally:
   ```bash
   npm run build
   ```
2. Build Docker image:
   ```bash
   docker build -t experiment-9-react-app:local .
   ```
3. Run the image:
   ```bash
   docker run -p 8080:80 experiment-9-react-app:local
   ```
4. Open `http://localhost:8080`

## GitHub Actions CI/CD setup

1. Create a GitHub repository and push this project.
2. Add repository secrets:
   - `DOCKERHUB_USERNAME`
   - `DOCKERHUB_TOKEN`
3. On push to `main`, GitHub Actions will:
   - install dependencies
   - build the React app
   - login to Docker Hub
   - build and push the Docker image

## Docker Hub image

The workflow pushes the image to:

- `${{ secrets.DOCKERHUB_USERNAME }}/experiment-9-react-app:latest`

## AWS deployment guidance

For `3.2.3`, use this architecture for a full-stack deployment with load balancing and scaling:

1. Build a container image for your frontend or full-stack service.
2. Push to Docker Hub or AWS ECR.
3. Deploy with AWS ECS (Fargate) or AWS EKS.
4. Use an Application Load Balancer (ALB) to route traffic.
5. Configure auto scaling:
   - ECS service autoscaling based on CPU / memory
   - EC2 autoscaling groups for worker nodes if using EKS
6. Optionally use AWS RDS for the backend database and store secrets in AWS Secrets Manager.

### Recommended AWS flow

- Frontend: deploy as a static site on S3 + CloudFront or as a Docker container behind ALB
- Backend: deploy with ECS Fargate and connect to RDS / Lambda
- Autoscaling: configure ECS service scaling policies and ALB target tracking

## Submission checklist

- `Dockerfile` — multi-stage containerization
- `.github/workflows/docker-ci-cd.yml` — CI/CD workflow file
- Screenshot of GitHub Actions workflow run
- Screenshot of Docker Hub pushed image

> Note: take the required screenshots after pushing to GitHub and after the image has been successfully pushed to Docker Hub.
