# VideoRecordingDemo — 비디오 캡처·무비 파일 기록 데모

> 📘 원문 번역본: [VideoRecordingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoRecordingDemo.md)

기본 비디오 소스와 선택적 오디오 소스를 지정한 코덱으로 인코딩해 무비 파일로 저장하는 데모입니다. 기록 중 실시간 미리보기를 제공하며 아무 키나 누르면 기록을 종료합니다.

## 자주 쓰는 예시

```matlab
VideoRecordingDemo('trial_video.mov');                 % 시스템 기본 코덱으로 창 미리보기 녹화
VideoRecordingDemo('trial_av.mov', 0, 1, 1, 1, 0);     % 오디오 포함 녹화
VideoRecordingDemo('trial_fast.mov', 0, 0, 0);         % 미리보기 끄기(저사양 CPU 부하 절감)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 출력 무비 파일 이름(기존 파일이 있으면 덮어씀) | *(필수)* |
| `codec` | 인코딩에 사용할 비디오 코덱 유형(세부 목록은 소스 코드·`help VideoRecording` 참고) | `0` (시스템 기본 코덱) |
| `withsound` | `0`이 아니면 기본 오디오 소스도 함께 기록 | `0` |
| `showit` | `0`이 아니면 기록 중 화면에 미리보기 표시(`0`이면 시스템 부하 절감) | `1` |
| `windowed` | `0`이 아니면 전체 화면 대신 화면 왼쪽 위 창에 표시 | `1` |
| `deviceId` | 비디오 캡처 장치 인덱스 | `0` (기본 캡처 장치) |

## 주의할 점

- 모든 OS에서 GStreamer를, Linux·macOS에서 DC1394 엔진을 지원합니다. 특히 macOS·Windows에서는 안정적인 녹화를 위해 소스 코드를 확인해 환경에 맞는 코덱과 옵션을 골라야 합니다(MPEG-4/H.264는 품질·압축 균형이 좋으나 H.264는 CPU 부하가 크며, DV·컴포넌트 코덱은 CPU 부하가 적은 대신 파일 크기가 매우 큽니다).
- 저사양 PC에서 프레임 드롭을 방지하려면 `showit = 0`으로 미리보기를 끄는 것이 효과적입니다.
- Linux에서 비표준 카메라가 GStreamer 오류를 내면 실행 전 `setenv('GST_V4L2_USE_LIBV4L2', '1')`을 설정해 우회하고, Surface Pro 6 등 일부 Windows 10 내장 카메라는 `Screen('OpenVideoCapture')`의 `pixeldepth`를 `6`(YUV-I420)으로 명시해야 합니다. 파일 위치는 `Psychtoolbox/PsychDemos/VideoRecordingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoRecordingDemo](https://psychtoolbox.org/docs/VideoRecordingDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [VideoMultiCameraCaptureDemo](VideoMultiCameraCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
