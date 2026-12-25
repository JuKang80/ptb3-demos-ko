# Datapixx('RegWrRd') — 레지스터 캐시 변경을 즉시 쓰고 다시 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRd
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('RegWrRd');`

로컬 레지스터 캐시의 변경을 Datapixx에 즉시 쓴 뒤, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 오는 명령이에요. Datapixx의 Set* 함수는 모두 호스트의 로컬 레지스터 캐시에 빠르게 쓰고, Get* 함수는 모두 이 로컬 레지스터 캐시에서 빠르게 읽어요. `RegWrRd`는 이렇게 캐시된 레지스터 변경을 USB로 Datapixx에 다시 쓴 뒤, Datapixx 레지스터의 새 스냅샷을 USB로 올려 로컬 캐시에 넣어요.

같이 보기: `RegWr`, `RegWrRdVideoSync`, `RegWrRdPixelSync`
