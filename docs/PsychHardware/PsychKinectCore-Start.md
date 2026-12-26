# PsychKinectCore('Start') — 영상·깊이 캡처 시작

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-Start
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[starttime, fps, cwidth, cheight, dwidth, dheight] = PsychKinect('Start', kinectPtr [, dropframes=0]);`예요. `kinectPtr` 상자의 영상과 깊이 캡처 동작을 시작해요.

캡처는 내부 버퍼 큐로 들어가요. 컬러 프레임과 깊이 프레임은 `PsychKinect('GrabFrame', …)` 호출로 큐에서 폴링하거나 기다리거나 꺼낼 수 있고, 그 뒤 `GetXXX` 함수들로 가져와요. 데이터는 내부 링 버퍼에 저장되며, 크기는 `Open` 함수에서 정해요. 선택 인자 `dropframes`는 버퍼가 가득 찼을 때 가장 오래된 프레임을 버릴지(1), 가장 최근 프레임을 버릴지(0)를 정해요.

반환값은 캡처 시작 시간, 공칭 프레임률 `fps`, 컬러 이미지 너비 `cwidth`와 높이 `cheight`, 깊이 이미지 너비 `dwidth`와 높이 `dheight`예요.

[역주] 원문은 bufferqueue·ringbuffer처럼 붙여 쓰고, depths frames라고 적어요. 페이지 제목은 PsychKinectCore('Start')인데 호출 구문은 PsychKinect('Start', …)로 적혀 있어요.
