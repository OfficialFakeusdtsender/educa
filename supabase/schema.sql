-- ============================================================
-- SECTION: SCHEMA
-- ============================================================

--
-- PostgreSQL database dump
--


-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA IF NOT EXISTS "public";


--
-- Name: SCHEMA "public"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA "public" IS 'standard public schema';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";


--
-- Name: EXTENSION "pgcrypto"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "pgcrypto" IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";


--
-- Name: EXTENSION "supabase_vault"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "supabase_vault" IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "extensions";


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = "heap";

--
-- Name: novel_questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS "public"."novel_questions" (
    "id" integer NOT NULL,
    "novel_id" integer NOT NULL,
    "question" "text" NOT NULL,
    "option_a" "text" NOT NULL,
    "option_b" "text" NOT NULL,
    "option_c" "text" NOT NULL,
    "option_d" "text" NOT NULL,
    "correct_option" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"(),
    "explanation" "text",
    CONSTRAINT "novel_questions_correct_option_check" CHECK (("correct_option" = ANY (ARRAY['A'::"text", 'B'::"text", 'C'::"text", 'D'::"text"])))
);


--
-- Name: novel_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS "public"."novel_questions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: novel_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."novel_questions_id_seq" OWNED BY "public"."novel_questions"."id";


--
-- Name: novels; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS "public"."novels" (
    "id" integer NOT NULL,
    "title" "text" NOT NULL,
    "genre" "text" NOT NULL,
    "content" "text" NOT NULL,
    "cover_emoji" "text" DEFAULT '📖'::"text",
    "reading_time_minutes" integer DEFAULT 5,
    "created_at" timestamp with time zone DEFAULT "now"()
);


--
-- Name: novels_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS "public"."novels_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: novels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."novels_id_seq" OWNED BY "public"."novels"."id";


--
-- Name: quiz_levels; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS "public"."quiz_levels" (
    "id" integer NOT NULL,
    "level_number" integer NOT NULL,
    "title" "text" NOT NULL,
    "description" "text",
    "created_at" timestamp with time zone DEFAULT "now"()
);


--
-- Name: quiz_levels_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS "public"."quiz_levels_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quiz_levels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."quiz_levels_id_seq" OWNED BY "public"."quiz_levels"."id";


--
-- Name: quiz_questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS "public"."quiz_questions" (
    "id" integer NOT NULL,
    "level_id" integer NOT NULL,
    "question" "text" NOT NULL,
    "option_a" "text" NOT NULL,
    "option_b" "text" NOT NULL,
    "option_c" "text" NOT NULL,
    "option_d" "text" NOT NULL,
    "correct_option" "text" NOT NULL,
    "explanation" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    CONSTRAINT "quiz_questions_correct_option_check" CHECK (("correct_option" = ANY (ARRAY['A'::"text", 'B'::"text", 'C'::"text", 'D'::"text"])))
);


--
-- Name: quiz_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS "public"."quiz_questions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quiz_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."quiz_questions_id_seq" OWNED BY "public"."quiz_questions"."id";


--
-- Name: user_progress; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS "public"."user_progress" (
    "id" integer NOT NULL,
    "device_id" "text" NOT NULL,
    "quiz_level_id" integer,
    "quiz_score" integer DEFAULT 0,
    "quiz_total" integer DEFAULT 0,
    "quiz_completed_at" timestamp with time zone,
    "novel_id" integer,
    "novel_score" integer DEFAULT 0,
    "novel_total" integer DEFAULT 0,
    "novel_completed_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"()
);


--
-- Name: user_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS "public"."user_progress_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."user_progress_id_seq" OWNED BY "public"."user_progress"."id";


--
-- Name: novel_questions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."novel_questions" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."novel_questions_id_seq"'::"regclass");


--
-- Name: novels id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."novels" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."novels_id_seq"'::"regclass");


--
-- Name: quiz_levels id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."quiz_levels" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."quiz_levels_id_seq"'::"regclass");


--
-- Name: quiz_questions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."quiz_questions" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."quiz_questions_id_seq"'::"regclass");


--
-- Name: user_progress id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."user_progress" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."user_progress_id_seq"'::"regclass");


