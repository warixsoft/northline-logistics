"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";
const items = [{ href: "/home", label: "JOBS" }, { href: "/book", label: "BOOK" }, { href: "/settings", label: "YOU" }];
export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex bg-nl-black md:hidden">
      {items.map((i) => (
        <Link key={i.href} href={i.href} className={cn("flex-1 py-3 text-center font-cond text-sm text-nl-yellow", pathname === i.href ? "underline" : "opacity-60")}>{i.label}</Link>
      ))}
    </nav>
  );
}
