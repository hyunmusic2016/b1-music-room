#!/bin/bash
# chat-kit/b1_chat_kit.md 다시 만들기(저장소 맨 위에서: bash chat-kit/build.sh)
cd "$(dirname "$0")/.." || exit 1
{
echo "# B1 연습실 예약 사이트 — 일반 대화용 자료 묶음"
echo
echo "만든 날: $(date +%F), 화면 버전: $(grep -oE '"v":"[^"]+"' version.json | cut -d'"' -f4)"
echo "이 파일은 chat-kit/1_start_prompt.md, 2_code_map.md, 3_server.md, MAINTENANCE.md, CLAUDE.md를 순서대로 합친 것입니다."
for f in chat-kit/1_start_prompt.md chat-kit/2_code_map.md chat-kit/3_server.md MAINTENANCE.md CLAUDE.md; do
  echo; echo; echo "<!-- ======================= $f ======================= -->"; echo
  if [ "$f" = MAINTENANCE.md ]; then echo "# MAINTENANCE (GitHub·Supabase에서 직접 하는 방법)"; echo; fi
  if [ "$f" = CLAUDE.md ]; then echo "# CLAUDE.md (전체 규칙 원본 — Claude Code용으로 쓴 글이지만 규칙은 그대로 지킴)"; echo; fi
  cat "$f"
done
} > chat-kit/b1_chat_kit.md
# 가벼운 묶음(무료 요금제용): 시작 프롬프트 + 코드 지도 + 서버 자료만
{
echo "# B1 연습실 예약 사이트 — 일반 대화용 가벼운 자료(무료 요금제용)"
echo
echo "만든 날: $(date +%F), 화면 버전: $(grep -oE '"v":"[^"]+"' version.json | cut -d'"' -f4)"
for f in chat-kit/1_start_prompt.md chat-kit/2_code_map.md chat-kit/3_server.md; do echo; echo; cat "$f"; done
} > chat-kit/b1_chat_kit_lite.md
wc -c chat-kit/b1_chat_kit.md chat-kit/b1_chat_kit_lite.md
