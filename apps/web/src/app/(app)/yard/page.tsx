import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export default async function YardPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "staff") redirect("/home");
  const { data: rows } = await supabase.from("shipments").select("*").order("created_at", { ascending: false });
  return (
    <div>
      <h1 className="font-cond text-5xl">YARD</h1>
      <ul className="mt-8">
        {(rows || []).map((r) => (
          <li key={r.id} className="flex justify-between border-t-2 border-nl-black py-3 font-cond text-xl">
            <span>{r.ref}</span>
            <span>{r.status.replace("_", " ")}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
