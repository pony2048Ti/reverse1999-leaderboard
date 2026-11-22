-- ============================================================================
-- 《重返未来：1999》双榜配套迁移 SQL（心相与共鸣码扩展）
-- 说明：纯增量升级，不删除、不修改任何现有列与历史数据；老纪录保持 NULL 兼容。
-- 使用方法：在 Supabase Dashboard -> SQL Editor 粘贴后直接 Run。
-- ============================================================================

-- 1. 为鬃毛邮报投稿表与焦点闪回投稿表新增可空心相与共鸣码数组列（按 1–4 号位顺序对应 team）
ALTER TABLE public.mane_entries
  ADD COLUMN IF NOT EXISTS team_psychubes text[],
  ADD COLUMN IF NOT EXISTS team_resonance_codes text[];

ALTER TABLE public.submissions
  ADD COLUMN IF NOT EXISTS team_psychubes text[],
  ADD COLUMN IF NOT EXISTS team_resonance_codes text[];

-- 2. 基础长度校验（最多 4 名角色配置）
ALTER TABLE public.mane_entries
  DROP CONSTRAINT IF EXISTS mane_entries_team_psychubes_len,
  ADD CONSTRAINT mane_entries_team_psychubes_len
    CHECK (team_psychubes IS NULL OR coalesce(array_length(team_psychubes, 1), 0) <= 4),
  DROP CONSTRAINT IF EXISTS mane_entries_team_resonance_len,
  ADD CONSTRAINT mane_entries_team_resonance_len
    CHECK (team_resonance_codes IS NULL OR coalesce(array_length(team_resonance_codes, 1), 0) <= 4);

ALTER TABLE public.submissions
  DROP CONSTRAINT IF EXISTS submissions_team_psychubes_len,
  ADD CONSTRAINT submissions_team_psychubes_len
    CHECK (team_psychubes IS NULL OR coalesce(array_length(team_psychubes, 1), 0) <= 4),
  DROP CONSTRAINT IF EXISTS submissions_team_resonance_len,
  ADD CONSTRAINT submissions_team_resonance_len
    CHECK (team_resonance_codes IS NULL OR coalesce(array_length(team_resonance_codes, 1), 0) <= 4);

-- 3. 提示：
-- 请同步检查以下两个公开只读视图，在 SELECT 列表末尾补充导出
--   team_psychubes, team_resonance_codes
-- 使前台无需改动即可自动展示：
--   - public.mane_leaderboard （来源 public.mane_entries）
--   - public.leaderboard_records （来源 public.submissions）
-- 如需查看当前视图定义再增补字段，可运行：
--   SELECT viewname, definition FROM pg_views
--   WHERE schemaname = 'public' AND viewname IN ('mane_leaderboard', 'leaderboard_records');
