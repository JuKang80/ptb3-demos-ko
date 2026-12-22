# ListenChar — 문자 입력 듣기 켜고 끄기

- 원문: https://psychtoolbox.org/docs/ListenChar
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성 (플랫폼별 제약은 요지만)

```matlab
ListenChar([listenFlag])
```

GetChar가 키보드 입력을 듣기 시작하거나 멈추도록 지시해요.

- 인자 없이 호출하거나 1을 주면 듣기를 켜요.
- 0을 주면 듣기를 끄고, 캡처한 문자를 담은 버퍼를 초기화해요.
- 2를 주면 듣기를 켜면서 키 입력이 MATLAB·Octave 창에 출력되는 것까지 막아요. 스크립트가 오류로 중단되면 키보드가 먹통인 상태로 남을 수 있고, Ctrl+C를 눌러야 입력이 되살아나요. Windows에서 MATLAB을 -nojvm 모드로 실행하면 2는 조용히 무시돼요.
- -1을 주면 명령창으로의 키 입력만 막고, CharAvail·GetChar용 문자 수집은 하지 않아요. 키보드 큐로 입력을 받으면서 문자 새어 나감을 막고 싶을 때 쓰는 방식이에요. -1로 막은 뒤에는 0으로만 다시 풀 수 있어요.

## 실무 메모
- GetChar·CharAvail·FlushEvents를 호출하면 듣기가 자동으로 켜지므로, ListenChar가 꼭 필요한 건 아니에요. 다만 듣기를 끄거나 억제 모드를 전환하는 방법은 ListenChar뿐이에요.
- 운영체제, MATLAB의 Java GUI 유무와 버전(R2025a 전후), Octave 여부, 온스크린 창이 열려 있는지, KbQueue 계열을 병행하는지에 따라 제약이 크게 달라져요. 원문은 단순한 용도가 아니면 번거로울 수 있다고 경고해요.
- 키 입력만 필요하면 KbCheck·KbWait·KbStrokeWait 계열이, 백그라운드 수집이면 KbQueue 계열이, 문자 단위 수집이면 KbEventAvail·KbEventGet이 보통 더 낫다고 원문은 안내해요.
- Windows 구버전 MATLAB(Java GUI)이나 -nojvm·-nodesktop 모드, R2025a 이후, Octave에서는 기본 키보드에 대해 GetChar 계열과 KbQueue 계열을 동시에 쓸 수 없어요. 한쪽을 쓰려면 다른 쪽을 먼저 해제해야 해요(ListenChar(0) 또는 KbQueueRelease).
- GetChar 계열과 최신 KbQueue 함수를 섞어 쓰는 건 보통 권하지 않아요. KbQueue 쪽이 타이밍 정밀도가 좋고, Linux·macOS에서는 키보드 여러 대를 따로 다룰 수도 있어요.

[역주] 원문 제약 목록의 번호 매기기가 중간에 1번부터 다시 시작해요. 내용 자체는 이어지는 항목이라 위 번역에서는 번호 없이 정리했어요.
