# PsychKinectCore('GrabFrame') — 새 캡처 프레임 폴링·대기

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-GrabFrame
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[result, cts, age] = PsychKinect('GrabFrame', kinectPtr [, waitMode=1][, mostrecent=0]);`예요. 새로 캡처한 프레임이 도착했는지 폴링하거나 기다리고, 오래된 프레임은 해제해요.

이 함수는 `kinectPtr` 상자에 프레임이 있는지 확인해요. `waitMode`가 1이면 호출 시점에 새 프레임이 없을 때 데이터가 생길 때까지 기다리며 막히고, 그렇지 않으면 막히지 않는 방식으로 폴링만 해요. `mostrecent`가 1이면 가장 최근 프레임을 반환하고 오래된 프레임은 버리며, 이는 지연이 낮은 실시간 캡처용이에요.

`result`는 상태를 반환해요. 0은 반환한 프레임 없음, 1은 프레임 반환, 2는 오류예요. `cts`는 프레임이 캡처된 시점의 캡처 타임스탬프를 반환해요. `age`는 프레임의 나이, 즉 버퍼 큐에 대기 중인 프레임 수를 반환해요.

[역주] 페이지 제목은 PsychKinectCore('GrabFrame')인데 호출 구문은 PsychKinect('GrabFrame', …)로 적혀 있어요.
