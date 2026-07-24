
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'generated-media',
  'generated-media',
  true,
  10485760,
  ARRAY['audio/mpeg','audio/mp3','audio/wav','audio/ogg','application/octet-stream']
) ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Public read generated media" ON storage.objects
  FOR SELECT TO anon, authenticated USING (bucket_id = 'generated-media');

CREATE POLICY "Service role can insert generated media" ON storage.objects
  FOR INSERT TO service_role WITH CHECK (bucket_id = 'generated-media');

CREATE POLICY "Service role can delete generated media" ON storage.objects
  FOR DELETE TO service_role USING (bucket_id = 'generated-media');
