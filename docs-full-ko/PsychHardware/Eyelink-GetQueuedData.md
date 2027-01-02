# Eyelink('GetQueuedData') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-GetQueuedData
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('GetQueuedData') — 링크 큐의 샘플·이벤트 일괄 추출](../../docs/PsychHardware/Eyelink-GetQueuedData.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[samples, events, drained] = Eyelink('GetQueuedData' [, eye])
```

링크(link)에서 모든 샘플과 이벤트를 큐에서 꺼냅니다(dequeue).
열(column)이 각 항목이고 행(row)이 Eyelink 샘플 구조체의 필드인 `double` 행렬을 반환합니다.
반환 플래그 `drained`는 큐가 모두 비워졌는지, 아니면 이 함수를 다시 호출해야 하는지를 나타냅니다.
`eye` 인자(`EyelinkInitDefaults`가 반환하는 `LEFT_EYE` 또는 `RIGHT_EYE`)를 함께 전달하면 `samples`에 해당 눈의 raw 필드가 포함됩니다.
큐에서 항목을 충분히 자주 꺼내지 않으면 가장 오래된 항목들이 `LOSTDATAEVENT`로 대체되며, 데이터가 유실된 위치의 샘플 레코드에 나타납니다(`type` 외의 필드는 `MISSING_DATA`로 설정됩니다).

샘플(`samples`) 행 구성은 다음과 같습니다.

1. 샘플 시각(카메라가 눈을 촬영한 시각, 트래커 활성화 이후 밀리초 단위)
2. `type` (항상 `EyelinkInitDefaults`가 반환하는 `SAMPLE_TYPE` 또는 `LOSTDATAEVENT`)
3. `flags` (어떤 종류의 데이터가 존재하며 어느 눈에 해당하는지 나타내는 비트 — `eye_data.h` 참조)
4. 왼쪽 동공 중심 x (카메라 좌표)
5. 오른쪽 동공 중심 x (카메라 좌표)
6. 왼쪽 동공 중심 y (카메라 좌표)
7. 오른쪽 동공 중심 y (카메라 좌표)
8. 왼쪽 `HEADREF` x (각도 시선 좌표)
9. 오른쪽 `HEADREF` x (각도 시선 좌표)
10. 왼쪽 `HEADREF` y (각도 시선 좌표)
11. 오른쪽 `HEADREF` y (각도 시선 좌표)
12. 왼쪽 동공 크기 (임의 단위, `pupil_size_diameter` 명령으로 선택한 면적 또는 직경)
13. 오른쪽 동공 크기 (임의 단위, `pupil_size_diameter` 명령으로 선택한 면적 또는 직경)
14. 왼쪽 시선 위치 x (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
15. 오른쪽 시선 위치 x (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
16. 왼쪽 시선 위치 y (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
17. 오른쪽 시선 위치 y (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
18. 각도 해상도 x (시선 위치 기준, 시각도(visual degree)당 화면 픽셀 수)
19. 각도 해상도 y (시선 위치 기준, 시각도(visual degree)당 화면 픽셀 수)
20. `status` (오류 및 상태 플래그 — EyeLink II 및 EyeLink 1000에서만 유용하며 CR 상태와 추적 오류를 보고함. `eye_data.h` 참조)
21. `input` (입력 포트의 데이터)
22. 버튼 입력 데이터: 상위 8비트는 직전 샘플 대비 변화 여부를 나타내고, 하위 8비트는 버튼 8(MSB)부터 버튼 1(LSB)까지의 현재 상태를 나타냄
23. 헤드 트래커(head-tracker) 데이터 유형 (`0` = 없음)
24. 헤드 트래커 데이터 (사전 스케일링되지 않음) 1
25. 헤드 트래커 데이터 (사전 스케일링되지 않음) 2
26. 헤드 트래커 데이터 (사전 스케일링되지 않음) 3
27. 헤드 트래커 데이터 (사전 스케일링되지 않음) 4
28. 헤드 트래커 데이터 (사전 스케일링되지 않음) 5
29. 헤드 트래커 데이터 (사전 스케일링되지 않음) 6
30. 헤드 트래커 데이터 (사전 스케일링되지 않음) 7
31. 헤드 트래커 데이터 (사전 스케일링되지 않음) 8

raw 샘플 필드를 요청하면 다음 행들이 추가로 나타납니다.

32. 동공의 raw x 센서 위치
33. 동공의 raw y 센서 위치
34. 각막 반사(corneal reflection)의 raw x 센서 위치
35. 각막 반사의 raw y 센서 위치
36. raw 동공 면적
37. raw 각막 반사 면적
38. raw 동공 너비
39. raw 동공 높이
40. raw 각막 반사 너비
41. raw 각막 반사 높이
42. 센서 위 추적 창(tracking window)의 raw x 위치
43. 센서 위 추적 창의 raw y 위치
44. `(raw 동공 x) - (raw 각막 반사 x)`
45. `(raw 동공 y) - (raw 각막 반사 y)`
46. 두 번째 각막 반사 후보의 raw 면적
47. 두 번째 각막 반사 후보의 raw x 센서 위치
48. 두 번째 각막 반사 후보의 raw y 센서 위치

### raw 필드에 대하여

일반 샘플에는 각막 반사 데이터가 포함되어 있지 않지만, 일부(비도약안구운동 기반, non-saccade-based) 캘리브레이션 방법에서는 이 정보가 필요합니다.
EyeLink 1000은 이 정보를 `'raw'` 샘플의 일부로 전송하도록 구성할 수 있으며, 이 함수를 사용하기 전에 해당 설정이 필요합니다.
SR-Research의 Sol Simpson은 이 기능이 공식적으로 지원되거나 보장되지 않는다는 점을 강조합니다.

1. 최신 소프트웨어 개발자 키트(SDK)에서 `Eyelink.dll`을 설치해야 합니다:
   - Windows: https://www.sr-support.com/forums/showthread.php?t=6
   - OS X: https://www.sr-support.com/forums/showthread.php?t=15
   - 최신 트래커 호스트 소프트웨어: https://www.sr-support.com/forums/showthread.php?t=179
2. 다음 명령을 실행합니다.

   ```matlab
   Eyelink('command', 'link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
   Eyelink('command', 'inputword_is_window = ON');
   ```

   추가 정보:
   - `HMARKER`(원래 EyeLink 2의 적외선 머리 추적 마커용)와 `INPUT`(원래 TTL 라인용)이 추가 데이터를 담도록 임시 변통(jury-rigged)되어 사용됩니다.
   - `.edf` 파일에도 raw 샘플을 수집하려면 `file_sample_data`를 함께 설정할 수 있습니다.
   - 주의(CAUTION): 사용 중인 환경과 트래커에서는 동작할 수도, 동작하지 않을 수도 있습니다.

이벤트(`events`) 행 구성은 다음과 같습니다.

1. 이벤트의 유효 시각(effective time)
2. 이벤트 유형(event type)
3. `read` (어떤 데이터 필드에 유효한 데이터가 들어 있는지 나타내는 비트 — `eye_data.h` 참조)
4. 눈(`eye`)
5. 시작 시각(start time)
6. 종료 시각(end time)
7. `HEADREF` 시선 위치 시작점 x
8. `HEADREF` 시선 위치 시작점 y
9. 디스플레이 시선 위치 시작점 x (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
10. 디스플레이 시선 위치 시작점 y (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
11. 시작 동공 크기 (임의 단위, `pupil_size_diameter` 명령으로 선택한 면적 또는 직경)
12. `HEADREF` 시선 위치 종료점 x
13. `HEADREF` 시선 위치 종료점 y
14. 디스플레이 시선 위치 종료점 x (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
15. 디스플레이 시선 위치 종료점 y (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
16. 종료 동공 크기 (임의 단위, `pupil_size_diameter` 명령으로 선택한 면적 또는 직경)
17. `HEADREF` 시선 위치 평균 x
18. `HEADREF` 시선 위치 평균 y
19. 디스플레이 시선 위치 평균 x (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
20. 디스플레이 시선 위치 평균 y (`screen_pixel_coords` 명령으로 설정한 픽셀 좌표)
21. 평균 동공 크기 (임의 단위, `pupil_size_diameter` 명령으로 선택한 면적 또는 직경)
22. 평균 시선 속도 크기(절댓값, 초당 시각도 단위)
23. 최대 시선 속도 크기(절댓값, 초당 시각도 단위)
24. 시작 시선 속도 (초당 시각도 단위)
25. 종료 시선 속도 (초당 시각도 단위)
26. 시작 각도 해상도 x (시각도당 화면 픽셀 수)
27. 종료 각도 해상도 x (시각도당 화면 픽셀 수)
28. 시작 각도 해상도 y (시각도당 화면 픽셀 수)
29. 종료 각도 해상도 y (시각도당 화면 픽셀 수)
30. `status` (해당 이벤트에 속한 모든 샘플에서 수집된 오류 및 상태 플래그 — EyeLink II 및 EyeLink 1000에서만 유용하며 CR 상태와 추적 오류를 보고함. `eye_data.h` 참조)
