# Demo data — anonymisation checklist

Drop the anonymised .eml files + 2 .xlsx here before 10 AM. This folder ships in the submitted repo, so treat it as public regardless of repo visibility.

## The find-replace map (write it once, apply everywhere)
Make a two-column map: real → fake. Company names, people, emails, phones, addresses, GST/IEC numbers, bank details, exact amounts (shift them ~10–20%, keep them realistic). Keep the SAME fake name for the same entity across all files — the cross-file consistency is what makes the kernel screen impressive (aliases still work: "Meridian Pharma SA" / "meridian mexico").

## Where names hide (the ones people miss)
- [ ] .eml headers: From/To/Cc, Reply-To, Message-ID domains, Received chains
- [ ] Signatures and quoted earlier messages at the bottom of threads
- [ ] Attachment FILENAMES ("agenmo - 00100.pdf") and attachment CONTENT (COAs, POs, SDS sheets carry letterheads, stamps, addresses)
- [ ] Spreadsheets: header rows, hidden columns, extra sheets, defined names, file metadata (Author in File > Properties)
- [ ] Simplest safe route for attachments: strip binary attachments from the .eml entirely, keep only the filename reference — extraction only needs the email text today

## Keep the mess
Do NOT tidy formatting, typos, mixed currencies, or inconsistent client spellings — the mess is the demo. You're proving Loop reads reality, not clean input.

## Final check (5 min)
`grep -ri` the folder for: real company names, real people's names, real email domains, phone patterns. Then open two random files and read them as if you were the client's lawyer.
