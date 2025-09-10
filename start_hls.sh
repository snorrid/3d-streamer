#!/bin/bash
# Start HLS stream from /dev/video0
ffmpeg -f v4l2 -i /dev/video0 -c:v h264_qsv -preset veryfast -tune zerolatency -f hls -hls_time 2 -hls_list_size 3 -hls_flags delete_segments /hls/stream.m3u8
