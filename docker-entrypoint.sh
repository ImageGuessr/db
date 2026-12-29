#!/bin/sh
set -eu

: "${DB_CONNECTION_STRING:?DB_CONNECTION_STRING environment variable is required}"

# Extra container arguments are passed to sqlpackage, e.g. /p:DropObjectsNotInSource=True
exec /tools/sqlpackage \
  /Action:Publish \
  /SourceFile:/app/ImageGuessr.DB.dacpac \
  "/TargetConnectionString:$DB_CONNECTION_STRING" \
  "$@"
