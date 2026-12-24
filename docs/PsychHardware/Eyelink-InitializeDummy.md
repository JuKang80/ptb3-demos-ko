# Eyelink('InitializeDummy') — 더미 모드로 Eyelink 초기화

- 원문: https://psychtoolbox.org/docs/Eyelink-InitializeDummy
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status =] Eyelink('InitializeDummy' [, displayCallbackFunction])
```

실제 트래커 없이 더미(dummy) 모드로 Eyelink를 초기화해요. 디버깅할 때 유용해요.

선택 인자 `displayCallbackFunction`은 eyelink 콜백을 처리할, 경로상의 m 파일 이름을 등록해요. 보통 PTB에 카메라 이미지를 표시하는 'PsychEyelinkDispatchCallback'예요. 이 인자를 생략하면 콜백이 생성되지 않아요.

반환값은 정상이면 0, 오류면 -1이에요.

[역주] 원문 끝의 같이 보기 목록은 확인한 범위에서 비어 있어 미확인이에요.
