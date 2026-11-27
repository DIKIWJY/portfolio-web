export interface Highlight {
  value: string;
  label: string;
}

export interface SkillGroup {
  group: string;
  items: string[];
}

export interface SiteSettings {
  full_name: string;
  headline: string;
  tagline: string;
  location: string;
  email: string;
  github_url: string;
  linkedin_url: string;
  cv_url: string;
  available: boolean;
  availability_note: string;
  about: string;
  highlights: Highlight[];
  skills: SkillGroup[];
  /** Nomor WhatsApp, hanya angka dengan kode negara (mis. 6281234567890). */
  whatsapp: string;
  /** Foto untuk ID card di hero. Kosong = siluet bawaan. */
  avatar_url: string;
  /** Kata yang diketik bergantian di hero, dipisah koma. */
  typed_words: string;
  contact_heading: string;
  contact_copy: string;
  process_title: string;
  process_lede: string;
}

export interface Project {
  id: string;
  slug: string;
  title: string;
  summary: string;
  role: string;
  year: number | null;
  status: string;
  stack: string[];
  repo_url: string;
  demo_url: string;
  problem: string;
  solution: string;
  result: string;
  cover_url: string | null;
  featured: boolean;
  published: boolean;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export interface Experience {
  id: string;
  role: string;
  company: string;
  location: string;
  period: string;
  is_current: boolean;
  summary: string;
  published: boolean;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export interface ProcessStep {
  id: string;
  title: string;
  body: string;
  tools: string[];
  published: boolean;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export const CERT_KINDS = ["Penghargaan", "Pelatihan"] as const;
export type CertKind = (typeof CERT_KINDS)[number];

export interface Certificate {
  id: string;
  title: string;
  issuer: string;
  issued_at: string;
  kind: CertKind;
  description: string;
  image_url: string | null;
  verify_url: string;
  published: boolean;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export interface Message {
  id: string;
  name: string;
  email: string;
  message: string;
  is_read: boolean;
  created_at: string;
}

export const PROJECT_STATUSES = [
  "Deployed",
  "In development",
  "Contributor",
  "Archived",
] as const;
