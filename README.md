# Linkwarden on AWS

## Project goal

Build an end-to-end DevOps project around Linkwarden. The project will package the application in custom container images, run and verify it locally, then deploy it to AWS ECS using Terraform. The deployment design will stay mindful of AWS Free Tier limits and clearly identify any resources that may incur charges.

## Planned scope

- Understand Linkwarden's web app, background worker, database, and supporting services.
- Build separate custom images for the web app and worker from the Linkwarden source in `app/`.
- Run the services locally with Docker Compose and verify the app, worker, database connection, and health endpoint.
- Create Terraform for the AWS infrastructure needed to run the application on ECS, including networking, traffic routing, persistent data, and service configuration.
- Deploy the images and application to AWS, then document how to operate, update, and remove the deployment.
- Record cost assumptions and Free Tier considerations as part of the deployment documentation.

