-- הפעלת Row Level Security על כל הטבלאות בסכמה public.
-- רקע: התראת האבטחה של Supabase (rls_disabled_in_public) — בלי RLS, כל מי שמחזיק
-- בכתובת הפרויקט ובמפתח ה-anon יכול לקרוא, לערוך ולמחוק נתונים דרך ה-REST API הציבורי.
--
-- לא מוסיפים policies בכוונה: אף לקוח לא ניגש לטבלאות דרך ה-API של Supabase.
-- הבק ניגש דרך Prisma כבעלים של הטבלאות (בעלים לא כפופים ל-RLS), והאחסון עובד
-- עם service role. התוצאה: ה-API הציבורי חסום לגמרי, והאתר ממשיך לעבוד כרגיל.
--
-- הפקודות אידמפוטנטיות: אם RLS כבר הופעל ידנית ב-SQL Editor, ההרצה לא משנה דבר.
-- ⚠️ ה-DB ב-Supabase משותף dev+prod — להריץ `prisma migrate deploy` רק לאחר אישור מפורש.
-- ⚠️ כל טבלה חדשה במיגרציה עתידית צריכה גם היא `ENABLE ROW LEVEL SECURITY`.

ALTER TABLE "users" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "employers" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "contacts" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "jobs" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "saved_jobs" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "candidates" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "call_logs" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "job_presentations" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "placements" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "placement_events" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "reminders" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "testimonials" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "advertisements" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "partners" ENABLE ROW LEVEL SECURITY;

-- טבלת המעקב של Prisma יושבת גם היא ב-public.
ALTER TABLE IF EXISTS "_prisma_migrations" ENABLE ROW LEVEL SECURITY;
