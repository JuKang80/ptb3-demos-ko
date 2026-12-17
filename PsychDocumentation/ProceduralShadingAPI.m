% ProceduralShadingAPI - 절차적 셰이딩에 유용한 문서:
%
% 절차적 셰이딩을 위한 파라미터:
%
% 파라미터화된 텍스처나 텍스처와 유사한 자극을 그리기 위해 절차적 셰이더에 데이터를 전달하는 방법은 세 가지가 있습니다:
%
% 1. 텍스처 데이터: Screen('MakeTexture', ...., shader)를 통해 절차적 텍스처를 생성하는 경우, 즉 텍스처
%    행렬에 GLSL 셰이더를 부착하는 경우 이미지 데이터나 기타 2D 데이터를 전달할 수 있습니다. 예를 들어 의미 있는 데이터를 담은
%    행렬, 가령 미리 계산된 조회 테이블 등을 전달할 수 있습니다. 셰이더는 임의의 텍셀(texel) 위치에서 해당 행렬/이미지에 접근할
%    수 있습니다. 이는 변하지 않는 내용, 즉 텍스처 이미지 행렬에 인코딩할 수 있는 정적 데이터에 적합합니다. 이러한 텍스처나 조회
%    테이블은 클 수 있지만, 메모리와 대역폭을 많이 소모합니다.
%
% 2. 자주 변하지 않는 파라미터: 실제로 변하긴 하지만 그리 자주 변하지 않는 파라미터, 예를 들어 시행마다 한 번씩 또는 자극 프레임마다
%    한 번씩만 변하는 파라미터는 glUniform() 저수준 OpenGL 명령을 통해 유니폼(uniform)으로 셰이더에 전달할 수
%    있습니다. 유니폼 값은 언제든지 동적으로 변경할 수 있지만, 변경할 때마다 약간의 오버헤드가 발생하므로 너무 자주 변경하면 자극 그리기
%    속도가 크게 저하될 수 있습니다.
%
% 3. 자주 변하는 파라미터: 그려지는 텍스처마다 한 번씩 변하는 파라미터, 예를 들어 한 이미지에 많은 Gabor 패치를 그리기 위한 Gabor별
%    파라미터는 소위 버텍스(vertex) 속성(attribute)으로 전달할 수 있습니다. 이러한 파라미터는
%    Screen('DrawTexture(s)')에 직접 전달되어 하드웨어로 효율적으로 전송됩니다. 하지만 이러한 속성의 개수는 작은 값으로
%    제한됩니다. 예를 들어 ATI Radeon X1600은 이러한 속성을 최대 16개까지 지원합니다. 코드를 다양한 그래픽 하드웨어에서
%    이식 가능하게 유지하려면 이 옵션을 아껴 사용해야 합니다.
%
% 다음 버텍스 속성은 버텍스 셰이더 내부에서 접근할 수 있습니다:
%
% 버텍스 속성과 그 의미(해당 Screen('DrawTexture(s)') 파라미터 기준 정렬):
%
% 'srcRect':
%
% vec4 gl_TexCoord : 회전이나 크기 조정 변환 전(즉, TEXTURE_MATRIX 전)에
%                    Screen('DrawTexture(s)')가 그릴 원본 텍스처 모서리의 (x,y,z,w) 위치입니다.
%                    현재 버텍스에 따라 (x,y) 성분은 'srcRect' 파라미터에 지정된 대로 왼쪽 위, 오른쪽 위, 왼쪽
%                    아래 또는 오른쪽 아래 위치를 인코딩합니다. (z,w) 성분은 현재 사용되지 않으며 기본값은
%                    (0,1)입니다.
%
% attribute vec4 srcRect : 'DrawTexture' 명령에 전달된 'srcRect' 매개변수:
%                          srcRect.xyzw = [left top right bottom].
%
%
% 'dstRect':
%
% vec4 gl_Vertex : 회전이나 스케일 변환 이전(즉, MODELVIEW_MATRIX 이전)에
%                  Screen('DrawTexture(s)')가 그릴 "텍스처가 입혀진" 쿼드의 모서리 위치
%                  (x,y,z,w)입니다. 현재 버텍스(vertex)에 따라 (x,y) 컴포넌트는 'dstRect' 매개변수에
%                  지정된 대로 왼쪽 위, 오른쪽 위, 왼쪽 아래 또는 오른쪽 아래 위치를 나타냅니다. (z,w) 컴포넌트는 현재
%                  사용되지 않으며 기본값은 (1,1)입니다.
%
% attribute vec4 dstRect : 'DrawTexture' 명령에 전달된 'dstRect' 매개변수:
%                          dstRect.xyzw = [left top right bottom].
%
%
% 텍스처의 크기:
%
% attribute vec4 sizeAngleFilterMode : sizeAngleFilterMode.xy에는 기반 텍스처 또는 가상
%                                      텍스처의 너비와 높이가 텍셀(texel) 단위로 들어 있습니다.
%
%
% 'rotationAngle':
%
% attribute vec4 sizeAngleFilterMode : sizeAngleFilterMode.z에는 'rotationAngle'
%                                      매개변수가 도 단위로 들어 있습니다(즉, 0-360).
%
%
% 'filterMode':
%
% attribute vec4 sizeAngleFilterMode : sizeAngleFilterMode.w에는
%                                      'filterMode' 매개변수가 들어 있습니다.
%
%
% 'modulateColor' 또는 'globalAlpha':
%
% vec4 gl_Color : 고정 기능 파이프라인이 전달한 색상을 포함합니다. 일부 시스템(예: MacOS/X 10.4.x 이하)에서는 이
%                 값들이 0.0 - 1.0 범위로 클램프될 수 있습니다.
%
% attribute vec4 modulateColor : 클램프되지 않은 색상/알파를 포함합니다. gl_Color와 동일하지만, 어떤
%                                시스템에서도 0-1 범위로 클램프되지 않음이 보장됩니다.
%
% .r, .g, .b 컴포넌트에는 'modulateColor' 인수의 RGB 값이 들어 있거나, 지정되지 않은 경우 (1,1,1)가 들어
% 있습니다. .a 컴포넌트에는 'modulateColor'가 지정된 경우 A 알파 값이, 'modulateColor'는 지정되지 않았지만
% 'globalAlpha'가 지정된 경우 'globalAlpha' 값이, 'modulateColor'와 'globalAlpha' 모두 설정되지
% 않은 경우 1.0이 들어 있습니다.
%
% 'modulateColor'가 지정된 경우 "color" 값들이 Screen('ColorRange')로 설정된 색상 범위 재매핑의 영향을
% 받는다는 점에 유의하세요. 'modulateColor'를 사용하여 일반(색상이 아닌 종류의) 매개변수를 전달하려면 일관된 결과를 위해 색상
% 범위를 0.0-1.0으로 설정하는 것이 좋습니다.
%
% 
% 'auxParameters':
%
% attribute vec4 auxParameters0 : 'DrawTexture(s)'에 전달된 'auxParameters' 벡터 또는
%                                 행렬의 처음 네 컴포넌트가 들어 있습니다(있는 경우). 이 값들은 어떤 변환도 없이
%                                 그대로 전달되며, 추가 매개변수를 셰이더에 효율적으로 전달하는 좋은 방법입니다.
%
% 'auxParameters' 행렬의 나머지 컴포넌트는 다음에 할당됩니다:
% attribute vec4 auxParameters1
% attribute vec4 auxParameters2
% attribute vec4 auxParameters3
% attribute vec4 auxParameters4
% attribute vec4 auxParameters5
% attribute vec4 auxParameters6
% attribute vec4 auxParameters7
%
% 이러한 매개변수의 현재 개수는 PTB에 의해 8*4 = 32개의 부동 소수점 값으로 제한되지만, 구형 그래픽 하드웨어에서는 허용되는 매개변수
% 개수의 상한이 더 낮을 수 있습니다.