--
-- Name: novel_questions novel_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'novel_questions_pkey'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."novel_questions"
    ADD CONSTRAINT "novel_questions_pkey" PRIMARY KEY ("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novels novels_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'novels_pkey'
      AND n.nspname = 'public'
      AND c.relname = 'novels'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."novels"
    ADD CONSTRAINT "novels_pkey" PRIMARY KEY ("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels quiz_levels_level_number_key; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'quiz_levels_level_number_key'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."quiz_levels"
    ADD CONSTRAINT "quiz_levels_level_number_key" UNIQUE ("level_number");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels quiz_levels_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'quiz_levels_pkey'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."quiz_levels"
    ADD CONSTRAINT "quiz_levels_pkey" PRIMARY KEY ("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions quiz_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'quiz_questions_pkey'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."quiz_questions"
    ADD CONSTRAINT "quiz_questions_pkey" PRIMARY KEY ("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress user_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'user_progress_pkey'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."user_progress"
    ADD CONSTRAINT "user_progress_pkey" PRIMARY KEY ("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: idx_novel_questions_novel; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX IF NOT EXISTS "idx_novel_questions_novel" ON "public"."novel_questions" USING "btree" ("novel_id");


--
-- Name: idx_quiz_questions_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX IF NOT EXISTS "idx_quiz_questions_level" ON "public"."quiz_questions" USING "btree" ("level_id");


--
-- Name: idx_user_progress_device; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX IF NOT EXISTS "idx_user_progress_device" ON "public"."user_progress" USING "btree" ("device_id");


--
-- Name: novel_questions novel_questions_novel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'novel_questions_novel_id_fkey'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."novel_questions"
    ADD CONSTRAINT "novel_questions_novel_id_fkey" FOREIGN KEY ("novel_id") REFERENCES "public"."novels"("id") ON DELETE CASCADE;
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions quiz_questions_level_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'quiz_questions_level_id_fkey'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."quiz_questions"
    ADD CONSTRAINT "quiz_questions_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "public"."quiz_levels"("id") ON DELETE CASCADE;
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress user_progress_novel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'user_progress_novel_id_fkey'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."user_progress"
    ADD CONSTRAINT "user_progress_novel_id_fkey" FOREIGN KEY ("novel_id") REFERENCES "public"."novels"("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress user_progress_quiz_level_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    JOIN pg_class c ON c.oid = con.conrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE con.conname = 'user_progress_quiz_level_id_fkey'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
ALTER TABLE ONLY "public"."user_progress"
    ADD CONSTRAINT "user_progress_quiz_level_id_fkey" FOREIGN KEY ("quiz_level_id") REFERENCES "public"."quiz_levels"("id");
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress Anon can insert progress; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anon can insert progress'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anon can insert progress" ON "public"."user_progress" FOR INSERT TO "anon" WITH CHECK (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress Anon can read own progress; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anon can read own progress'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anon can read own progress" ON "public"."user_progress" FOR SELECT TO "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress Anon can update own progress; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anon can update own progress'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anon can update own progress" ON "public"."user_progress" FOR UPDATE TO "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novel_questions Anyone can read novel questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anyone can read novel questions'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anyone can read novel questions" ON "public"."novel_questions" FOR SELECT TO "authenticated", "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novels Anyone can read novels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anyone can read novels'
      AND n.nspname = 'public'
      AND c.relname = 'novels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anyone can read novels" ON "public"."novels" FOR SELECT TO "authenticated", "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels Anyone can read quiz levels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anyone can read quiz levels'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anyone can read quiz levels" ON "public"."quiz_levels" FOR SELECT TO "authenticated", "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions Anyone can read quiz questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Anyone can read quiz questions'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "Anyone can read quiz questions" ON "public"."quiz_questions" FOR SELECT TO "authenticated", "anon" USING (true);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novel_questions No anon delete novel questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon delete novel questions'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon delete novel questions" ON "public"."novel_questions" FOR DELETE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novels No anon delete novels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon delete novels'
      AND n.nspname = 'public'
      AND c.relname = 'novels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon delete novels" ON "public"."novels" FOR DELETE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: user_progress No anon delete progress; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon delete progress'
      AND n.nspname = 'public'
      AND c.relname = 'user_progress'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon delete progress" ON "public"."user_progress" FOR DELETE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels No anon delete quiz levels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon delete quiz levels'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon delete quiz levels" ON "public"."quiz_levels" FOR DELETE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions No anon delete quiz questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon delete quiz questions'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon delete quiz questions" ON "public"."quiz_questions" FOR DELETE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novel_questions No anon insert novel questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon insert novel questions'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon insert novel questions" ON "public"."novel_questions" FOR INSERT TO "anon" WITH CHECK (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novels No anon insert novels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon insert novels'
      AND n.nspname = 'public'
      AND c.relname = 'novels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon insert novels" ON "public"."novels" FOR INSERT TO "anon" WITH CHECK (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels No anon insert quiz levels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon insert quiz levels'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon insert quiz levels" ON "public"."quiz_levels" FOR INSERT TO "anon" WITH CHECK (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions No anon insert quiz questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon insert quiz questions'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon insert quiz questions" ON "public"."quiz_questions" FOR INSERT TO "anon" WITH CHECK (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novel_questions No anon update novel questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon update novel questions'
      AND n.nspname = 'public'
      AND c.relname = 'novel_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon update novel questions" ON "public"."novel_questions" FOR UPDATE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novels No anon update novels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon update novels'
      AND n.nspname = 'public'
      AND c.relname = 'novels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon update novels" ON "public"."novels" FOR UPDATE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_levels No anon update quiz levels; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon update quiz levels'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_levels'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon update quiz levels" ON "public"."quiz_levels" FOR UPDATE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: quiz_questions No anon update quiz questions; Type: POLICY; Schema: public; Owner: -
--

DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'No anon update quiz questions'
      AND n.nspname = 'public'
      AND c.relname = 'quiz_questions'
  ) THEN
    EXECUTE $pg_schema_sql$
CREATE POLICY "No anon update quiz questions" ON "public"."quiz_questions" FOR UPDATE TO "anon" USING (false);
$pg_schema_sql$;
  END IF;
END
$pg_schema_restore$;


--
-- Name: novel_questions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE "public"."novel_questions" ENABLE ROW LEVEL SECURITY;

--
-- Name: novels; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE "public"."novels" ENABLE ROW LEVEL SECURITY;

--
-- Name: quiz_levels; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE "public"."quiz_levels" ENABLE ROW LEVEL SECURITY;

--
-- Name: quiz_questions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE "public"."quiz_questions" ENABLE ROW LEVEL SECURITY;

--
-- Name: user_progress; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE "public"."user_progress" ENABLE ROW LEVEL SECURITY;

--
-- PostgreSQL database dump complete
--




-- ============================================================
-- SECTION: DIFF FILTER OBJECTS
-- ============================================================
-- Objects that match diff-filter.json but cannot be represented
-- precisely by pg_dump --filter.

-- policy: "Public read generated media" on storage.objects
DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Public read generated media'
      AND n.nspname = 'storage'
      AND c.relname = 'objects'
  ) THEN
    EXECUTE 'CREATE POLICY "Public read generated media" ON storage.objects AS PERMISSIVE FOR SELECT TO anon, authenticated USING ((bucket_id = ''generated-media''::text));';
  END IF;
END
$pg_schema_restore$;
-- policy: "Service role can delete generated media" on storage.objects
DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Service role can delete generated media'
      AND n.nspname = 'storage'
      AND c.relname = 'objects'
  ) THEN
    EXECUTE 'CREATE POLICY "Service role can delete generated media" ON storage.objects AS PERMISSIVE FOR DELETE TO service_role USING ((bucket_id = ''generated-media''::text));';
  END IF;
END
$pg_schema_restore$;
-- policy: "Service role can insert generated media" on storage.objects
DO $pg_schema_restore$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy pol
    JOIN pg_class c ON c.oid = pol.polrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE pol.polname = 'Service role can insert generated media'
      AND n.nspname = 'storage'
      AND c.relname = 'objects'
  ) THEN
    EXECUTE 'CREATE POLICY "Service role can insert generated media" ON storage.objects AS PERMISSIVE FOR INSERT TO service_role WITH CHECK ((bucket_id = ''generated-media''::text));';
  END IF;
END
$pg_schema_restore$;

-- ============================================================
-- SECTION: STORAGE BUCKETS DATA
-- ============================================================

INSERT INTO "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type") VALUES ('generated-media', 'generated-media', NULL, '2026-07-24 13:44:50.989608+00', '2026-07-24 13:44:50.989608+00', 'true', 'false', '10485760', '{audio/mpeg,audio/mp3,audio/wav,audio/ogg,application/octet-stream}', NULL, 'STANDARD') ON CONFLICT ("id") DO UPDATE SET "name" = EXCLUDED."name", "owner" = EXCLUDED."owner", "created_at" = EXCLUDED."created_at", "updated_at" = EXCLUDED."updated_at", "public" = EXCLUDED."public", "avif_autodetection" = EXCLUDED."avif_autodetection", "file_size_limit" = EXCLUDED."file_size_limit", "allowed_mime_types" = EXCLUDED."allowed_mime_types", "owner_id" = EXCLUDED."owner_id", "type" = EXCLUDED."type";

-- ============================================================
-- SECTION: CRON JOBS
-- ============================================================
-- 用户自定义 pg_cron 任务。

