"use server";
import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function bookShipment(formData: FormData) {
  const supabase = createClient();
  const origin = String(formData.get("origin") || "").trim();
  const dest = String(formData.get("dest") || "").trim();
  if (!origin || !dest) return;
  await supabase.rpc("book_shipment", { origin, dest });
  revalidatePath("/home");
  revalidatePath("/book");
}
export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
