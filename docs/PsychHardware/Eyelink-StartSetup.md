# Eyelink('StartSetup') — 설정 모드 들어가기

- 원문: https://psychtoolbox.org/docs/Eyelink-StartSetup
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result =] Eyelink('StartSetup' [, stype=0])
```

설정 모드로 들어가요. 기본값으로는 `eyelink_start_setup()`이 호출돼요. 선택 인자 `stype`를 1로 설정하면 대신 `do_tracker_setup()` 루틴이 호출돼요.

[역주] `stype`에 0과 1 외의 값을 줬을 때의 동작과 반환값 `result`의 의미는 원문에 없어 미확인이에요. 원문 끝의 같이 보기 목록은 확인한 범위에서 비어 있어 미확인이에요.
