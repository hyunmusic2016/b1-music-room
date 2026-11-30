-- 066_admin_login_id.sql : 관리자 아이디(한글 가능)로 로그인(2026-11-30 사용자 요청)
--   · settings.admin_login_id = {id:'…'}. 아이디 자체는 이 파일에 적지 않음(관리자 > 설정 > 관리자 비밀번호 변경에서 정함).
--   · 공개 admin_login_email(p_id): 아이디가 맞으면 관리자 로그인 이메일을, 아니면 null을 줌.
--     화면은 그 이메일 + 입력한 비밀번호로 Supabase 로그인을 함(비밀번호 확인은 Supabase Auth가 그대로 함).
--     아이디를 아는 사람은 관리자 이메일을 알 수 있음(비밀번호 없이는 로그인 못 함, 사용자에게 안내함).
--   · 관리자 admin_login_id(): 지금 아이디 / admin_set_login_id(p_id): 2~20자, 빈칸·@ 없이. 빈 값이면 아이디 로그인 끔.
--   · 두 번 실행해도 같음.
create or replace function public.admin_login_email(p_id text) returns text
language sql stable security definer set search_path = '' as $$
  select u.email::text
    from public.settings s, public.admins a join auth.users u on u.id = a.user_id
   where s.key = 'admin_login_id'
     and coalesce(s.value->>'id', '') <> ''
     and lower(s.value->>'id') = lower(trim(coalesce(p_id, '')))
   order by a.created_at
   limit 1
$$;

create or replace function public.admin_login_id() returns jsonb
language plpgsql stable security definer set search_path = '' as $$
begin
  if not public.is_admin() then return public.not_admin(); end if;
  return jsonb_build_object('ok', true,
    'id', coalesce((select value->>'id' from public.settings where key = 'admin_login_id'), ''));
end $$;

create or replace function public.admin_set_login_id(p_id text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare v text := trim(coalesce(p_id, ''));
begin
  if not public.is_admin() then return public.not_admin(); end if;
  if v <> '' and (char_length(v) < 2 or char_length(v) > 20 or v ~ '[[:space:]@]') then
    return public.fail('아이디는 2~20자로, 빈칸과 @ 없이 입력하십시오.'); end if;
  insert into public.settings (key, value) values ('admin_login_id', jsonb_build_object('id', v))
    on conflict (key) do update set value = excluded.value;
  perform public.audit('admin', 'admin_login_id', '{}'::jsonb);
  return jsonb_build_object('ok', true, 'id', v);
end $$;

revoke execute on function public.admin_login_email(text) from public, anon, authenticated;
grant execute on function public.admin_login_email(text) to anon, authenticated;
revoke execute on function public.admin_login_id() from public, anon, authenticated;
grant execute on function public.admin_login_id() to authenticated;
revoke execute on function public.admin_set_login_id(text) from public, anon, authenticated;
grant execute on function public.admin_set_login_id(text) to authenticated;

-- 실행 결과 확인용: 아이디가 정해져 있는지(처음에는 "없음")
select case when coalesce((select value->>'id' from public.settings where key = 'admin_login_id'), '') = ''
            then '없음' else '있음' end as "관리자 아이디";
