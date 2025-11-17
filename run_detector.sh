#!/bin/bash

# URL 인자($1)로 이미지를 다운로드합니다.
wget -O input.jpg "$1"

# 다운로드한 이미지로 YOLOv3 검출을 실행합니다.
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg