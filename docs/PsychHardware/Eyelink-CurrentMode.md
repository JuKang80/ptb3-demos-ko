# Eyelink('CurrentMode') — 현재 트래커 상태 조회

- 원문: https://psychtoolbox.org/docs/Eyelink-CurrentMode
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부, 비트 플래그 개별 의미 미확인)

```matlab
mode = Eyelink('CurrentMode')
```

현재 트래커 상태를 비트 플래그로 반환해요. -1은 연결 끊김, 0은 알 수 없음(unknown)이에요. 그 외 비트 플래그 각각이 어떤 모드를 뜻하는지는 원문에 적혀 있지 않아 미확인이에요.
