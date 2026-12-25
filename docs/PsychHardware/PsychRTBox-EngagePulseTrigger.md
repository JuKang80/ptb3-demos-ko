# PsychRTBox('EngagePulseTrigger') — 전자 펄스 트리거 입력 원샷 수신 걸기

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`sendTime = PsychRTBox('EngagePulseTrigger' [, handle]);`

[역주] 원문은 이 명령의 따옴표를 `PsychRTBox('EngagePulseTrigger [, handle])`처럼 닫지 않은 채 적었어요. 명령 이름 뒤 따옴표가 빠진 오타로 보여요.

외부 전자 펄스 트리거 입력을 원샷(one-shot) 수신 상태로 걸어요. 요청을 박스에 제출한 직후 바로 돌아오며, 트리거 입력이 실제로 활성화되기까지 최악 5ms 걸릴 수 있어요. 실제로 활성화될 때까지 기다리는 방법은 빛 트리거 예시(`PsychRTBox('Enable', handle, 'lighton')`)로만 적혀 있어, 펄스 트리거용 'Enable' 이름은 미확인이에요.

트리거를 한 번 받으면 박스가 트리거 입력을 자동으로 비활성화해, 다시 활성화하기 전까지 추가 트리거를 받지 않아요. 'Enable'으로 한 번 켜 두면 'Start'나 'Clear'를 부를 때마다 다시 활성화돼요. 실행 도중에 트리거를 켜고 싶을 때 이 함수가 맞아요. 원문은 빛 트리거와 같은 논리가 펄스·TR 트리거에도 적용된다고 적어요.
