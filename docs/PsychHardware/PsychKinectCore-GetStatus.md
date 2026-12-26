# PsychKinectCore('GetStatus') — 현재 상태 구조체 반환 (미완성)

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-GetStatus
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `status = PsychKinect('GetStatus', kinectPtr);`예요. `kinectPtr` Kinect 상자의 현재 상태를 담은 구조체를 가져온다고 적혀 있어요.

다만 원문은 완전히 구현되지 않았고 콘솔에 디버그 출력만 반환한다고 대문자로 경고해요. 따라서 `status` 구조체의 실제 필드는 미확인이에요.

[역주] 페이지 제목은 PsychKinectCore('GetStatus')인데 호출 구문은 PsychKinect('GetStatus', …)로 적혀 있어요.
