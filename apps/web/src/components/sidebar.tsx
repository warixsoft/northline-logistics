"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [{ href: "/home", label: "JOBS" }, { href: "/book", label: "BOOK" }, { href: "/settings", label: "YOU" }];
  return (
    <header className="flex items-center justify-between bg-nl-yellow px-4 py-2 font-cond text-xl text-nl-black">
      <Link href="/home">NORTHLINE</Link>
      <nav className="flex gap-4 text-base">
        {items.map((i) => (
          <Link key={i.href} href={i.href} className={cn(pathname === i.href ? "underline" : "")}>{i.label}</Link>
        ))}
        {staff ? <Link href="/yard">YARD</Link> : null}
      </nav>
    </header>
  );
}
