# 1. 기본 이미지 설정
FROM ubuntu:latest

# 2. Darknet 빌드 및 실행에 필요한 패키지 설치
RUN apt-get update && \
    apt-get install -y \
    build-essential \
    git \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 3. Darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet /opt/darknet

# 4. 작업 디렉토리 변경
WORKDIR /opt/darknet

# 5. Darknet 빌드 (Make)
RUN make

# 6. YOLOv3 가중치 파일 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 7. 래퍼 스크립트를 컨테이너에 복사
COPY run_detector.sh .

# 8. 스크립트 실행 권한 부여
RUN chmod +x run_detector.sh

# 9. 컨테이너 실행 시 래퍼 스크립트를 실행하도록 설정
ENTRYPOINT ["./run_detector.sh"]