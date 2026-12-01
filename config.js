// Supabase connection for Request Stop.
// The publishable (anon) key is safe to publish: the database only lets visitors
// add a session through submit_session() and add_answers(); it never lets them read data.
window.RS_CONFIG = {
  url: '',   // e.g. https://abcd1234.supabase.co
  key: ''    // publishable / anon key, e.g. sb_publishable_…
};
