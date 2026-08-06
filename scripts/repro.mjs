import { createClient } from '@supabase/supabase-js';

const url = process.env.SUPABASE_URL ?? 'http://127.0.0.1:54321';
const anonKey = process.env.SUPABASE_ANON_KEY;

if (!anonKey) {
  console.error('set SUPABASE_ANON_KEY (see `supabase status`)');
  process.exit(1);
}

for (const email of ['alice@acme.test', 'bob@globex.test']) {
  const supabase = createClient(url, anonKey);

  const { error: signInError } = await supabase.auth.signInWithPassword({
    email,
    password: 'password123',
  });

  if (signInError) {
    console.error(`sign-in failed for ${email}:`, signInError.message);
    process.exit(1);
  }

  const { data } = await supabase.from('notes').select('org_id,body');
  console.log(`\n${email} sees:`);
  for (const note of data ?? []) console.log(' -', note.body);
}
