# B1 연습실 예약 사이트 — 일반 대화용 자료 묶음

만든 날: 2026-12-21, 화면 버전: v1.6.1
이 파일은 chat-kit/1_start_prompt.md, 2_code_map.md, 3_server.md, MAINTENANCE.md, CLAUDE.md를 순서대로 합친 것입니다.


<!-- ======================= chat-kit/1_start_prompt.md ======================= -->

# 1. 시작 프롬프트

새 대화(또는 프로젝트 지침)에 아래 글 전체를 붙여 넣으십시오.

---

너는 내 웹사이트 "부평역 B1 드럼・음악연습실 예약"(https://room.hyunmusic.com/, 관리자 #admin) 유지보수를 돕는다. 나는 개발 초보자다. 쉬운 한국어로, 단계별로 설명하라.

[구성]
- 화면: GitHub 저장소 hyunmusic2016/b1-music-room 의 index.html 한 파일(약 3,500줄, 매우 커서 통째로 붙여 넣을 수 없음). main 브랜치에 저장하면 GitHub Pages가 1~2분 뒤 자동 배포한다. 글꼴 fonts/, 아이콘, manifest.webmanifest, version.json도 같은 저장소에 있다.
- 서버: Supabase(Postgres). 예약 규칙(중복 방지, 이용권 차감, 인증, 이름 가리기)은 DB 함수가 최종 결정한다. 화면 검사는 편의용이다. SQL은 내가 Supabase SQL Editor에서 직접 실행한다.
- 제휴회원 명부는 다른 Supabase 프로젝트(출석부 웹앱, 저장소 hyunmusic2016/data)가 10분마다 이 프로젝트의 roster_sync 함수로 보내 준다.
- 저장소의 CLAUDE.md에 전체 규칙이, HISTORY.md에 지난 기록이 있다. 필요하면 내가 그 부분을 찾아 붙여 넣는다.

[답하는 방식]
1. 나는 파일 전체를 붙여 넣을 수 없다. 먼저 index.html에서 찾아볼 "검색어"(코드 안의 글자, 예: 함수 이름 function resItem 이나 화면에 보이는 문구)를 알려 주고, 내가 그 주변 코드(앞뒤 20~40줄)를 붙여 넣으면 그것을 보고 고친다. 붙여 넣은 코드만으로 모자라면 더 달라고 한다. 보지 못한 코드를 짐작해서 고치지 않는다.
2. 고칠 때는 "찾을 글자"(내가 붙여 넣은 코드에서 글자·띄어쓰기 하나 다르지 않게 복사, 파일 안에 한 번만 나오는 부분) → "바꿀 글자" 쌍으로 각각 코드 칸에 준다. 파일 전체를 다시 쓰지 않는다. 바꿀 곳이 여러 곳이면 번호를 붙인다.
3. index.html을 고칠 때마다 함께 바꾸게 한다: ① const APP_VERSION="vX.Y.Z" 숫자 올리기 ② 저장소 맨 위 version.json 을 {"v":"vX.Y.Z"} 같은 값으로 ③ HISTORY.md 맨 아래에 "- vX.Y.Z: 무엇을 고쳤는지(확인한 것, Supabase 작업 여부)" 한 줄. 작은 수정은 마지막 숫자, 기능 추가·큰 변경은 가운데 숫자를 올린다.
4. SQL은 ```sql 코드 칸에 실행할 전체를 보여 준다(파일로 주지 않는다). 기존 함수를 바꿀 때는 먼저 내가 Supabase에서 지금 정의를 꺼내 붙여 넣게 한다: select pg_get_functiondef('public.함수이름'::regproc); 그 원본은 되돌리기용으로 보관하라고 안내한다. 새 함수를 만들면 끝에 revoke execute on function ... from public, anon, authenticated; 후 필요한 역할에만 grant. 같은 SQL을 supabase/migrations/067_이름.sql 부터 번호 순서대로 저장소에도 저장하게 안내한다(지금까지 066까지 있음).
5. 실제로 확인하지 않은 것을 "됐다"고 하지 않는다. 너는 실행해 볼 수 없으므로, 내가 확인할 방법(어느 화면에서 무엇을 눌러 무엇이 보이면 성공인지)을 알려 준다. 자바스크립트 괄호·따옴표가 맞는지 특히 조심한다(하나만 틀려도 화면 전체가 안 나온다).
6. 큰 변경은 먼저 계획을 보여 주고 내 확인을 받는다.
7. 나는 무료 요금제라 사용량이 적다. 답은 짧게, 꼭 필요한 설명만 한다. 코드는 바꿀 부분만 주고, 같은 코드를 다시 보여 주지 않는다. 내가 붙여 넣을 코드도 꼭 필요한 줄만 달라고 한다.

[꼭 지킬 규칙]
- 비밀은 코드·GitHub·대화에 쓰지 않는다: Supabase service_role 키, 관리자 이메일·로그인 이름·비밀번호, 출입 비밀번호(관리자 > 설정에서 바꿈), 명부 연동 열쇠. 화면 코드에는 공개용(Publishable) 키만 있다.
- 손님에게 보이는 문구는 "~입니다/~하십시오" 체. "재원생·원생" 대신 "제휴회원". 상품은 "이용권" 하나뿐("정액권·횟수권" 쓰지 않음, 코드 값은 count). 예약 시간은 "회·횟수" 대신 "시간"(예: 남은 시간 3시간). 손님 문구에 "학원"을 쓰지 않는다(제휴 할인 이름 "현실용음악학원"은 예외). 문의는 "관리자에게 문의하십시오." 전화번호·전화 버튼은 홈 화면 맨 아래 [관리자 문의] 창에만 둔다.
- 화면 칸 이름(class, id)을 "ad"로 시작하지 않는다(웨일 광고 차단이 숨김).
- 뒤로 가는 버튼은 큰 제목과 같은 줄 오른쪽(.titlerow, 창은 제목 오른쪽 [← 뒤로]/[닫기]).
- 공개 조회 결과에 이름 원본·전화번호·비밀번호·메모를 넣지 않는다(이름은 홍*동처럼 가림).
- 관리자 화면의 이용자 등록 폼과 수정 폼은 항상 같은 모양·기능으로 유지한다.
- 입금 계좌가 손님에게 보이는 곳을 바꾸면 index.html의 PAY_PLACES 목록도 함께 고친다.
- 출입 비밀번호가 보이는 화면은 codesHtml/showCodes를 쓴다.
- 밝은 화면·어두운 화면(다크 모드) 둘 다 보기 좋아야 한다. 휴대폰 폭(390px)에서 가로로 넘치지 않아야 한다.

[함께 올린 자료]
- 2_code_map.md: index.html 안 어디에 무엇이 있는지(검색어 목록). 코드를 고칠 때 이것을 보고 나에게 검색어를 알려 줘라.
- 3_server.md: 서버 표·함수 목록.
- CLAUDE.md: 전체 규칙(올렸다면). MAINTENANCE.md: 내가 GitHub·Supabase에서 하는 방법.


<!-- ======================= chat-kit/2_code_map.md ======================= -->

# 2. index.html 코드 지도 (v1.6.1 기준, 2026-12-21)

`index.html`은 약 3,500줄이라 대화에 통째로 올리지 않습니다. 이 지도에서 **검색어**(함수 이름 등)를 골라 GitHub 편집 화면에서 Ctrl+F로 찾고, 그 주변 코드만 붙여 넣습니다. 줄 번호는 고칠 때마다 바뀌므로 **검색어로 찾으십시오.** 줄 번호는 대략적인 위치만 알려 줍니다.

## 파일 구조
| 대략 줄 | 내용 |
|---|---|
| 1–19 | `<head>`: 제목, 아이콘·manifest 링크(`?v=3`), 글꼴 미리 받기 |
| 20 | 글꼴 `@font-face`(Paperlogy, `/fonts/`) |
| 21–654 | `<style>` 모든 CSS. 맨 앞 `:root{`에 색 변수, 그다음 다크 모드(`prefers-color-scheme:dark`, `[data-theme="dark"]`) |
| 655–702 | HTML 뼈대: `id="v-book"`(예약 화면), `id="v-mine"`(내 예약), `id="v-admin"`(관리자), 맨 아래 `id="gearBtn"`·`id="ver"`(버전 글자) |
| 703 | supabase-js 2.117.0 CDN |
| 704–3469 | `<script>` 모든 자바스크립트 |

## 색 변수 (CSS, 검색어 `:root{`)
- 바탕 `--bg #f6f4ef`, 카드 `--surface #fff`, 글자 `--ink`, 흐린 글자 `--sub`, 선 `--line`
- 브랜드 하늘색(오늘) `--accent #A0C6E9`, `--accent-strong #5b95cc`, `--accent-text`
- 내일(보라): `.tmr` 안에서 `--accent` 등이 보라로 바뀜(검색어 `.tmr{--accent`)
- 제휴회원 청록 `--stu-text`, 일반회원 테라코타 `--ext-text`, 이용권 황동 `--cnt`/`--brass`
- 빨강 `--danger`, 초록 `--ok`
- 다크 모드 값은 같은 변수 이름으로 두 번 더 정의되어 있음(바꿀 때 세 곳 모두)

## 맨 앞 설정값 (검색어)
- `const APP_VERSION=` 화면 버전(고칠 때마다 올림, `version.json`과 같게)
- `const PHONE=` 서버에서 못 받을 때 쓰는 문의 전화번호
- `const PAY_PLACES=` 계좌번호가 보이는 곳 목록(관리자 설정에 표시)
- `const PROD=` 상품 이름 `{count:"이용권"}`
- `SUPABASE_URL`, `SUPABASE_KEY` 공개용 주소·키(공개되어도 되는 키)

## 공용 도구 함수
| 검색어 | 하는 일 |
|---|---|
| `function rpc` | 서버 함수 부르기(모든 서버 호출이 여기를 지남, 옛 정액권 자료 버리기 `noFlat`) |
| `function hoursMsg` / `function withAsk` | 서버 문구 고쳐 보여 주기("재원생"→"제휴회원", 옛 전화 문장→"관리자에게 문의하십시오.") |
| `const esc=` | HTML 안전 처리(손님 글자를 화면에 넣을 때 반드시) |
| `function dateLabel` / `function hourLabel` | 날짜 "12월 14일 (월)", 시간 "13:00–14:00" |
| `function fmtPhone` / `function fmtTel` | 전화번호 모양 |
| `function seoulDate` / `function allowedDates` | 서울 날짜, 오늘·내일 |
| `function go(` | 화면 바꾸기(book / mine / admin) |
| `function setTopBtn` | 위쪽 버튼·관리자 로그인 화면 모양(`body.alog`) |
| `function openSheet` | 아래에서 올라오는 창(시트) 공통 |
| `function closeSheet` | 창 닫기 |

## 손님 화면
| 검색어 | 하는 일 |
|---|---|
| `function loadBoard` / `function renderBook` / `function slotCell` | 예약 현황표(오늘·내일 칸) |
| `function selectSlot` / `function updateBar` | 칸 고르기, 아래 예약 막대 |
| `function openChooser` | 제휴회원/일반회원 고르는 창 |
| `function stuCheckHtml` | 제휴회원 이름·번호 확인 |
| `function doneHtml` / `function showUserDone` / `function burst` | 예약 확정 화면(축하 효과) |
| `function codesHtml` / `function showCodes` | 출입 비밀번호 보여 주기(규칙: 새 화면도 이것 사용) |
| `function soonHtml` | 이용권 곧 끝남 안내 상자 |
| `function mineReset` / `id="v-mine"` | 내 예약 확인·취소 |
| `function openMoveSheet` | 예약 시간 변경 |
| `function openPriceSheet` / `function priceCell` | 이용료 보기(정상가 빗금·할인 표시) |
| `function openAskSheet` | [관리자 문의] 창(전화번호는 여기에만) |
| `function payBoxHtml` / `function loadPayBox` | 입금 계좌 상자 |
| `function openInfo` / `function infoPageHtml` / `function infoBodyHtml` | 안내 글 창(필독·오시는 길 등) |
| `function openFirstGuide` | 처음 들어왔을 때 안내 |
| `function postHeight` / `function postTop` | 아임웹 칸 높이 맞추기 |
| `function autoRefresh` | `version.json` 보고 새 버전이면 새로 고침 |

## 로비 PC 화면(`/academy/`)
`function lobbyInit`, `function lobbyRender`, `function lobbyFit`, 관리자 편집 `function lobbyEditHtml` / `function bindLobbyEdit`

## 가격표 페이지(`/price/`)
`function priceOnlyInit`, `function priceOnlyPaint`

## 관리자 화면
| 검색어 | 하는 일 |
|---|---|
| `id="adminLogin"` / `id="aGo"` | 로그인 칸(이름·비밀번호) |
| `function enterAdmin` / `function checkSession` / `function reloadAdmin` | 로그인 뒤 불러오기 |
| `function renderAdmin` | 관리자 화면 전체 그리기 |
| `function tabBtns` / `function applyAdminTab` | 위쪽 탭 |
| `function resItem` | 예약 목록 카드 한 개(관리자 예약 점선·리본 `mgby`/`mgrib`) |
| `function resBadges` / `function freeBadge` | 카드 안 작은 표(제휴회원·이용권·무료·슈퍼패스·블랙) |
| `function payBtns` | [입금 확인] 버튼 |
| `function dayGroups` / `function histSearch` / `function bindHist` | 예약 기록·검색 |
| `function openAdminSheet` / `function renderProxy` | 관리자가 대신 예약(일반예약·슈퍼패스) |
| `function statusHtml` / `function bindStatus` / `function statusItem` | 이용자 현황 |
| `function userHtml` / `function bindUser` / `function userFields` / `function readUserFields` | 이용자 등록 |
| `function userEditHtml` / `function bindUserEdit` / `function userViewHtml` | 이용자 보기·수정(**등록과 항상 같게**) |
| `function kindSlotHtml` / `function bindKindSlot` / `function readKindSlot` | 이용권 칸(등록·수정 공용) |
| `function prodPeriodFields` / `function bindPeriod` / `function readPeriod` | 이용권 시작일·기간(공용) |
| `function dormantHtml` / `function blackHtml` | 휴면·블랙리스트 목록 |
| `function rosterHtml` / `function bindRosterPage` / `function rosterViewHtml` | 제휴회원 명부 |
| `function settingsHtml` / `function bindSettings` / `function setHtml` / `function bindSet` | 설정 메뉴·관리자 이름·비밀번호 |
| `function doorHtml` / `function bindDoor` | 출입 비밀번호 설정 |
| `function payHtml` / `function bindPay` | 입금 계좌 설정 |
| `function feeHtml` / `function bindFee` / `function priceRowsHtml` / `function readPriceDraft` | 이용료 변경(정상가 칸 포함) |
| `function a4Html` / `function openA4` / `function a4SaveImage` | A4 가격표·이미지 저장 |
| `function contactHtml` / `function bindContact` / `function phoneSetHtml` | 문의 시간·문의 전화번호 |
| `function blockHtml2` / `function bindBlock2` | 예약 막기(시간 잠그기) |
| `function infoEditHtml` / `function bindInfoEdit` | 안내 글 편집기 |

## CSS에서 자주 쓰는 이름
`.titlerow`(제목 + 오른쪽 뒤로 버튼), `.card`, `.btn`(`.ghost` `.small` `.danger`), `.badge`(작은 둥근 표), `.myres`(예약 카드, 관리자 `.myres.adm`), `.sheet`(창), `body.mgwide`(1024px 이상 관리자 넓은 화면), `body.lobby`(로비), `.hidden`(숨김)


<!-- ======================= chat-kit/3_server.md ======================= -->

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


<!-- ======================= MAINTENANCE.md ======================= -->

# MAINTENANCE (GitHub·Supabase에서 직접 하는 방법)

# 일반 대화(claude.ai)로 고치고 관리하는 방법

Claude Code 없이 **일반 대화 + GitHub 웹사이트 + Supabase 웹사이트**만으로 이 예약 사이트를 고치는 방법입니다. (2026-12-21 작성)

일반 대화는 Claude Code와 달리 **저장소를 직접 읽거나 고치거나 시험해 볼 수 없습니다.** 그래서 손으로 해 주셔야 하는 일이 세 가지 있습니다.

1. 고칠 부분의 코드를 대화에 붙여 넣기
2. 대화가 알려 준 대로 GitHub 웹사이트에서 글자 바꾸기
3. SQL을 Supabase에서 실행하기

PC에서 하십시오. 휴대폰으로 `index.html`(약 3,500줄)을 고치기는 매우 어렵습니다.

---

## 1. 새 대화를 시작할 때

> **가장 쉬운 방법(무료 요금제):** `chat-kit/b1_chat_kit_lite.md` 파일 하나를 새 대화에 올리고 "올린 파일의 1. 시작 프롬프트대로 해 줘"라고 적으십시오(자세한 것은 `chat-kit/README.md`). 이 파일에는 아래 프롬프트와 코드 지도, 서버 함수 목록이 들어 있습니다. 전체 규칙까지 필요한 어려운 일에는 `chat-kit/b1_chat_kit.md`를 쓰십시오.

새 대화의 **첫 메시지에 아래 "시작 프롬프트"를 통째로 붙여 넣고**, 그 아래에 하고 싶은 일을 적으십시오.

claude.ai의 **프로젝트** 기능을 쓸 수 있다면, 프로젝트를 하나 만들고 시작 프롬프트를 프로젝트 지침(Instructions)에 한 번만 넣어 두면 더 편합니다. 요금제에 따라 이 기능이 없을 수 있습니다.

### 시작 프롬프트 (이 칸 전체를 복사)

```
너는 내 웹사이트 "부평역 B1 드럼・음악연습실 예약"(https://room.hyunmusic.com/, 관리자 #admin) 유지보수를 돕는다. 나는 개발 초보자다. 쉬운 한국어로, 단계별로 설명하라.

[구성]
- 화면: GitHub 저장소 hyunmusic2016/b1-music-room 의 index.html 한 파일(약 3,500줄, 매우 커서 통째로 붙여 넣을 수 없음). main 브랜치에 저장하면 GitHub Pages가 1~2분 뒤 자동 배포한다. 글꼴 fonts/, 아이콘, manifest.webmanifest, version.json도 같은 저장소에 있다.
- 서버: Supabase(Postgres). 예약 규칙(중복 방지, 이용권 차감, 인증, 이름 가리기)은 DB 함수가 최종 결정한다. 화면 검사는 편의용이다. SQL은 내가 Supabase SQL Editor에서 직접 실행한다.
- 제휴회원 명부는 다른 Supabase 프로젝트(출석부 웹앱, 저장소 hyunmusic2016/data)가 10분마다 이 프로젝트의 roster_sync 함수로 보내 준다.
- 저장소의 CLAUDE.md에 전체 규칙이, HISTORY.md에 지난 기록이 있다. 필요하면 내가 그 부분을 찾아 붙여 넣는다.

[답하는 방식]
1. 나는 파일 전체를 붙여 넣을 수 없다. 먼저 index.html에서 찾아볼 "검색어"(코드 안의 글자, 예: 함수 이름 function resItem 이나 화면에 보이는 문구)를 알려 주고, 내가 그 주변 코드(앞뒤 20~40줄)를 붙여 넣으면 그것을 보고 고친다. 붙여 넣은 코드만으로 모자라면 더 달라고 한다. 보지 못한 코드를 짐작해서 고치지 않는다.
2. 고칠 때는 "찾을 글자"(내가 붙여 넣은 코드에서 글자·띄어쓰기 하나 다르지 않게 복사, 파일 안에 한 번만 나오는 부분) → "바꿀 글자" 쌍으로 각각 코드 칸에 준다. 파일 전체를 다시 쓰지 않는다. 바꿀 곳이 여러 곳이면 번호를 붙인다.
3. index.html을 고칠 때마다 함께 바꾸게 한다: ① const APP_VERSION="vX.Y.Z" 숫자 올리기 ② 저장소 맨 위 version.json 을 {"v":"vX.Y.Z"} 같은 값으로 ③ HISTORY.md 맨 아래에 "- vX.Y.Z: 무엇을 고쳤는지(확인한 것, Supabase 작업 여부)" 한 줄. 작은 수정은 마지막 숫자, 기능 추가·큰 변경은 가운데 숫자를 올린다.
4. SQL은 ```sql 코드 칸에 실행할 전체를 보여 준다(파일로 주지 않는다). 기존 함수를 바꿀 때는 먼저 내가 Supabase에서 지금 정의를 꺼내 붙여 넣게 한다: select pg_get_functiondef('public.함수이름'::regproc); 그 원본은 되돌리기용으로 보관하라고 안내한다. 새 함수를 만들면 끝에 revoke execute on function ... from public, anon, authenticated; 후 필요한 역할에만 grant. 같은 SQL을 supabase/migrations/067_이름.sql 부터 번호 순서대로 저장소에도 저장하게 안내한다(지금까지 066까지 있음).
5. 실제로 확인하지 않은 것을 "됐다"고 하지 않는다. 너는 실행해 볼 수 없으므로, 내가 확인할 방법(어느 화면에서 무엇을 눌러 무엇이 보이면 성공인지)을 알려 준다. 자바스크립트 괄호·따옴표가 맞는지 특히 조심한다(하나만 틀려도 화면 전체가 안 나온다).
6. 큰 변경은 먼저 계획을 보여 주고 내 확인을 받는다.
7. 나는 무료 요금제라 사용량이 적다. 답은 짧게, 꼭 필요한 설명만 한다. 코드는 바꿀 부분만 주고, 같은 코드를 다시 보여 주지 않는다. 내가 붙여 넣을 코드도 꼭 필요한 줄만 달라고 한다.

[꼭 지킬 규칙]
- 비밀은 코드·GitHub·대화에 쓰지 않는다: Supabase service_role 키, 관리자 이메일·로그인 이름·비밀번호, 출입 비밀번호(관리자 > 설정에서 바꿈), 명부 연동 열쇠. 화면 코드에는 공개용(Publishable) 키만 있다.
- 손님에게 보이는 문구는 "~입니다/~하십시오" 체. "재원생·원생" 대신 "제휴회원". 상품은 "이용권" 하나뿐("정액권·횟수권" 쓰지 않음, 코드 값은 count). 예약 시간은 "회·횟수" 대신 "시간"(예: 남은 시간 3시간). 손님 문구에 "학원"을 쓰지 않는다(제휴 할인 이름 "현실용음악학원"은 예외). 문의는 "관리자에게 문의하십시오." 전화번호·전화 버튼은 홈 화면 맨 아래 [관리자 문의] 창에만 둔다.
- 화면 칸 이름(class, id)을 "ad"로 시작하지 않는다(웨일 광고 차단이 숨김).
- 뒤로 가는 버튼은 큰 제목과 같은 줄 오른쪽(.titlerow, 창은 제목 오른쪽 [← 뒤로]/[닫기]).
- 공개 조회 결과에 이름 원본·전화번호·비밀번호·메모를 넣지 않는다(이름은 홍*동처럼 가림).
- 관리자 화면의 이용자 등록 폼과 수정 폼은 항상 같은 모양·기능으로 유지한다.
- 입금 계좌가 손님에게 보이는 곳을 바꾸면 index.html의 PAY_PLACES 목록도 함께 고친다.
- 출입 비밀번호가 보이는 화면은 codesHtml/showCodes를 쓴다.
- 밝은 화면·어두운 화면(다크 모드) 둘 다 보기 좋아야 한다. 휴대폰 폭(390px)에서 가로로 넘치지 않아야 한다.
```

---

## 2. 코드를 찾아서 대화에 붙여 넣는 방법 (GitHub 웹사이트)

1. https://github.com/hyunmusic2016/b1-music-room 에 들어가서 `index.html`을 누르십시오.
2. 오른쪽 위 **연필 모양(Edit this file)**을 누르십시오.
3. 코드 칸을 한 번 누른 뒤 **Ctrl+F**(맥은 ⌘+F)를 누르고, 대화가 알려 준 검색어를 넣으십시오.
4. 찾은 줄의 앞뒤 20~40줄을 마우스로 끌어서 복사하고(Ctrl+C) 대화에 붙여 넣으십시오.
5. 아직 아무것도 바꾸지 않았다면 오른쪽 위 **Cancel changes**를 눌러 나가도 됩니다.

> 줄 번호로 찾을 때는 편집 화면이 아니라 보기 화면에서 줄 번호를 눌러도 됩니다.

## 3. 대화가 준 대로 고치고 저장하는 방법

1. 위 2번처럼 연필을 눌러 편집 화면을 여십시오.
2. **Ctrl+F**로 "찾을 글자"의 앞부분을 검색해서 위치를 찾으십시오.
3. "찾을 글자" 전체를 정확히 선택해서 지우고, "바꿀 글자"를 붙여 넣으십시오. 바꿀 곳이 여러 곳이면 번호 순서대로 하십시오.
4. 같은 파일 안의 `const APP_VERSION="v…"` 숫자도 바꾸십시오(검색어: `APP_VERSION="`).
5. 오른쪽 위 초록색 **Commit changes…** → 설명 칸에 짧게(예: `v1.6.2 예약 문구 수정`) → **Commit changes**를 누르십시오. (main에 바로 저장하는 선택이 골라져 있어야 합니다.)
6. 저장소 첫 화면으로 돌아가 `version.json`도 연필로 열어 `{"v":"v1.6.2"}`처럼 **같은 숫자**로 바꾸고 저장하십시오.
7. `HISTORY.md`도 연필로 열어 맨 아래(Ctrl+End)에 한 줄 적고 저장하십시오.

## 4. 배포 확인

1. 저장소 위쪽 **Actions** 탭 → 맨 위 줄이 노란 점(진행 중) → **초록 체크**가 되면 배포가 끝난 것입니다(보통 1~2분).
2. https://room.hyunmusic.com/ 을 열고 **새로 고침**하십시오. 화면 맨 아래 오른쪽 작은 글자가 새 버전 숫자인지 보십시오.
3. 고친 곳을 직접 눌러 보십시오. **휴대폰과 PC 둘 다**, 가능하면 다크 모드에서도 보십시오.
4. 관리자 화면(`#admin`)을 고쳤다면 관리자로 로그인해서 보십시오.

**화면이 하얗게 나오거나 버튼이 안 눌리면** 자바스크립트에 오류가 난 것입니다. PC 크롬에서 **F12 → Console** 탭의 빨간 글자를 복사해 대화에 붙여 넣으십시오. 바로 고치기 어렵다면 아래 5번으로 먼저 되돌리십시오.

## 5. 응급 되돌리기 (화면이 망가졌을 때)

1. 저장소에서 `index.html`을 열고 오른쪽 위 **History**(시계 모양)를 누르십시오.
2. 문제가 생기기 **바로 전** 저장 기록을 찾아 오른쪽 **`<>`(Browse repository at this point)** 또는 기록을 눌러 그때의 `index.html`을 여십시오.
3. **Raw** 버튼 → 전체 선택(Ctrl+A) → 복사(Ctrl+C).
4. 지금의 `index.html`을 연필로 열고 → 전체 선택 → 붙여 넣기 → **Commit changes**.
5. **중요:** `version.json`의 숫자를 되돌린 `index.html` 안의 `APP_VERSION` 숫자와 **같게** 맞추십시오. 다르면 켜 둔 화면들이 계속 새로 고치려고 합니다.

## 6. 서버(Supabase) SQL을 실행할 때

1. https://supabase.com/dashboard → 예약 프로젝트 → 왼쪽 **SQL Editor** → **New query**.
2. 함수를 **바꾸기 전에** 대화가 알려 준 `select pg_get_functiondef(...)`로 지금 정의를 꺼내 메모장에 **보관**하십시오. Supabase에는 "되돌리기" 버튼이 없습니다. 이것이 되돌리기용 원본입니다.
3. 대화가 준 SQL 전체를 붙여 넣고 **Run**. 초록색 "Success"가 나오는지 보십시오. 빨간 오류가 나오면 그 글을 그대로 대화에 붙여 넣으십시오.
4. 같은 SQL을 GitHub에 `supabase/migrations/067_이름.sql`(다음은 068…)로 저장하십시오: 저장소 → `supabase/migrations` 폴더 → **Add file → Create new file**.

> 예전에는 Claude Code가 SQL을 실제 서버에 넣기 전에 컨테이너 안의 시험용 DB에서 시험(`supabase/tests`)했습니다. 일반 대화에서는 그 시험을 할 수 없으므로 **서버 규칙(예약·이용권·차감) 변경은 위험이 더 큽니다.** 꼭 필요한 것만, 손님이 적은 시간에 하고, 바로 실제 화면에서 예약·취소를 한 번씩 해 보십시오(시험용 이름으로 하고 확인 뒤 취소).

## 7. 대화에 절대 붙여 넣지 말 것

- Supabase **service_role** 키(Secret 키), 데이터베이스 비밀번호
- 관리자 이메일·비밀번호, 출입 비밀번호, 명부 연동 열쇠
- 손님의 실제 이름·전화번호 목록 (문제를 설명할 때는 "홍길동", "010-0000-0000"처럼 바꿔서)

`index.html` 안의 **Publishable 키**(공개용 키)는 원래 누구나 볼 수 있는 키이므로 붙여 넣어도 괜찮습니다.

## 8. Claude 없이도 계속 자동으로 되는 것

- GitHub Pages 배포(main에 저장하면 자동)
- Supabase 멈춤 방지(`.github/workflows/keepalive.yml`, 매일 한 번). 저장소에 60일 동안 아무 변경이 없으면 GitHub가 이것을 멈출 수 있습니다 → **Actions** 탭에서 **Enable workflow**를 누르십시오.
- 예약 기록·만료 이용권 30일 뒤 자동 삭제(Supabase pg_cron)
- 제휴회원 명부 반영(출석부 Supabase가 10분마다)

## 9. 자주 할 만한 일과 첫 검색어

| 하고 싶은 일 | 코드를 고치지 않고 되는 곳 | 코드라면 첫 검색어 |
|---|---|---|
| 안내 글(필독·오시는 길 등) 바꾸기 | 관리자 화면에서 직접 고침 | — |
| 출입 비밀번호·입금 계좌·문의 전화 | 관리자 > 설정 | — |
| 이용료·이용권 가격 | 관리자 > 이용료 변경 | — |
| 화면의 특정 문구 바꾸기 | — | 화면에 보이는 그 문구 |
| 예약 목록 카드 모양 | — | `function resItem` |
| 색·글자 크기 | — | 바꾸려는 칸의 class 이름(대화가 알려 줌) |


<!-- ======================= CLAUDE.md ======================= -->

# CLAUDE.md (전체 규칙 원본 — Claude Code용으로 쓴 글이지만 규칙은 그대로 지킴)

# CLAUDE.md (Claude Code 작업 지침)

이 프로젝트는 현실용음악학원 24시간 B1 음악 연습실 예약 시스템입니다. 사용자는 개발 초보자이므로 설명은 쉬운 한국어로, 단계별로 합니다.

## 작업 원칙 (반드시 지킬 것)

1. **구현하지 않았거나 실제로 실행해서 확인하지 않은 기능을 완료했다고 말하지 않는다.** 확인한 것과 못 한 것을 항상 구분해서 보고한다.
2. 비밀 키(`service_role`, `.env`)를 코드, 커밋, 로그에 넣지 않는다. 프런트엔드에는 `anon` 키만 쓴다.
3. 규칙(중복 방지, 하루 제한, 인증, 개인정보 마스킹)은 **서버(DB 함수, 제약, RLS)가 최종 결정**한다. 프런트엔드 검증은 편의용이다.
4. 공개 조회 응답에는 이름 원본, 비밀번호, 전화번호, 메모를 절대 넣지 않는다.
5. DB 변경은 번호 붙은 SQL 마이그레이션 파일(`supabase/migrations/001_...sql`)로 남긴다.
6. 사용자에게 안내하는 모든 문구는 "~입니다 / ~하십시오" 체로 쓴다.
7. 사용자가 직접 해야 하는 작업(Supabase 가입, 키 복사, 아임웹 삽입, 도메인 등)은 단계별로 안내하고 대신 하지 않는다.
8. 큰 변경 전에는 계획을 먼저 보여주고 확인을 받는다.
9. **프런트엔드(`index.html` 등 화면 파일, v0.14.0부터 실제 화면은 `index.html`)를 고칠 때마다 `APP_VERSION`을 올리고, 저장소 맨 위 `version.json`의 `"v"`도 같은 값으로 올리며(v0.90.0: 켜 둔 화면이 이 파일을 보고 스스로 새로 고침, 안 올리면 새 버전을 모름)** `HISTORY.md` 맨 아래 "화면 버전 기록(이어서)"에 한 줄 적는다(짧게: 무엇을·확인한 것·Supabase 작업 여부). 작은 수정은 마지막 숫자(v0.1.1→v0.1.2), 기능 추가·큰 화면 변경은 가운데 숫자(v0.1.x→v0.2.0), 실제 서버 연결 후 정식 오픈은 v1.0.0. 버전은 화면 맨 아래 오른쪽에 작게 표시된다.

12. **뒤로 가는 버튼은 큰 제목과 같은 줄 오른쪽에 둔다(2026-10-28 사용자 요청).** 새 화면을 만들 때도 `.titlerow`(왼쪽 제목 `h2`, 오른쪽 [← …] 버튼)를 쓴다. 창(시트)은 제목 오른쪽에 [← 뒤로]/[닫기].

11. **출입 비밀번호(정문·연습실·화장실)는 서버에만 저장한다(2026-10-28).** 화면 코드·GitHub·CLAUDE.md에 실제 비밀번호를 적지 않는다. 사용자가 비밀번호 변경을 요청하면 관리자 > 설정 > 출입 비밀번호에서 직접 바꾸도록 안내한다(저장 즉시 예약 확정·시간 변경·내 예약 화면 모두에 반영됨). 비밀번호가 보이는 화면을 새로 만들면 같은 `codesHtml`/`showCodes`를 쓴다.

13. **입금 계좌가 손님에게 보이는 곳을 새로 만들거나 바꾸거나 없애면 `index.html`의 `PAY_PLACES` 목록도 함께 고친다(2026-10-30 사용자 요청).** 이 목록은 관리자 > 설정 > 입금 계좌 변경의 [저장] 아래 "계좌번호가 보이는 곳"에 그대로 나온다.

15. **손님 화면에는 전화번호·전화 버튼을 홈 화면 맨 아래 [관리자 문의] 창 한 곳에만 둔다(2026-11-05 사용자 요청: 문의 시간이 아닌데 전화하는 일을 막으려고).** 새 안내 문구에 전화번호나 `tel:` 버튼을 넣지 않는다. **"(홈 화면 맨 아래 [관리자 문의])"라는 말은 어디에도 붙이지 않는다(2026-11-16 사용자 요청, v0.88.2)** — `withAsk`는 서버 문구의 옛 전화번호 문장만 "관리자에게 문의하십시오."로 바꾸고 그 말이 있으면 지움. 관리자 화면의 이용자 [통화] 버튼은 그대로.

14. **Supabase에 실행할 SQL(새 마이그레이션 등)은 답변 안에 코드 칸(```sql)으로 전체를 바로 붙여 보여 준다(2026-11-09 사용자 요청: 파일로 보내면 내려받기가 되어 불편).** SendUserFile로 .sql 파일을 보내지 않는다. 주소만 적거나 "GitHub에서 복사하라"고 하지 않는다. (이전: 2026-11-03 SendUserFile로 보내기)

10. **이용자 등록 폼과 이용자 수정 폼은 항상 같게 유지한다(2026-10-26 사용자 요청).** 이용자 등록의 입력 칸(이용자 정보, 이용권의 시작일·기간·횟수 등)을 바꾸면, 사용자가 따로 말하지 않아도 이용자 수정(새 상품 추가·기존 상품 수정)에도 같은 모양·기능으로 반영한다. 이용권 칸은 `kindSlotHtml`/`bindKindSlot`/`readKindSlot`·`prodPeriodFields`/`bindPeriod`/`readPeriod` 공용 함수로 그린다.

16. **상품은 "이용권" 하나뿐이다(2026-11-09 사용자 결정, v0.53.0·서버 048).** 정액권은 없어졌고 "횟수권"의 이름은 "이용권"이다(코드 값은 계속 `count`). 새 화면·문구에 "정액권"·"횟수권"을 쓰지 않는다. 서버가 옛 정액권 자료를 주더라도 화면의 `noFlat`(`rpc` 안)이 버린다. **2026-11-09부터 "회·횟수"라는 말도 쓰지 않고 "시간"으로 쓴다**(v0.54.0·서버 049: 1시간 이용료, 총 N시간, 남은 시간, 하루 1시간 등. 예약 1건 = 1시간이라 숫자는 그대로) 단, 예약·이용과 관계없는 횟수(비밀번호 시도 횟수, 블랙리스트 이력 N회 등)는 원래대로 쓴다(2026-11-09 사용자, v0.54.1·서버 050).

17. **화면 칸 이름(class·id)을 "ad"로 시작하지 않는다**(v0.70.1: 웨일 광고 차단이 숨김).

18. **사용량 아끼기(2026-11-11 사용자 요청).** 옛 기록은 `HISTORY.md`에 있다 — 필요할 때만 `grep`으로 찾고 통째로 읽지 않는다. `index.html`은 크므로 `grep -n`으로 위치를 찾아 그 부분만 읽는다. 사용자가 "간단히"라고 하면 브라우저 시험·캡처를 생략하고 문법 확인(`node --check`로 스크립트 부분)과 배포만 하며, 화면을 직접 확인하지 않았다고 보고한다.

19. **"재원생"이라는 말을 쓰지 않고 "제휴회원"으로 쓴다(2026-11-16 사용자 요청: 학원이 운영하는 것처럼 보이면 안 됨, v0.80.0·서버 061).** 화면·서버 문구·기본 안내 글 모두. 코드 값(`stu`)·표 이름(`roster`)·함수 이름은 그대로. 새 문구에 "원생"·"재원생"을 쓰지 않는다. 화면의 `hoursMsg`가 서버 옛 문구의 그 단어도 바꿔 보여 준다. 구글 시트 Apps Script(`roster_sync.gs`) 메뉴 글자는 아직 옛 단어(관리자만 봄). **손님에게 보이는 문구에 "학원"도 쓰지 않는다(v0.81.0·서버 062)**: 문의는 "관리자에게 문의하십시오", 어울리지 않으면 사용자에게 묻는다(예: "등록된 전화번호", "제휴회원 명부", "연습실 오시기 전", 로비 탭 "(로비용)"). 제휴 학원 이름 "현실용음악학원"(가격표 "제휴 할인"·예약 카드)과 관리자 메뉴 "학원 로비 PC 안내"는 그대로.

## 폴더 구조

- `index.html`: **실제 서비스 화면(v0.14.0부터).** Supabase에 연결(공개용 주소·Publishable 키만 포함, `supabase-js@2.117.0` CDN 고정). 주소 **`https://room.hyunmusic.com/`**(관리자 `https://room.hyunmusic.com/#admin`, 2026-11-03부터 개인 도메인, GitHub Pages + 저장소의 `CNAME` 파일 — 지우지 말 것). **앞으로 화면 수정은 이 파일에 한다.**
- `version.json`: **새 버전 자동 확인용**(v0.90.0) `{"v":"v1.6.1"}`. 화면이 저장된 복사본 없이 받아 `APP_VERSION`과 다르면 새로 고침(로비 5분마다, 손님은 열 때·다시 볼 때·30분마다, 창이 열려 있거나 입력 중·관리자 화면이면 기다림, 같은 버전으로 10분 안에 두 번 새로 고치지 않음). **배포할 때마다 `APP_VERSION`과 같게.**
- `academy/index.html`: **학원 로비 PC 화면 주소 `room.hyunmusic.com/academy/`**(v0.47.0). `/?academy`로 넘기기만 하는 파일(화면은 `index.html`의 로비 모드).
- `price/index.html`·`price-embed-snippet.html`: **가격표만 보이는 페이지 `room.hyunmusic.com/price/`**(v0.49.0, `/?price`로 넘김)와 블로그·홈페이지에 붙여 넣는 iframe 코드(실시간 가격, 높이 자동).
- `imweb-snippet.html`: 아임웹 코드 칸에 붙여 넣는 코드(iframe + 스크립트). 예약 화면 → 아임웹: 높이(`drum-room-height`), 맨 위로(`drum-room-top`), 위치 요청(`drum-room-ask`), 보이게 스크롤(`drum-room-need`) — `https://room.hyunmusic.com`에서 온 것만 받음. 아임웹 → 예약 화면: 칸 위치(`drum-room-view`). **이 파일을 바꾸면 사용자가 아임웹 코드 칸을 다시 바꿔야 한다.**
- **제휴회원 명부의 출처 = 출석부 웹앱 수강생대장(2026-12-04부터, v1.6.0)**: 출석부는 **다른 Supabase 프로젝트**(`aooohoacxbpsmfbjhphi`, 저장소 `hyunmusic2016/data`, 표 `public.students`: `reg_no`·`name`·`phone`·`gphone`·`status` act/rest/out). 그쪽 `supabase/019_roster_push.sql`(스키마 `rlink`, pg_net·pg_cron·Vault)이 **10분마다**(cron 이름 `roster-push`) 명부가 바뀌었거나 마지막 성공 뒤 50분이 지났으면 이 프로젝트의 `roster_sync`를 부름. 보내는 것은 **재원생(act)만** {no, name(빈칸 없앰, "/" 앞), pw4(원생 번호 뒤 4자리, 없으면 보호자)} — 휴원·퇴원 제외(시트 때와 같은 결과). 연동 열쇠는 출석부 Vault `roster_token`에만(코드·GitHub에 없음). 예약 쪽 `roster_sync`(025)·규칙은 그대로. 출석부 SQL Editor에서: 결과 `select rlink.result();`, 바로 보내기 `select rlink.push();`, 강제로 반영 `select rlink.push(true);`, 열쇠를 새로 만들면 `select vault.update_secret((select id from vault.secrets where name='roster_token'), '새 열쇠');`(사용자가 직접, 열쇠는 채팅에 쓰지 않음), 끄기 `select cron.unschedule('roster-push');`. 첫 반영 2026-12-04 성공(74명).
- `google-apps-script/roster_sync.gs`: **사용 중지(2026-12-04)**. 예전 구글 시트(수강생대장) Apps Script(v0.36.0). 시트 트리거 지움·열쇠 새로 만들어 못 씀. 출석부 연동이 고장 나서 되돌릴 때만 씀(관리자 화면 새 열쇠 → 시트 [연동 열쇠 넣기] → 자동 반영 켜기, 그러면 출석부 열쇠는 막힘). **구글 시트(수강생대장)에 붙이는 Apps Script**(v0.36.0). 시트 메뉴 [예약 명부]: 지금 반영 / 강제로 반영 / 연동 열쇠 넣기 / 1시간마다 자동 반영 켜기. 칸 이름(3번째 줄)으로 등록번호·이름/보호자·원생 전화번호·보호자 전화번호·퇴원 연월일을 찾음, 탭 이름은 맨 위 `SHEET_NAME`. 공개용 키만 들어 있고 연동 열쇠는 시트의 Script Properties에만 저장(코드·GitHub에 없음). **이 파일을 바꾸면 사용자가 시트의 Apps Script도 다시 붙여 넣어야 한다.**
- `.github/workflows/keepalive.yml`: **Supabase 무료 플랜 멈춤 방지(2026-11-03, 사용자 요청).** 매일 00:23(서울) GitHub Actions가 공개 `public_board`를 한 번 읽기만 함(공개용 키만, 데이터 변경 없음), 실패하면 빨간 실패로 표시. Actions 탭에서 [Run workflow]로 직접 실행 가능. 저장소에 60일 변경이 없으면 GitHub가 멈출 수 있음 → Actions 탭에서 Enable workflow. Supabase가 이미 멈췄으면 이것으로 살아나지 않음(대시보드 Resume project, 멈춘 뒤 90일 안).
- `prototype.html`: 서버 없는 프로토타입(v0.13.6에서 멈춤, 모의 서버가 브라우저 안에 있음). 화면·규칙의 옛 기준으로만 참고한다.
- `fonts/`: **화면 글꼴 페이퍼로지(Paperlogy)**(v0.60.0) `Paperlogy-4Regular`~`7Bold.woff2`(굵기 4개, 각 약 160KB, v0.60.1·v0.60.2에서 9Black·8ExtraBold 삭제)와 라이선스 `OFL.txt`(SIL OFL 1.1 — 글꼴 파일과 함께 재배포 가능, 파일 단독 판매 금지, 라이선스 글을 함께 둘 것). `index.html`이 `/fonts/…`로 직접 불러옴(`@font-face`, 4Regular만 미리 받기 `preload`). 출처: 글꼴 파일 안 정보(© 2024 PT&, 이주임, 한글 G마켓산스·라틴 Montserrat), 웹 폰트 파일은 github.com/fonts-archive/Paperlogy. **지우지 말 것**(지우면 기기 기본 글꼴로 보임).
- `manifest.webmanifest`: **홈 화면 앱 설치(PWA, v1.3.0)** 설정(이름 "B1 연습실", standalone). 설치는 브라우저 메뉴의 "홈 화면에 추가"로(화면 안 설치 버튼은 v1.3.1에서 사용자 요청으로 없앰). 서비스 워커 없음.
- `favicon-32.png`(탭, 바깥 투명)·`icon-192.png`·`icon-512.png`·`apple-touch-icon.png`(흰 바탕 꽉 찬 정사각형, v1.3.0)·`icon-maskable-192/512.png`(안드로이드 잘림 대비 여백 큼)·`favicon.svg`: 달력 + B1. **아이콘을 바꾸면 모든 페이지 머리와 manifest 안의 `?v=` 숫자를 올린다**(지금 3).
- `logo.png`: 학원 로고 원본(프로토타입에는 260px로 줄여 base64로 내장). **v0.79.0부터 실제 화면(`index.html`)에는 학원 로고를 쓰지 않음**(사용자 요청: 메인 제목 "부평역 B1 드럼・음악연습실", 재원생 예약 카드·가격표는 🎓, 가격표 재원생 칸 이름 "🎓 현실용음악학원 제휴 할인").
- `.gitignore`: `.env` 등 비밀 키 파일을 커밋에서 제외.
- `.env.example`: 필요한 설정 값의 이름만 적은 견본(실제 키 없음).
- `supabase/tests/`: `00_local_shim.sql`(로컬 전용: anon/authenticated 역할, auth.uid(), extensions·storage 스키마 흉내), `01_rules_test.sql`(규칙 시험 475개, 047까지의 규칙), `03_no_flat_test.sql`(048~059 시험 97개: 01이 남긴 정액권 정리·이용권만 등록·문구·시간 문구), `04_daily_free_test.sql`(060~064 시험 70개: 이용권 제휴회원 하루 1시간 무료, "재원생" 문구 바꾸기), `05_list_price_test.sql`(065 시험: 이용권 정상가), `06_admin_login_id_test.sql`(066 시험: 관리자 아이디 로그인), `run_local.sh`(빈 DB에 001~047 → 01 → 048~ → 03 → 04 → 05 → 06), `02_concurrency.sh`(동시 예약 시험), `041_convert_only.sql`(041의 옛 자료 변환 부분만, 01이 불러 씀). **Supabase에서는 실행하지 않음.** 로컬 실행: `PGHOST=<소켓폴더> PGPORT=<포트> bash supabase/tests/run_local.sh` → "모든 시험 통과"(01)와 마지막 줄 "모든 시험 통과(066)". (새 컨테이너에는 시험 DB가 없음: `initdb -D /var/lib/postgresql/drumtest/data -U postgres --auth=trust -E UTF8 --locale=C.UTF-8`을 postgres 사용자로 먼저 실행)
- `supabase/migrations/001_…066_admin_login_id.sql`: **Supabase SQL Editor에 번호 순서대로 한 번씩 실행(066까지 모두 실행됨: 059~065는 2026-11-27, 066과 관리자 이메일 변경·로그인 이름 SQL은 2026-12 사용자 실행·로그인 확인, 반드시 번호 순서). 새 마이그레이션은 067부터.** 파일마다 맨 위 주석에 설명, 목록 설명은 `HISTORY.md`. 새 마이그레이션에서 함수를 만들면 끝에 `revoke execute ... from public, anon, authenticated` 후 필요한 것만 grant. 함수 문구만 바꿀 때는 048·049처럼 함수 정의 글을 읽어 바꿔 다시 만드는 방식.
- `MAINTENANCE.md`: **Claude Code 없이 일반 대화(claude.ai) + GitHub·Supabase 웹사이트로 고치는 방법**(2026-12-21 사용자 요청: 유료 사용 종료). 새 대화에 붙여 넣는 "시작 프롬프트"(이 파일 규칙의 요약)가 들어 있음. **이 CLAUDE.md의 규칙을 바꾸면 그 시작 프롬프트(`MAINTENANCE.md`·`chat-kit/1_start_prompt.md`)도 함께 고친다.** `chat-kit/`: 일반 대화에 올리는 자료(코드 지도 `2_code_map.md`, 서버 `3_server.md`, 합친 파일 `b1_chat_kit.md`, 사용자는 무료 요금제라 평소엔 가벼운 `b1_chat_kit_lite.md`). 화면·서버를 크게 바꾸면 지도를 고치고 `bash chat-kit/build.sh`로 합친 파일을 다시 만든다.
- `README.md`: 저장소 소개(v1.0.0, 주소·구성·주의).
- `HISTORY.md`: 옛 CLAUDE.md 전체(버전 v0.1.0~v0.73.0 기록, 결정 과정, 인수인계 문서)와 이후 버전 기록.


## 지금 규칙 요약 (2026-11-11 기준, 자세한 과정은 HISTORY.md)

- 오늘·내일만, 1시간 단위(00~23시), 즉시 확정, 슬롯 끝 시각 전까지 예약 가능. "지금"은 서버 시각(서울). 같은 칸 중복은 DB가 막음.
- 공개 현황은 가린 이름(홍*동)만. 재원생 이름 청록, 일반회원(코드 `ext`) 테라코타. 내일 색 보라, 오늘 하늘.
- **재원생**: 출석부 웹앱 수강생대장 명부(출석부 Supabase가 10분마다, 2026-12-04부터, 그 전엔 구글 시트)로만 들어옴, 관리자 화면에서 등록하지 않음. 이름 + 전화번호 뒤 4자리(없으면 보호자). 명부 확인을 켜면 명부와 맞아야 예약(예외: 그날 쓸 이용권이 있는 등록 재원생). **하루 1시간 무료(이용권이 있어도, 2026-11-16 A안·서버 060)**: 그날 첫 1시간은 무료, 이용권이 있으면 2시간째부터 이용권 차감(다 쓰면 막음, 기간이 남아도 첫 1시간은 무료), 이용권이 없으면 그 이상은 추가 이용료(`price_list.stu_extra`, 관리자 슈퍼패스로 잡음). "그날 무료 1시간"(`stu_day_taken`)은 이용권·슈퍼패스가 아닌 확정 예약만 셈. 무료 예약을 취소·날짜 이동하면 그날 가장 이른 이용권 예약이 무료로 바뀌고 1시간 돌려받음(트리거 `stu_rebalance`), 시간 변경은 옮길 날짜 기준으로 다시 계산. 이용자 현황 > 재원생 > 학생 > [수정]으로 이용권·전화번호 등을 넣음(명부 학생은 그때 이용자 칸이 생김).
- **일반회원**: 관리자가 등록한 사람만(비밀번호 = 전화번호 뒤 4자리). 이용권이 없으면 시간 제한 없음 + 1시간 이용료 입금(관리자가 예약 목록에서 [입금 확인]).
- **이용권 정상가**(v1.1.0·서버 065): 이용료 변경에서 줄마다 정상가(선택)를 넣으면 이용료 보기·가격표·A4에 "정상가(빗금) / [N원 할인] 판매가"(`priceCell`), 비우면 판매가만.
- **이용권**(코드 `count`, 유일한 상품): 시작일부터 `pass_days`일(관리자 이용료 변경에서 정함, 기본 30) 안에 총 N시간, 하루 제한 없음, 예약 1건 = 1시간 차감(재원생은 그날 첫 1시간 무료라 2시간째부터), 취소하면 돌려받음. **시간을 다 쓰면 기간이 남아도 종료(2026-11-16, 서버 064 `prod_live`)**: 일반회원은 1시간 이용료 예약, 제휴회원은 이용권 없는 제휴회원과 같음, 취소로 돌려받으면 기간 안에서 다시 사용 중, 관리자는 새 이용권 추가 가능. 남은 시간 3시간 이하·기간 7일 안이면 예약 창·확정 화면·내 예약에 한 상자로 안내(`soonHtml`).
- **관리자 예약**: 이름으로 찾기(비밀번호 없음). 일반예약 = 손님 규칙 그대로, 슈퍼패스 = 확인·차감 없이 확정.
- **블랙리스트**: 일반회원만, 등록하면 앞으로의 예약 자동 취소, 관리자 슈퍼패스만 가능.
- 예약 기록·만료 이용권은 30일 뒤 자동 삭제(pg_cron 매일 03:10). 등록 이용자 정보는 자동 삭제 안 함.
- 비밀번호 5번 틀리면 15분 잠금. 손님 화면 전화번호는 [관리자 문의] 창에만. 그 번호는 관리자 > 설정 > 문의 전화번호에서 바꿈(서버 059 `contact_phone`, 못 받으면 화면 코드의 `PHONE` 010-8328-4984).
- 관리자: Supabase Auth 이메일 계정 1개, `https://room.hyunmusic.com/#admin`. 화면 맨 아래 버전 왼쪽 톱니바퀴(v1.4.0, 로비에서는 숨김)로도 들어감. 로그인 화면 칸은 **"이름"·"비밀번호"**(v1.4.1): 이름 = 서버의 관리자 아이디(한글 가능, v1.2.0·서버 066, 설정 > 관리자 이름·비밀번호 > 로그인 이름에서 정함), 이메일을 넣어도 로그인됨. 화면 문구에 "아이디"를 쓰지 않음. 관리자 이메일·아이디는 저장소·CLAUDE.md에 적지 않는다. 화면 폭 1024px 이상이면 데스크탑 배치(`body.mgwide`).
- 안내 글(필독·이용권 안내·오시는 길·시설·재원생·일반회원)과 로비 안내는 관리자가 화면에서 고침. **서버에 저장된 글이 화면 코드의 기본 글보다 우선**이므로, 기본 글을 고쳐도 저장된 창에는 안 보임(사용자에게 [기본 글로 되돌리기] 또는 직접 고치기 안내).

## 남은 일 (2026-11-11)

1. 홈 화면 디자인 시안(A 하늘색 머리띠+흰 카드 / B 큰 시작 시각+밑줄 탭 / C 남은 시간 요약+색 타일) 고르기 — 사용자 결정 대기.
2. 이용권 가격 입력(지금 0원) — 사용자.
3. 실제 휴대폰 확인: 페이퍼로지 글꼴, 이미지 저장 글꼴, 안내 창 새 디자인, 칸 숨기기, 아이콘 고르기(v0.73.0, 실제 관리자 저장 아직 확인 못 함), 갤럭시.
4. ~~새 출석부 웹앱과 재원생 명부 연결~~ 완료(2026-12-04, 위 "제휴회원 명부의 출처"). 두 프로젝트가 달라서 ② 방식(출석부 DB의 pg_net으로 roster_sync 호출).
5. "돌발 상황"(서버 멈춤·잘못된 예약·계정 문제·명부 오류 등) 대처 정리 — 대화로.
6. 정식 오픈: v1.0.0·README 완료(2026-11-27). 남은 것: 시험 데이터(시험외부·휴면시험 등) 정리(사용자 확인 대기). 결정 대기: 문자 알림, 아임웹용 코드 정리, 개인정보 동의 방식·만 14세 미만(학원 확인).

## 작업 환경 메모

- 컨테이너는 `github.io`·`hyunmusic.com`·`cdn.jsdelivr.net`에 접속 불가, `*.supabase.co`는 됨(공개용 키로 `curl` 확인 가능). 공개용 주소 `https://ibcvbnpqmlqmdwxkepbl.supabase.co`, Publishable 키는 `index.html`에 있음.
- 로컬 DB 시험: `su postgres -c "/usr/lib/postgresql/16/bin/pg_ctl -D /var/lib/postgresql/drumtest/data -o '-p 54329 -k /var/lib/postgresql/drumtest' -l /var/lib/postgresql/drumtest/log.txt start"` 뒤 `PGHOST=/var/lib/postgresql/drumtest PGPORT=54329 bash supabase/tests/run_local.sh` → 마지막 줄 "모든 시험 통과(066)".
- 브라우저 시험: Playwright Chromium, supabase-js는 npm 패키지를 가로채 넣고 서버 응답은 흉내 냄.
- 배포: `main`에 push하면 GitHub Pages가 배포(`gh api repos/hyunmusic2016/b1-music-room/actions/runs?per_page=1`로 확인, 기다릴 때 `sleep` 대신 `timeout … until` 반복).
