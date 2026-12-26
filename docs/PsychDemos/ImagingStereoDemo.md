# ImagingStereoDemo — 이미징 파이프라인으로 입체 자극 제시하기

- 원문: https://psychtoolbox.org/docs/ImagingStereoDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

ImagingStereoDemo는 Psychtoolbox 이미징 파이프라인이 켜진 상태에서 OpenGL-Psychtoolbox로 입체 자극을 제시하는 방법을 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `ImagingStereoDemo([stereoMode=8][, usedatapixx = 0][, writeMovie = 0][, reduceCrossTalkGain = 0])`예요.

이미징 파이프라인을 쓰면 더 유연하고 품질 높은 입체 표시 모드를 쓸 수 있지만, 프레임버퍼 객체와 셰이더 모델 2.0(Shadermodel 2.0)을 지원하는 그래픽 하드웨어가 필요해요. 원문은 어지간히 최근 그래픽 카드면 OpenGL 2.0의 일부로 이 기능을 제공한다고 해요. 이 데모는 저사양 하드웨어에서 연산 시간을 아끼는 식으로, 이미지 처리를 표시 영역의 일부로 제한하도록 파이프라인을 설정하는 방법도 보여 줘요. Escape 키를 누르면 데모가 중단되고, 스페이스 키를 누르면 특정 알고리즘의 모드가 전환돼요.

`stereoMode`는 입체 표시 알고리즘의 종류를 정해요. 0은 단안 표시로 입체가 전혀 없어요. 1은 Flip 프레임 입체(시간 인터리브)로, 운영체제가 지원하는 셔터 안경이 필요하고 Psychtoolbox가 표시 영역 아래쪽에 파란 동기화 라인을 자동으로 만들어요. 2는 왼쪽 눈이 위쪽인 위/아래 이미지 입체로, 특수 CrystalEyes 하드웨어와 함께 쓰고 ViewPixx DataPixx 장치의 프레임 순차 입체와 여러 다른 제품에도 쓰여요. 3은 같지만 왼쪽 눈이 아래쪽이에요. 4는 자유 융합(왼쪽 눈=왼쪽, 오른쪽 눈=오른쪽)으로 왼쪽 눈 시점이 창의 왼쪽 절반에, 오른쪽 눈 시점이 오른쪽 절반에 표시되며 이중 표시 장치에 써요. 5는 교차 융합으로 4번과 같지만 시점이 바뀌어요.

6~9는 색 필터 안경용 애너글리프 입체의 서로 다른 모드예요. 6은 빨강-초록, 7은 초록-빨강, 8은 빨강-파랑, 9는 파랑-빨강이에요. 빨강-자홍처럼 다른 필터 안경이 있으면 위 모드 중 하나를 고른 뒤 `SetAnaglyphStereoParameters()` 명령으로 색 게인 설정을 바꿔 다른 애너글리프 색 조합을 만들 수 있어요. 10은 4번과 같지만 Mac OS/X의 이중 헤드 표시 장치용이에요. 11은 1번(프레임 순차)과 같지만 그래픽 카드가 지원하는 네이티브 방식 대신 Screen의 내장 방식을 써요. 100은 인터리브 라인 입체로 왼쪽 눈 이미지가 짝수 스캔라인에, 오른쪽 눈 이미지가 홀수 스캔라인에 표시돼요. 101은 인터리브 열 입체로 왼쪽 눈 이미지가 짝수 열에, 오른쪽 눈 이미지가 홀수 열에 표시되며 렌티큘러 시트나 패럴랙스 배리어 표시 같은 자동 입체 표시에 주로 써요. 102는 `PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo')`로, HDMI 입체 표시 장치에서 흔한 나란히 압축 입체예요. 103은 VR HMD 입체 표시 설정이에요.

`usedatapixx`를 0이 아닌 값으로 주면 연결된 VPixx DataPixx 장치를 입체 표시용으로 설정해요. `writeMovie`를 0이 아닌 값으로 주면 이 데모의 전체 수행을 담은 동영상 파일 `MyTestMovie.mov`를 현재 작업 디렉터리에 써요. 1이면 영상만 쓰고, 2이면 1초짜리 비프음이 열 번 이어지는 오디오 트랙도 함께 써요. `reduceCrossTalkGain`을 0보다 큰 값으로 주면 배경을 50% 회색으로 만들고 크로스토크 감소 셰이더를 시연해요.

[역주] 원문은 `Shadermodel`, `gfx-hardware`, `half-way`, `Mac OS/X`, `dualhead`로 표기하고, `usedatapixx`·`writeMovie`·`reduceCrossTalkGain` 설명은 주어 없이 시작해요.

파일 위치는 `Psychtoolbox/PsychDemos/ImagingStereoDemo.m`이에요.
