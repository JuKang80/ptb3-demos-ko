# Datapixx('SetMarker') — 현재 시간을 마커 레지스터에 래치

- 원문: https://psychtoolbox.org/docs/Datapixx-SetMarker
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetMarker')` — 현재 Datapixx 시간 값을 마커 레지스터(marker register)에 래치(latch, 그 순간의 값을 고정해 저장)해요. 뒤이어 `RegWrVideoSync`나 `RegWrPixelSync`를 쓰면 비디오 자극 시작 시점(stimulus onset)의 시간 태그(timetag)를 마이크로초 정밀도로 래치할 수 있어요.

같이 보기: `GetMarker`
