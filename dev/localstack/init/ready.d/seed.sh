#!/usr/bin/env bash
set -euo pipefail

awslocal s3 mb s3://ons-pem-historico
awslocal s3 cp --recursive /fixtures/input/ s3://ons-pem-historico/solar/weolIO-teste/
