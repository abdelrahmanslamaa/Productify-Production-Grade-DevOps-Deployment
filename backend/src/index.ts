import express from "express";
import cors from "cors";
// import path from "path"; // No longer needed
import { ENV } from "./config/env";
import { clerkMiddleware } from "@clerk/express";

import userRoutes from "./routes/userRoutes";
import productRoutes from "./routes/productRoutes";
import commentRoutes from "./routes/commentRoutes";

const app = express();

// --- 1. Enhanced CORS Configuration ---
const corsOptions = {
  // In production, Nginx and Backend share the same Ingress IP,
  // so 'true' or the Ingress Hostname works best.
  origin: true,
  credentials: true,
};

app.use(cors(corsOptions));
app.use(clerkMiddleware());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// --- 2. API Routes ---
// These stay exactly the same!
app.use("/api/users", userRoutes);
app.use("/api/products", productRoutes);
app.use("/api/comments", commentRoutes);

// Health Check - Kubernetes will use this to see if the pod is healthy
app.get("/api/health", (req, res) => {
  res.json({
    status: "UP",
    message: "Productify API Online ✅",
    timestamp: new Date().toISOString()
  });
});

// --- 3. Catch-all for API 404s ---
// Instead of serving index.html, we just return a JSON error
app.use((req, res) => {
  res.status(404).json({ error: "API route not found" });
});

// --- 4. Server Start ---
const PORT = ENV.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Productify API running in ${ENV.NODE_ENV} mode`);
  console.log(`📡 Listening on port ${PORT}`);
});