# MandelbrotDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MandelbrotDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MandelbrotDemo — GPU 셰이더로 만델브로 집합을 그리는 절차적 텍스처 데모](../../docs/PsychDemos/MandelbrotDemo.md)

---

##### > Psychtoolbox > PsychDemos

`MandelbrotDemo` — 프랙탈 만델브로 집합(fractal Mandelbrot set)의 GPU 시각화입니다.

이 데모는 Psychtoolbox에서 "절차적 텍스처(procedural textures)"를 사용하는 방법을 보여 줍니다. 절차적 텍스처는 메모리에 이미지 행렬로 직접 표현되는 텍스처가 아니라, 텍스처를 그리는 순간 작은 알고리즘(셰이더, shader)을 통해 이미지 내용이 즉석에서(on the fly) 생성되는 텍스처입니다. 셰이더는 이미지 내용을 생성하기 위해 평가하는 수학 공식이나 모델을 구현하거나, 데이터 행렬의 내용을 읽어 그림으로 변환합니다. Psychtoolbox는 순수 알고리즘으로 생성되는 무제한 크기의 순수 가상 텍스처(purely virtual textures)와, 알고리즘이 텍스처의 내용을 변환해 그리는 하이브리드 텍스처(hybrid textures)를 모두 지원합니다.

이 알고리즘은 GLSL 셰이더 프로그램(정점 셰이더(vertex shader), 프리미티브 셰이더(primitive shader), 프래그먼트 셰이더(fragment shader) 또는 이들의 조합)으로 구현해야 합니다. 셰이더 프로그램은 파일에서 읽어 컴파일한 뒤 텍스처 생성 시점에 텍스처에 연결됩니다. 절차적 텍스처는 최소한 하드웨어 프래그먼트 셰이더를 충분히 지원하는 그래픽 하드웨어에서만 동작합니다.

이 데모는 유명한 프랙탈 만델브로 집합을 시각화하는 수학 공식을 프래그먼트 셰이더로 구현합니다. 이 셰이더는 순수 가상 텍스처에 연결됩니다. 텍스처는 표준 `Screen('DrawTexture')` 명령으로 그려지며, 그래픽 프로세서가 텍스처를 그리는 동안 만델브로 공식을 평가해 즉석에서 만델브로 집합 이미지를 생성합니다.

하위 영역(`'DrawTexture'`의 `sourceRect` 매개변수)을 선택하면 만델브로 집합의 특정 영역을 확대(zoom)할 수 있습니다.

이 구현은 그려지는 각 픽셀당 최대 150회 방정식을 반복(iterations)하므로 구형 하드웨어에서는 느릴 수 있습니다.

데모에서는 마우스를 부드럽게 움직여 집합 내부를 이동(scroll)하고, 마우스 왼쪽/오른쪽 버튼으로 집합을 확대/축소할 수 있습니다. 키보드의 아무 키나 누르면 데모가 종료됩니다.

Wikipedia([https://www.wikipedia.org](https://www.wikipedia.org))에서 `"Mandelbrot set"`을 검색하면 만델브로 집합에 대한 친절한 설명을 볼 수 있습니다.

이 데모에 사용된 셰이더는 OpenGL Shading Language 안내서인 "Orange book"의 일부입니다. 코드의 저작권은 3DLabs에 있습니다. 라이선스는 `PsychDemos/OpenGLDemos/GLSLDemoShaders/` 하위 폴더의 `3DLabs-License.txt` 파일을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MandelbrotDemo.m`
