import Link from "next/link";

export default function LandingPage() {
  return (
    <main className="min-h-screen bg-nl-black text-nl-white">
      <div className="bg-nl-yellow px-6 py-2 font-cond text-xl tracking-widest text-nl-black">NORTHLINE  ·  YARD  ·  24H</div>
      <section className="px-6 py-16">
        <h1 className="font-cond text-7xl leading-none tracking-tight">TILBURY<br />TO THE YARD.</h1>
        <p className="mt-6 max-w-md text-sm text-nl-white/60">Book a box. We stamp a ref. Status lives on the whiteboard until it does not.</p>
        <div className="mt-10 flex gap-6 font-cond text-2xl">
          <Link href="/signup" className="bg-nl-yellow px-6 py-2 text-nl-black">BOOK</Link>
          <Link href="/login" className="border border-nl-white px-6 py-2">YARD</Link>
        </div>
        <p className="mt-16 font-cond text-4xl text-nl-yellow">NL-4F21A0  ·  IN YARD</p>
      </section>
    </main>
  );
}
