import type { Metadata } from "next";
import { bricolage, instrument } from "@/lib/fonts";
import "./globals.css";

export const metadata: Metadata = {
  title: "Loop — the engine businesses run on",
  description:
    "Loop learns a business from its own inbox and files, carries the routine work, and waits for the owner's approval on anything that matters.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="en"
      className={`${bricolage.variable} ${instrument.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col">{children}</body>
    </html>
  );
}
