# B1 연습실 예약 사이트 — 일반 대화용 가벼운 자료(무료 요금제용)

만든 날: 2026-12-21, 화면 버전: v1.6.1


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
