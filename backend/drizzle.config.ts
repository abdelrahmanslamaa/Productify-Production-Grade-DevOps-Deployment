import { defineConfig } from "drizzle-kit";
import { ENV } from "./src/config/env";

export default defineConfig({
  // Points to your table definitions
  schema: "./src/db/schema.ts",
  // Tells Drizzle where to save the generated SQL files
  out: "./drizzle",
  dialect: "postgresql",
  dbCredentials: {
    // Locally this uses your .env URL
    // In Azure, we will use the Host/User/Token logic in the code
    url: ENV.DATABASE_URL || "",
  },
  // Recommended: ensures Drizzle doesn't try to change things it shouldn't
  verbose: true,
  strict: true,
});