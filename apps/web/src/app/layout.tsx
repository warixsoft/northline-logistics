import type { Metadata } from "next";
import { Barlow, Barlow_Condensed } from "next/font/google";
import "./globals.css";

const sans = Barlow({ subsets: ["latin"], weight: ["400", "500"], variable: "--font-sans" });
const cond = Barlow_Condensed({ subsets: ["latin"], weight: ["600", "700"], variable: "--font-cond" });
export const metadata: Metadata = { title: "Northline", description: "Shipments. The yard still has a whiteboard." };

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body className={`${sans.variable} ${cond.variable} font-sans antialiased`}>{children}</body>
    </html>
  );
}
