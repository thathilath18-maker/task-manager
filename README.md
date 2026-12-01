# TaskFlow — ລຳດັບການຕິດຕັ້ງ
| # | ບ່ອນ | ເຮັດຫຍັງ |
|---|------|---------|
| 1 | supabase.com | New project (ຈົດ DB password) |
| 2 | Supabase → SQL Editor | ວາງ `schema.sql` → Run ຈາກນັ້ນ ວາງ `schema_v2_concurrency.sql` → Run (ຕ້ອງຕາມລຳດັບ) |
| 3 | Supabase → Authentication → Providers | ເປີດ Email (ຕອນທົດສອບ ປິດ "Confirm email" ໄດ້) |
| 4 | Supabase → Project Settings → API | Copy `Project URL` ແລະ `anon public` key (ຫ້າມໃຊ້ service_role) |
| 5 | `index.html` ແຖວ `const CFG={url:'',key:''}` (ເທິງສຸດຂອງ `<script>`) | ໃສ່ URL ແລະ key |
| 6 | ເຄື່ອງທ່ານ | ເປີດ `index.html` → ສະໝັກບັນຊີທຳອິດ = admin |
| 7 | GitHub | ສ້າງ repo → ອັບໂຫຼດ `index.html` (ແລະ sql, README) |
| 8 | GitHub → Settings → Pages | Deploy from branch `main` / root → ໄດ້ URL ເວັບ |
| 9 | Supabase → Authentication → URL Configuration | Site URL = URL GitHub Pages |
| 10 | Supabase → Authentication → Users → Invite | ເຊີນທີມ; ແລ້ວປິດ "Allow new users to sign up"; admin ຕັ້ງ Role ທີ່ໜ້າ "ສະມາຊິກ" |
ທົດສອບ 2 ຄົນແກ້ພ້ອມກັນ: ເປີດ 2 browser ຄົນລະບັນຊີ → ເປີດແກ້ໄຂວຽກດຽວກັນ → ຄົນທຳອິດບັນທຶກ → ຄົນທີສອງຈະເຫັນແຖບເຕືອນ ແລະ ຖ້າບັນທຶກຈະຖືກປະຕິເສດ.
