# PsychEyelinkDispatchCallback — EyeLink Core Graphics 콜백 구현

- 원문: https://psychtoolbox.org/docs/PsychEyelinkDispatchCallback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 요약)

EyeLink API의 Core Graphics 부분을 구현해요. API와 Host PC가 안구 추적 절차를 넘겨받는 시점을 처리하는데, 카메라·참가자 설정 중 카메라 이미지 스트리밍, 캘리브레이션·검증·드리프트 체크/보정 중 참가자 화면에 타깃 표시가 여기 들어가요. 이런 상호작용 절차를 안내하는 피드백 소리 재생도 맡고, 이 구현이 도는 컴퓨터 키보드에서 등록된 키 입력을 Host PC로 전달해 두 PC가 같은 방식으로 동작하게 해요.

보통은 Eyelink() mex 파일 안에서 호출돼요. 일반 사용자 코드는 eyelink 기본값 구조체를 넘길 때 한 번만 호출하는데, 이는 EyelinkInitDefaults.m 안에서 처리되므로 대개 신경 쓸 필요가 없어요. 다만 el 구조체 설정을 바꾸면 직접 호출해야 할 수 있어요.

눈 이미지를 그릴 온스크린 창을 정하려면 EyelinkInitDefaults 반환값으로 호출해요.

```matlab
w = Screen('OpenWindow', ...);
el = EyelinkInitDefaults(w);
myEyelinkDispatchCallback(el);
```

이미지를 실제로 받아 표시하려면 이 함수를 eyelink 콜백으로 등록해요. `Eyelink('Initialize', 'myEyelinkDispatchCallback')`가 0이 아니면 초기화 실패로 오류를 내는 식이에요. 이후 `Eyelink('StartSetup', 1)`로 트래커를 이미지 전송 가능 모드로 두고, PTB 컴퓨터에서 Return 키를 눌러야 이미지 전송이 시작돼요.

변경 이력은 2009년 MemoryBuffer2TextureDemo에서 파생된 것부터, 2020년 문서 정리와 스테레오 캘리브레이션 처리 추가, 2025-11-12 중첩 헬퍼 함수를 비중첩으로 리팩터링한 것까지 적혀 있어요. 리팩터링 이유는 중첩 헬퍼가 이미징 파이프라인, 특히 Vulkan 같은 외부 디스플레이 백엔드와 Apple Silicon Mac의 macOS에서 심각한 실패를 일으킬 수 있기 때문이라고 해요.

[역주] 원문의 "implementes", "kepresses", "bost", "seperate", "additiontal"은 각각 implements, keypresses, both, separate, additional의 오타예요. 예제의 함수명이 PsychEyelinkDispatchCallback이 아닌 myEyelinkDispatchCallback으로 적힌 점은 원문 그대로예요.
