#!/bin/bash
# Practical 10: Cloud Infrastructure Checking

# 1. Inspect Compute Engine virtual machines (IaaS)
gcloud compute instances list

# 2. Inspect App Engine managed application (PaaS)
gcloud app describe --format="table(id,locationId,servingStatus)"
