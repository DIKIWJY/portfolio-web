import { safeUrl } from "./format";
import type { Experience, SiteSettings } from "./types";

/** Hanya angka. "+62 812-3456-7890" -> "6281234567890". Awalan 0 diubah ke 62. */
export function waDigits(raw?: string | null): string {
  let d = (raw ?? "").replace(/\D+/g, "");
  if (d.startsWith("0")) d = `62${d.slice(1)}`;
  return d.length >= 8 && d.length <= 15 ? d : "";
}

/** "6281234567890" -> "+62 812-3456-7890" */
export function waDisplay(digits: string): string {
  if (!digits) return "";
  if (digits.startsWith("62")) {
    const rest = digits.slice(2);
    return `+62 ${rest.slice(0, 3)}-${rest.slice(3, 7)}-${rest.slice(7)}`.replace(/-$/, "");
  }
  return `+${digits}`;
}

export function waLink(digits: string, text: string): string {
  return `https://wa.me/${digits}?text=${encodeURIComponent(text)}`;
}

export const firstName = (full: string) => full.trim().split(/\s+/)[0] || full;

/** Kata untuk teks yang mengetik di hero. Kosong -> diambil dari keahlian. */
export function typedWords(s: SiteSettings): string[] {
  const own = s.typed_words
    .split(",")
    .map((w) => w.trim())
    .filter(Boolean)
    .slice(0, 8);
  if (own.length > 0) return own;
  return s.skills.flatMap((g) => g.items).slice(0, 4);
}

/** Tahun paling awal yang disebut di kolom periode semua pengalaman. */
export function sinceYear(items: Experience[]): string {
  const years = items
    .flatMap((x) => x.period.match(/\b(19|20)\d{2}\b/g) ?? [])
    .map(Number);
  return years.length ? String(Math.min(...years)) : "";
}

/** Tahun paling akhir yang disebut di periode (dipakai untuk batang waktu). */
export function untilYear(items: Experience[]): string {
  const years = items
    .flatMap((x) => x.period.match(/\b(19|20)\d{2}\b/g) ?? [])
    .map(Number);
  return years.length ? String(Math.max(...years)) : String(new Date().getFullYear());
}

/** "https://www.linkedin.com/in/diki/" -> "linkedin.com/in/diki" */
export function prettyUrl(url?: string | null): string {
  const u = safeUrl(url);
  if (!u) return "";
  return u.replace(/^https?:\/\/(www\.)?/, "").replace(/\/$/, "");
}

export const tzClock = "Asia/Jakarta";

/** Kota dari "Palembang, Sumatera Selatan" -> ["Palembang", "Sumatera Selatan"] */
export function splitLocation(loc: string): { city: string; region: string } {
  const [city = "", ...rest] = loc.split(",").map((s) => s.trim());
  return { city, region: rest.join(", ") };
}

export const MONTHS_ID = [
  "Januari",
  "Februari",
  "Maret",
  "April",
  "Mei",
  "Juni",
  "Juli",
  "Agustus",
  "September",
  "Oktober",
  "November",
  "Desember",
];
