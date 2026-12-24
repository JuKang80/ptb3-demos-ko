# Eyelink('DriftCorrStart') — 드리프트 보정 시작

- 원문: https://psychtoolbox.org/docs/Eyelink-DriftCorrStart
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status = ] Eyelink('DriftCorrStart', x, y [,dtype=0][, dodraw=1][, allow_setup=0])
```

드리프트 보정을 시작하고, `x`와 `y`로 목표 위치를 지정해요.

선택 인자 `dtype`가 0이면 `eyelink_driftcorr_start()` 루틴이 호출돼요. `dtype`가 1이면 `do_drift_correct()`가 호출되는데, 이 경우 `dodraw` 인자가 목표를 Eyelink 자체가 그릴지(1), 사용자 코드에 맡길지를 골라요. `allow_setup`을 1로 설정하면 ESCape 키를 눌렀을 때 Eyelink가 설정 메뉴로 들어갈 수 있어요. 그렇지 않으면 ESCape 키를 누를 때 실행 중인 드리프트 보정이 종료돼요.

[역주] `dtype`가 0일 때 `dodraw`와 `allow_setup`이 적용되는지, 반환값 `status`의 의미는 원문에 없어 미확인이에요. 원문 끝의 같이 보기 목록은 확인한 범위에서 비어 있어 미확인이에요.
