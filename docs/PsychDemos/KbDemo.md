# KbDemo — 키보드 폴링 입력 데모

- 원문: https://psychtoolbox.org/docs/KbDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`KbDemo`

사용자가 키를 눌렀을 때를 감지하는 법을 보여 주는 PsychDemos 데모예요. 관련 함수는 KbCheck, KbName, KbWait, GetChar, CharAvail예요.

KbXXX 함수는 저수준으로 키보드 상태를 직접 봐요. GetChar/CharAvail 인터페이스는 이벤트 큐에서 문자를 꺼내요. KbXXX의 장점은 타이트한 루프에서 문자를 기다릴 수 있으면 지연이 적다는 점이지만, 코드가 키보드 상태를 확인하는 사이에 키가 눌렸다 떼이면 놓칠 수 있어요. GetChar/CharAvail의 장점은 비동기로 쓸 수 있어, 코드가 보고 있지 않을 때 문자가 와도 OS가 받아 둔다는 점이에요.

이 데모는 Keyspan Digital Media Remote에서도 잘 동작하지만, 그 리모컨은 느려서(최대 교대 키 입력 속도 2Hz) 반응시간 측정에는 잘 맞지 않을 수 있다고 해요.

보통 입력한 문자는 포커스가 있는 명령 창이나 편집 중인 파일에 스며들어 나타나요. 스크립트 시작에서 `ListenChar(2);`를, 끝에서 `ListenChar(0);`을 호출하면 Matlab이 입력 문자를 받지 않게 막을 수 있어요. 단, 정상 종료와 모든 오류 처리 루틴에서 항상 `ListenChar(0)`을 호출해야 하며, 그렇지 않으면 Matlab 키보드가 죽은 상태로 남아 명령 창에 아무것도 입력할 수 없게 돼요. 그런 경우 CTRL+C를 누르면 키보드가 다시 활성화돼요.

파일 위치는 `Psychtoolbox/PsychDemos/KbDemo.m`이에요.

[역주] 원문의 "works fine the with", "asychronously", "you script"는 각각 works fine with the, asynchronously, your script의 오타로 보여요.
