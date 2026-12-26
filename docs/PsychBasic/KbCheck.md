# KbCheck — 지금 눌린 키 상태 확인하기

> 📘 원문 번역본: [KbCheck — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbCheck.md)

- 원문: https://psychtoolbox.org/docs/KbCheck
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[keyIsDown, secs, keyCode, deltaSecs] = KbCheck([deviceNumber]);
```

## 반환값
- `keyIsDown`: Shift·Control·Caps Lock 같은 수정 키를 포함해 아무 키나 눌려 있으면 1, 아니면 0이에요.
- `secs`: 상태 확인 시각이에요. GetSecs 기준이에요.
- `keyCode`: 256개 원소의 논리 배열이에요. 각 원소가 키 하나에 대응해요. 눌린 키 번호 목록은 `find(keyCode)`로 얻고, 키 이름 변환은 KbName을 써요.
- `deltaSecs`: 이번 조회와 직전 조회 사이 시간이에요.

## 반응시간 해석의 핵심
키가 눌렸다고 보고되면, 실제 누른 시점은 직전 조회와 이번 조회 사이 어딘가예요. 그래서 측정된 반응시간은 `deltaSecs`보다 정확할 수 없어요. 게다가 일반 키보드는 최대 50밀리초까지 추가 지연과 불확실성이 생길 수 있어서, 실제 불확실성은 `deltaSecs`보다 클 수 있어요. `deltaSecs`는 하한일 뿐이에요.

짧게 눌렀다 뗀 키는 조회 사이에 지나가 버릴 수 있어요. 그게 KbQueue 계열이 필요한 이유예요.

## 실무 메모
- 참가자 키 입력이 MATLAB 명령창에 문자로 새는 걸 막으려면 스크립트 시작에 `ListenChar(2)`, 끝에 `ListenChar(0)`을 넣어요. 스크립트가 죽어 키보드가 먹통이면 Ctrl+C가 같은 역할을 해요.
- 노트북 특수 키가 항상 눌린 것으로 보고되는 "stuck key" 문제가 있을 수 있어요. 무시할 키 목록을 지정하는 방법은 DisableKeysForKbCheck 문서를 보세요.
- `deviceNumber`가 -1이면 모든 키보드의 합쳐진 상태, -2면 키패드, -3이면 키보드와 키패드를 합쳐서 봐요. Windows에서는 장치별 선택이 사실상 안 되고 Linux·macOS에서만 돼요.
- 세션 중에 키보드를 꽂거나 빼면 캐시 때문에 문제가 생길 수 있어요. 실험 중 하드웨어 구성 변경은 피하세요.
