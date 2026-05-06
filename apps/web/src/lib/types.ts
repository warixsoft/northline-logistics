export type Profile = { id: string; full_name: string; email: string | null; role: "client" | "staff" };
export type Shipment = { id: string; user_id: string; ref: string; origin: string; dest: string; status: string };
