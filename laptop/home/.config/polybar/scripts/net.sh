#!/bin/sh
ip -o route get 1.1.1.1 2>/dev/null | sed -nE 's/.* dev ([^ ]+).*/\1/p' | grep . || echo offline
