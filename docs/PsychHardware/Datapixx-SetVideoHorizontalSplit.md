# Datapixx('SetVideoHorizontalSplit') — 이중 비디오 출력 구동 방식 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalSplit
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoHorizontalSplit', mode(0=MIRROR,1=SPLIT,2=AUTO));`

Datapixx에는 VGA1과 VGA2라는 서로 독립적인 아날로그 비디오 출력이 두 개 있어요. 이 이중 비디오 출력을 구동하는 방식은 두 가지예요. "mirror" 모드에서는 두 출력이 같은 이미지를 받아요. 검사자가 검사 중에 자기 자극 콘솔을 갖는 데 쓸 수 있어요. "split" 모드에서는 이미지 왼쪽 절반이 VGA1에, 오른쪽 절반이 VGA2에 표시돼요. 완벽하게 동기화된 이중 디스플레이가 만들어져서 하플로스코프 같은 응용에 이상적이에요. `SetVideoHorizontalSplit`의 `mode`는 다음 값 중 하나를 취할 수 있어요.

- 0: MIRROR, VGA1과 VGA2가 동일한 이미지를 받아요.
- 1: SPLIT, VGA1/2가 이미지의 왼쪽/오른쪽 절반을 받아요.
- 2: AUTO(기본값), 수평 해상도가 수직 해상도의 최소 두 배일 때 Datapixx가 자동으로 SPLIT으로 전환해요.

원문은 independant로 적어요.
[역주] independent의 오타예요.

같이 보기: `SetVideoMode`, `GetVideoStatus`
