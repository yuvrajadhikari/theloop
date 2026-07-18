export default function Home() {
  return (
    <main className="flex-1 flex items-center justify-center px-6 md:px-12">
      <div className="max-w-3xl text-center py-24">
        <p className="text-xs font-medium uppercase tracking-eyebrow text-muted mb-6">
          Human In The Loop
        </p>
        <h1 className="font-display font-bold text-display-lg leading-tight">
          Loop
        </h1>
        <p className="mt-6 text-ink-soft text-lg">
          Learns a business from its own inbox and files, carries the routine
          work, and waits for the owner&apos;s approval on anything that
          matters.
        </p>
        <p className="mt-10 text-sm text-muted">
          Born 10:00 AM · Crackathon · 18 Jul 2026
        </p>
      </div>
    </main>
  );
}
