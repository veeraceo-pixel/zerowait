-- ============================================================
-- skipQs — Timer banner fix (run ONCE in Supabase SQL Editor)
--
-- queue-recalc.sql's trigger writes to queues.position, but that
-- column was never created. Every time a customer was completed,
-- cancelled or marked no-show, the trigger raised
--   column "position" of relation "queues" does not exist
-- which rolls back the status change itself, so buttons like
-- Finish / Leave appeared to do nothing and timers never updated.
-- ============================================================
ALTER TABLE public.queues ADD COLUMN IF NOT EXISTS position INT;
ALTER TABLE public.queues ADD COLUMN IF NOT EXISTS estimated_time TIMESTAMPTZ;

-- Realtime updates drive the live banner
ALTER TABLE public.queues REPLICA IDENTITY FULL;
DO $$ BEGIN
  BEGIN ALTER PUBLICATION supabase_realtime ADD TABLE public.queues;      EXCEPTION WHEN duplicate_object THEN NULL; END;
  BEGIN ALTER PUBLICATION supabase_realtime ADD TABLE public.providers;   EXCEPTION WHEN duplicate_object THEN NULL; END;
  BEGIN ALTER PUBLICATION supabase_realtime ADD TABLE public.departments; EXCEPTION WHEN duplicate_object THEN NULL; END;
END $$;
