-- store_content_embedding is SECURITY DEFINER and could be called by anyone
-- holding the public anon key via /rest/v1/rpc/store_content_embedding,
-- letting them overwrite the embedding of any content item.
-- Its only caller is the generate-embeddings edge function, which uses the
-- service_role key, so restrict EXECUTE to service_role.

REVOKE EXECUTE ON FUNCTION public.store_content_embedding(UUID, TEXT) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.store_content_embedding(UUID, TEXT) TO service_role;

-- Pin search_path so a SECURITY DEFINER function cannot be hijacked by
-- objects in a caller-controlled schema (Supabase lint 0011).
ALTER FUNCTION public.store_content_embedding(UUID, TEXT) SET search_path = public;
