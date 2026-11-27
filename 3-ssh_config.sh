#!/usr/bin/env bash
# This script configures local ssh client to automaticalluy use the school key and strictly refuse password authentication ensuring safety when logging in to a remote server.
#
echo "Host school
    HostName 144.217.6.26
    User kelvinmu
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
" >> ~/.ssh/config

