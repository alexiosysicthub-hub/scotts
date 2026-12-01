import { createClient } from '@supabase/supabase-js';

const supabaseUrl = 'https://ubxepqzyggcsscnjnrgc.supabase.co';
const supabaseAnonKey = 'sb_publishable_C6T-dWUFucJ1DTpOPzy24Q_S9E8PW5S';

export const supabase = createClient(supabaseUrl, supabaseAnonKey);
