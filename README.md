# Postgres S3 backups

Backs up a Postgres 17 database to S3-compatible storage on a cron schedule.

## Configuration

- `AWS_ACCESS_KEY_ID` - S3 access key ID.

- `AWS_SECRET_ACCESS_KEY` - S3 secret access key.

- `AWS_S3_BUCKET` - The bucket that receives the backups.

- `AWS_S3_REGION` - The bucket region, set to `auto` if unknown.

- `AWS_S3_ENDPOINT` - The S3 endpoint URL.

- `BACKUP_DATABASE_URL` - The connection string of the database to backup.

- `BACKUP_CRON_SCHEDULE` - The cron schedule to run the backup on, in UTC. Example: `0 10 * * *`
