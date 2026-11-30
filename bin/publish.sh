#!/bin/bash
# shellcheck shell=bash

set -e

current_version=$(ruby -e "require '$(pwd)/lib/sentry/inst_jobs/version.rb'; puts Sentry::InstJobs::VERSION;")
existing_versions=$(gem list --exact sentry-inst_jobs --remote --all | grep -o '\((.*)\)$' | tr -d '() ')

if [[ $existing_versions == *$current_version* ]]; then
  echo "Gem has already been published ... skipping ..."
else
  gem build ./sentry-inst_jobs.gemspec
  find sentry-inst_jobs-*.gem | xargs gem push
fi
