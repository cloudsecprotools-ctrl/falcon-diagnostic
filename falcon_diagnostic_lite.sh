
---

#
# |============================================================|
# | Lightweight CrowdStrike Falcon Sensor (Lite)  - Linux      |
# | Author: CloudSecProTools                                   |
# | Email: cloudsecprotools@gmail.com                          |
# | Version: 1.0.0                                             |
# |============================================================|
#
####################################################################################################
#                                     Render-String (Open-Source Components Only)                  #
#                                         Copyright (C) 2025 CloudSecProTools                      #
####################################################################################################
# Permission is hereby granted, free of charge, to any person obtaining a copy of this software    #
# and associated documentation files (the “Software”), to deal in the Software without restriction,#
# including without limitation the rights to use, copy, modify, merge, publish, distribute,        #
# sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is    #
# furnished to do so, subject to the following conditions:                                         #
#                                                                                                  #
# The above copyright notice and this permission notice shall be included in all copies or         #
# substantial portions of the Software.                                                            #
#                                                                                                  #
# THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING    #
# BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND       #
# NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM,     #
# DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,   #
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.          #
####################################################################################################

####################################################################################################
#                                       Commercial / Full Version Notice                           #
# The complete version of Render-String, including advanced features and full functionality, is    #
# proprietary and not included in this MIT-licensed release.                                       #
#                                                                                                  #
# - The full version is not publicly shared or redistributable.                                    #
# - Access to the full version requires a paid commercial license.                                 #
# - No warranty, guarantee, or support is provided for either the commercial or open-source        #
#   portions unless explicitly stated in a written contract.                                       #
#                                                                                                  #
# Use of the full version without a valid commercial license is strictly prohibited.               #
####################################################################################################
#
```bash
#!/usr/bin/env bash

set -euo pipefail

OUTPUT_DIR="/tmp/falcon-diagnostic"
LOG_FILE="$OUTPUT_DIR/falcon_lite.log"

mkdir -p "$OUTPUT_DIR"

log() {
    echo "[INFO] $1" | tee -a "$LOG_FILE"
}

log "Starting CrowdStrike Falcon Lite Diagnostic"

# Check service
if systemctl is-active falcon-sensor >/dev/null 2>&1; then
    log "Falcon sensor service is running"
else
    log "Falcon sensor service is NOT running"
fi

# Agent version
if command -v falconctl >/dev/null 2>&1; then
    falconctl -g --version | tee -a "$LOG_FILE"
else
    log "falconctl not found"
fi

# Host ID
if [ -f /opt/CrowdStrike/falconctl ]; then
    /opt/CrowdStrike/falconctl -g --cid | tee -a "$LOG_FILE"
fi

# OS info
log "OS Information:"
uname -a | tee -a "$LOG_FILE"

# Limited log collection
if [ -d /var/log/falcon ]; then
    cp -r /var/log/falcon "$OUTPUT_DIR/" 2>/dev/null || true
fi

# ZIP
tar czf "$OUTPUT_DIR/falcon-diagnostic-lite.tar.gz" -C "$OUTPUT_DIR" .

log "Lite diagnostic completed"
log "Output: $OUTPUT_DIR"
