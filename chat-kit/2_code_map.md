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
