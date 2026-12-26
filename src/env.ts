import { envsafe, str } from "envsafe";

export const env = envsafe({
  AWS_ACCESS_KEY_ID: str(),
  AWS_SECRET_ACCESS_KEY: str(),
  AWS_S3_BUCKET: str(),
  AWS_S3_REGION: str(),
  AWS_S3_ENDPOINT: str(),
  BACKUP_DATABASE_URL: str(),
  BACKUP_CRON_SCHEDULE: str(),
})
