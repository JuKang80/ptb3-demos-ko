# OMLBasicTest — OpenML 타임스탬핑 기본 정확성 테스트

- 원문: https://psychtoolbox.org/docs/OMLBasicTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
OMLBasicTest([screenid=max][, querystresstest=0])
```

OpenML 타임스탬핑의 기본 정확성을 테스트해요. Flip을 300번 연속 수행하면서 OML_sync_control 타임스탬핑에 따른 Flip 완료 타임스탬프, 스왑 뒤 `GetSecs` 타임스탬프, 마지막 vblank 타임스탬프를 가져와요. OpenML 타임스탬핑이 제대로 동작하면 세 타임스탬프가 거의 같아야 해요. vblank와 Flip 타임스탬프는 같고, `GetSecs` 타임스탬프는 시스템 스케줄링 잡음과 부하에 따라 Flip 타임스탬프보다 아주 조금만 늦어야 해요. 타임스탬프들이(몇몇 이상치를 빼고) 어긋나면 OpenML Flip 타임스탬핑 어딘가가 망가진 거예요.

- `screenid` — 기본값은 최대 화면이에요.
- `querystresstest` — 0보다 큰 값이면 vblank 카운트와 타임스탬프 조회 스트레스 테스트를 그 값만큼의 초 동안 실행하고 잠재적 문제를 보고해요.

원본 파일은 `Psychtoolbox/PsychTests/OMLBasicTest.m`이에요.

[역주] 원문은 "ie.,"로 적어요. i.e.,의 표기예요.
