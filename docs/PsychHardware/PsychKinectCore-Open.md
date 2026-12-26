# PsychKinectCore('Open') — Kinect 연결 열기

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-Open
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `kinectPtr = PsychKinect('Open' [, deviceIndex=0][, numbuffers=2][, bayerFilterMode=1]);`이에요. Microsoft Kinect 상자에 연결을 열고 그 핸들 `kinectPtr`을 반환해요.

인덱스 `deviceIndex`인 Kinect 상자를 열려고 시도하고, 생략하면 처음 감지된 상자를 열어요. 상자를 영상·깊이 캡처용으로 설정하며, 내부 저장에는 최대 `numbuffers`프레임까지 담는 n중 버퍼 풀을 써요. `numbuffers`를 생략하면 이중 버퍼링용 기본값 2예요.

선택 인자 `bayerFilterMode`는 시각 카메라 센서 데이터에서 색상을 복원하는 방식을 골라요. 1(기본값)은 libfreenect 드라이버에 내장된 느리고 최적화되지 않은 베이어 필터 알고리즘으로 `GetImage` 함수를 통해 RGB 이미지를 반환해요. 0은 필터링을 끄고 센서 원본 데이터만 담은 2차원 이미지를 반환하므로 후처리와 필터링을 직접 해야 해요. 2는 RGB 데이터 대신 깊이 카메라의 적외선 이미지 데이터를 반환해요. 2보다 큰 값은 다른 필터링 방식을 고르겠지만 아직 구현되지 않았다고 해요.

수고 없이 RGB 이미지에 편하게 접근하려면 기본값을 쓰라고 안내해요. 필터링하지 않은 원본 데이터는 Kinect 동작의 CPU 부하가 훨씬 낮아 더 높은 프레임률을 얻을 수 있고, 저장 메모리도 3분의 1만 필요해서 `numbuffers`를 크게 잡을 때처럼 메모리가 걱정될 때 유리해요.

반환된 핸들은 다른 하위 명령에 넘겨 장치를 조작하는 데 써요.

[역주] 원문은 "visual cameras sensor data"처럼 소유격 표기가 없고, cpu를 소문자로 적어요. 또 페이지 제목은 PsychKinectCore('Open')인데 호출 구문은 PsychKinect('Open', …)으로 적혀 있어요.
