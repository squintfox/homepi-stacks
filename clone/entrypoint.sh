#!/bin/sh
set -eu

: "${HPI_CLONE_SFTP_HOST:?SFTP host is required}"
: "${HPI_CLONE_SFTP_USERNAME:?SFTP username is required}"
: "${HPI_CLONE_SFTP_PASSWORD:?SFTP password is required}"
: "${HPI_CLONE_DESTINATION_PATH:?SFTP destination path is required}"

test -d /source || { echo 'Source directory /source does not exist' >&2; exit 1; }

export RCLONE_CONFIG_CLONE_TYPE=sftp
export RCLONE_CONFIG_CLONE_HOST="$HPI_CLONE_SFTP_HOST"
export RCLONE_CONFIG_CLONE_PORT="${HPI_CLONE_SFTP_PORT:-22}"
export RCLONE_CONFIG_CLONE_USER="$HPI_CLONE_SFTP_USERNAME"
export RCLONE_CONFIG_CLONE_PASS="$(rclone obscure "$HPI_CLONE_SFTP_PASSWORD")"
unset HPI_CLONE_SFTP_PASSWORD

exec rclone copy /source "clone:$HPI_CLONE_DESTINATION_PATH" --progress
