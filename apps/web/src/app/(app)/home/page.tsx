import { createClient } from "@/lib/supabase/server";

export default async function HomePage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: rows } = await supabase.from("shipments").select("*").eq("user_id", user!.id).order("created_at", { ascending: false });
  return (
    <div>
      <h1 className="font-cond text-5xl">JOBS</h1>
      <ul className="mt-8">
        {(rows || []).map((r) => (
          <li key={r.id} className="flex justify-between border-t-2 border-nl-black py-4 font-cond text-2xl">
            <span>{r.ref}</span>
            <span className="text-base">{r.origin} → {r.dest} · {r.status.replace("_", " ")}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
