#!/bin/bash

set -e

kubectl patch svc techwave-active \
-n techwave \
-p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'
