# 3. 서버(Supabase) 자료 (2026-12-21, 마이그레이션 066까지 실행됨)

## 바꾸기 전에 꼭
- 아래 "정의된 파일"은 그 함수를 만든 마이그레이션 번호입니다. 뒤 번호(예: 048·049·061·062)에서 **문구만 일괄로 바꾼 경우는 이 목록에 안 나올 수 있습니다.**
- 그래서 함수를 고칠 때는 **반드시 Supabase SQL Editor에서 지금 정의를 꺼내** 대화에 붙여 넣으십시오: `select pg_get_functiondef('public.함수이름'::regproc);` (같은 이름이 여럿이면 오류가 나므로 대화에 물어보십시오.)
- 꺼낸 원본은 메모장에 보관하십시오(되돌리기용).
- 새 마이그레이션 번호는 **067**부터입니다.

## 표(table)
`reservations`(예약, `by_admin`·`is_super` 칸 포함), `users`(이용자), `products`(이용권), `product_topups`, `roster`(제휴회원 명부), `rooms`, `blocked_slots`(막은 시간), `settings`(설정값: 계좌·이용료·안내 글·출입 비밀번호 등), `admins`, `login_attempts`(비밀번호 잠금), `audit_log`(기록)

## 자동 작업
- `drum-room-cleanup`(pg_cron 매일 03:10): 30일 지난 예약·만료 이용권 지우기
- 제휴회원 명부: 출석부 프로젝트가 10분마다 `roster_sync`를 부름(이 프로젝트 쪽 함수, 025)

## 화면이 부르는 서버 함수
| 함수 | 하는 일 | 정의된 파일(번호) |
|---|---|---|
| `admin_add_contact_off` | 문의 쉬는 날 추가 | 043 |
| `admin_block` | 시간 막기 | 003 |
| `admin_blocks` | 막은 시간 목록 | 003 |
| `admin_cancel` | 관리자 취소 | 003 |
| `admin_create_user` | 이용자 등록 | 003, 025, 033 |
| `admin_del_contact_off` | 쉬는 날 삭제 | 043 |
| `admin_delete_user` | 이용자 삭제 | 024 |
| `admin_door_codes` | 출입 비밀번호 보기 | 011 |
| `admin_edit_contact_off` | 쉬는 날 수정 | 044 |
| `admin_end_product` | 이용권 종료 | 003 |
| `admin_find_users` | 이름으로 찾기 | 007, 008, 015, 033 |
| `admin_link_roster` | 명부 학생 ↔ 이용자 연결 | 025 |
| `admin_login_email` | 로그인 이름 → 이메일 | 066 |
| `admin_login_id` | 로그인 이름 보기 | 066 |
| `admin_reservations` | 관리자 예약 목록 | 003, 007, 032 |
| `admin_reserve` | 관리자 예약(일반·슈퍼패스) | 003, 006, 007, 008, 010, 015, 020, 031, 033, 060 |
| `admin_roster_find` | 명부 찾기 | 025 |
| `admin_roster_list` | 명부 목록 | 052 |
| `admin_roster_status` | 명부 반영 상태 | 025 |
| `admin_roster_token` | 명부 연동 열쇠 새로 만들기 | 025 |
| `admin_set_black_reason` | 블랙 사유 | 016 |
| `admin_set_contact_hours` | 문의 시간 저장 | 042, 043 |
| `admin_set_contact_phone` | 문의 전화 저장 | 059 |
| `admin_set_door_codes` | 출입 비밀번호 저장 | 011, 028 |
| `admin_set_info_icons` | 안내 아이콘 | 058 |
| `admin_set_info_page` | 안내 글 저장 | 035, 036, 037, 038, 039, 040, 041, 053, 054, 055, 058 |
| `admin_set_info_style` | 안내 꾸미기 | 055, 056, 057 |
| `admin_set_info_title` | 안내 제목 | 046 |
| `admin_set_lobby_info` | 로비 안내 저장 | 045, 054 |
| `admin_set_login_id` | 로그인 이름 저장 | 066 |
| `admin_set_paid` | 입금 확인 | 032 |
| `admin_set_pay` | 입금 계좌 저장 | 018, 021 |
| `admin_set_prices` | 이용료 저장(정상가 포함) | 022, 023, 030, 047, 051, 065 |
| `admin_set_roster_check` | 명부 확인 켜기·끄기 | 025 |
| `admin_set_status` | 블랙리스트·휴면 등 상태 | 003, 015, 016, 020 |
| `admin_unblock` | 막기 풀기 | 003 |
| `admin_update_user` | 이용자 수정 | 003, 010, 013, 030, 033 |
| `admin_user` | 이용자 한 명 | 003 |
| `admin_users` | 이용자 목록 | 003 |
| `cancel_own` | 손님 취소 | 002, 003 |
| `contact_info` | 문의 시간 | 042, 043 |
| `contact_phone` | 문의 전화번호 | 059 |
| `info_pages` | 안내 글 | 035, 046, 055, 058 |
| `is_admin` | 관리자인지 확인 | 003 |
| `lobby_info` | 로비 안내 | 045, 054 |
| `move_own` | 손님 시간 변경 | 002, 003, 008, 010, 060 |
| `my_codes` | 출입 비밀번호(예약한 사람에게만) | 011 |
| `my_reservations` | 내 예약 보기 | 002, 003, 012, 027, 033 |
| `pay_info` | 입금 계좌 | 018 |
| `price_info` | 이용료 | 022, 030, 047, 051 |
| `product_info` | 이용권 남은 시간 | 002, 003, 017, 019, 026, 033, 060 |
| `public_board` | 공개 예약 현황(가린 이름만) | 002, 003 |
| `reserve` | 손님 예약 | 002, 003, 008, 010, 015, 020, 025, 030, 033, 060 |

`admin_`으로 시작하는 함수는 관리자 로그인 상태에서만 됩니다(`admin_login_email` 제외). 나머지는 손님(anon)도 부릅니다.
