-- 로컬 시험: 066(관리자 아이디 로그인) — Supabase에서는 실행하지 않음.
-- 마지막에 "모든 시험 통과(066)"가 나오면 성공입니다.
\set ON_ERROR_STOP 1
\set QUIET 1
set role anon;
select test.ok(public.admin_login_email('아무거나') is null, '아이디를 정하기 전에는 이메일을 주지 않음');
select test.ok(public.admin_login_email('') is null, '빈 아이디는 null');
select test.denied('select public.admin_set_login_id(''해커'')', '익명은 아이디를 바꿀 수 없음');
select test.denied('select public.admin_login_id()', '익명은 아이디를 볼 수 없음');
select test.denied('select * from public.settings', '익명은 설정 표를 직접 읽을 수 없음');
reset role;
set request.jwt.claims = '{"sub":"00000000-0000-0000-0000-00000000000a"}'; set role authenticated;
select test.ok((public.admin_set_login_id('관 리'))->>'msg' like '아이디는 2~20자%', '빈칸 있는 아이디는 막음');
select test.ok((public.admin_set_login_id('a@b'))->>'msg' like '아이디는 2~20자%', '@ 있는 아이디는 막음');
select test.ok((public.admin_set_login_id('가'))->>'msg' like '아이디는 2~20자%', '1자 아이디는 막음');
select test.ok((public.admin_set_login_id('  한글관리  '))->>'id' = '한글관리', '아이디 저장(앞뒤 빈칸 정리)');
select test.ok((public.admin_login_id())->>'id' = '한글관리', '관리자는 지금 아이디를 봄');
reset role; reset request.jwt.claims;
set role anon;
select test.ok(public.admin_login_email(' 한글관리 ') = 'admin@test', '맞는 아이디면 관리자 이메일');
select test.ok(public.admin_login_email('한글관') is null, '틀린 아이디면 null');
reset role;
set request.jwt.claims = '{"sub":"00000000-0000-0000-0000-00000000000a"}'; set role authenticated;
select test.ok((public.admin_set_login_id(''))->>'ok' = 'true', '빈 값으로 저장하면 아이디 로그인 끔');
reset role; reset request.jwt.claims;
select test.ok(public.admin_login_email('한글관리') is null, '끈 뒤에는 null');
\i supabase/migrations/066_admin_login_id.sql
select '모든 시험 통과(066)' as 결과;
