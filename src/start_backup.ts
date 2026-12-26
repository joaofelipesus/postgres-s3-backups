import { backup } from "./backup.js";

try {
  await backup();
} catch (error) {
  console.error("Error while running backup: ", error);
  process.exit(1);
}
