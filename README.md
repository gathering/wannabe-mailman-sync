# Wannabe Mailman sync

Every ten minutes, each mailing list in Wannabe for one event becomes a list in Mailman, with the same members. A member who is not in Wannabe's list is removed. There is no dry run.

It runs on sys-k8s-prod, as a part of Wannabe in [sys-k8s-workloads](https://github.com/gathering/sys-k8s-workloads). A merge to `main` builds the image `latest`, which is deployed by itself.

## ENV
- EVENT_ID
- API_URL
- CLIENT_ID
- CLIENT_SECRET
- MAILMAN_REST_URL
- MAILMAN_REST_USERNAME
- MAILMAN_REST_PASSWORD
- DOMAIN
