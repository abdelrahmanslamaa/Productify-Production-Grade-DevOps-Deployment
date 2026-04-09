import { drizzle } from "drizzle-orm/node-postgres";
import { Pool } from "pg";
import { DefaultAzureCredential } from "@azure/identity";
import { migrate } from "drizzle-orm/node-postgres/migrator";
import * as schema from "./schema";
import { ENV } from "../config/env";

const isProd = ENV.NODE_ENV === "production";

const pool = new Pool({
  connectionString: isProd ? undefined : ENV.DATABASE_URL,
  host: isProd ? ENV.DB_HOST : undefined,
  port: 5432,
  user: isProd ? "productify-app-id" : undefined,
  database: "prodctifydb",
  ssl: isProd ? { rejectUnauthorized: false } : false,

  // Fixed the 'undefined' error by adding 'as any' and the '!' non-null assertion
  password: (async () => {
    if (isProd) {
      const credential = new DefaultAzureCredential();
      const token = await credential.getToken("https://ossrdbms-aad.database.windows.net/.default");
      return token.token!;
    }
    return "";
  }) as any
});

export const db = drizzle(pool, { schema });

if (isProd) {
  console.log("Running database migrations... 🚀");
  migrate(db, { migrationsFolder: "./drizzle" })
    .then(() => console.log("Migrations completed successfully! ✅"))
    .catch((err) => console.error("Migration failed! ❌", err));
}