import { bookShipment } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";

export default async function BookPage() {
  return (
    <div className="max-w-md">
      <h1 className="font-cond text-5xl">BOOK</h1>
      <form action={bookShipment} className="mt-8 space-y-4">
        <label className="block text-sm">Origin<Input name="origin" required className="mt-1" placeholder="Tilbury" /></label>
        <label className="block text-sm">Dest<Input name="dest" required className="mt-1" placeholder="Leeds" /></label>
        <Button type="submit">STAMP A REF</Button>
      </form>
    </div>
  );
}
