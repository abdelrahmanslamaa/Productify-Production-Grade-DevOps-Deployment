import { db } from "./index";
import { eq, desc } from "drizzle-orm";
import { users, comments, products, type NewUser, type NewComment, type NewProduct } from "./schema";

export const upsertUser = async (data: NewUser) => {
  const [user] = await db.insert(users).values(data).onConflictDoUpdate({
    target: users.id,
    set: { email: data.email, name: data.name, imageUrl: data.imageUrl },
  }).returning();
  return user;
};

export const getAllProducts = async () => {
  return db.query.products.findMany({ with: { user: true }, orderBy: [desc(products.createdAt)] });
};

export const createProduct = async (data: NewProduct) => {
  const [product] = await db.insert(products).values(data).returning();
  return product;
};

export const getProductById = async (id: string) => {
  return db.query.products.findFirst({
    where: eq(products.id, id),
    with: { user: true, comments: { with: { user: true }, orderBy: [desc(comments.createdAt)] } },
  });
};

// --- ADDED THESE TO FIX THE BUILD ERRORS ---

export const getProductsByUserId = async (userId: string) => {
  return db.query.products.findMany({ where: eq(products.userId, userId), with: { user: true } });
};

export const updateProduct = async (id: string, data: Partial<NewProduct>) => {
  const [product] = await db.update(products).set(data).where(eq(products.id, id)).returning();
  return product;
};

export const deleteProduct = async (id: string) => {
  return await db.delete(products).where(eq(products.id, id)).returning();
};

export const createComment = async (data: NewComment) => {
  const [comment] = await db.insert(comments).values(data).returning();
  return comment;
};

export const getCommentById = async (id: string) => {
  return db.query.comments.findFirst({ where: eq(comments.id, id) });
};

export const deleteComment = async (id: string) => {
  return await db.delete(comments).where(eq(comments.id, id)).returning();
};