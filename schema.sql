-- Loop · business-state schema · v0 (Crackathon)
-- Run in Supabase SQL editor before first ingest.
-- Philosophy: this is the STATE a business runs on — assembled by AI from the
-- business's own exhaust, never typed in. Keep it small today; it grows per vertical.

create table businesses (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  industry text,
  created_at timestamptz default now()
);

-- Parties the business deals with (customers, suppliers — keep one table today)
create table clients (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references businesses(id) not null,
  name text not null,               -- canonical name
  aliases text[] default '{}',      -- messy spellings seen in the wild
  country text,
  relationship text,                -- 'customer' | 'supplier' | 'partner'
  notes text,
  created_at timestamptz default now()
);

-- Commitments: orders/POs in flight (money + goods with a deadline)
create table orders (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references businesses(id) not null,
  client_id uuid references clients(id),
  ref text,                         -- PO / order number as seen in source
  description text,                 -- product, qty, terms in one line
  value_amount numeric,
  value_currency text,
  status text,                      -- 'enquiry' | 'quoted' | 'confirmed' | 'in_production' | 'shipped' | 'paid' | 'overdue'
  due_date date,
  last_activity timestamptz,
  source_refs text[] default '{}',  -- which emails/sheet rows this came from
  created_at timestamptz default now()
);

-- Conversations: what's open, who's waiting on whom
create table threads (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references businesses(id) not null,
  client_id uuid references clients(id),
  subject text,
  category text,                    -- 'client' | 'supplier' | 'logistics' | 'internal' | 'info'
  waiting_on text,                  -- 'us' | 'them' | 'closed'
  summary text,
  last_message_at timestamptz,
  source_refs text[] default '{}',
  created_at timestamptz default now()
);

-- The approval queue — the product's spine. Nothing executes without a decision.
create table pending_actions (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references businesses(id) not null,
  kind text,                        -- 'payment_reminder' | 'follow_up' | 'reply_draft' | 'flag'
  title text not null,
  rationale text,                   -- why Loop proposes this, with source refs
  draft_body text,                  -- the email/message Loop drafted
  client_id uuid references clients(id),
  order_id uuid references orders(id),
  status text default 'proposed',   -- 'proposed' | 'approved' | 'rejected'
  created_at timestamptz default now(),
  decided_at timestamptz
);

-- Generated morning briefs (kept so the demo can show history)
create table briefings (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references businesses(id) not null,
  brief_date date default current_date,
  content_md text not null,
  created_at timestamptz default now()
);
