
# Group 1A – Scale It Demo Script

## Objective
Demonstrate that our AWS application can scale,
recover from failures and deploy without downtime.

## Demo 1 – High Availability
Show two ECS Fargate tasks running in different
Availability Zones and registered as healthy targets.

## Demo 2 – Load Testing
Start the k6 load test and show increasing request
counts on the Application Load Balancer metrics.

## Demo 3 – Automatic Scaling
Demonstrate ECS automatically scaling from two
tasks to four tasks in response to incoming traffic.

## Demo 4 – Self-Healings
Use aws ecs stop-task to terminate one running task.
Show that the application remains accessible and ECS
automatically launches a replacement.

## Demo 5 – Deployment Under Load
Merge a code change while the load test is running.
Demonstrate that the deployment completes without
HTTP 5xx errors.

## Demo 6 – Infrastructure Rebuilding
Run terraform destroy on the application infrastructure.
Trigger the deployment pipeline and demonstrate that
the infrastructure can be rebuilt.

