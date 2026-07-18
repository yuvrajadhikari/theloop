// lib/fonts.ts — same faces as humanintheloop.co.in
// Google Fonts via next/font (fetched at build time; local TTFs in brand/fonts/ are the offline fallback)

import { Bricolage_Grotesque, Instrument_Sans } from "next/font/google";

export const bricolage = Bricolage_Grotesque({
  subsets: ["latin"],
  weight: ["400", "600", "700", "800"],
  variable: "--font-bricolage",
  display: "swap",
});

export const instrument = Instrument_Sans({
  subsets: ["latin"],
  weight: ["400", "500", "600"],
  variable: "--font-instrument",
  display: "swap",
});

/* app/layout.tsx:

import { bricolage, instrument } from "@/lib/fonts";

<html lang="en" className={`${bricolage.variable} ${instrument.variable}`}>
  <body>{children}</body>
</html>

Headings: className="font-display"  ·  body inherits font-body via globals.css
Eyebrows: className="text-xs font-medium uppercase tracking-eyebrow text-muted"
*/
