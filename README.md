# Postgres S3 backups

Backs up a Postgres 17 database to AWS S3 on a cron schedule.

## Configuration

- `AWS_ACCESS_KEY_ID` - S3 access key ID.

- `AWS_SECRET_ACCESS_KEY` - S3 secret access key.

- `AWS_S3_BUCKET` - The bucket that receives the backups.

- `AWS_S3_REGION` - The bucket region. Example: `sa-east-1`

- `BACKUP_DATABASE_URL` - The connection string of the database to backup.

- `BACKUP_CRON_SCHEDULE` - The cron schedule to run the backup on, in UTC. Example: `0 10 * * *`

## Running a backup manually

Inside the running container, run a backup immediately, regardless of the cron schedule:

```bash
npm run start_backup
```
