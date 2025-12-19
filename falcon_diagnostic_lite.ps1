#
# |============================================================|
# | Lightweight CrowdStrike Falcon Sensor (Lite) - Windows     |
# | Author: CloudSecProTools                                   |
# | Email: cloudsecprotools@gmail.com                          |
# | Version: 1.0.0                                             |
# |============================================================|
####################################################################################################
#                                     Render-String (Open-Source Components Only)                  #
#                                          Copyright (C) 2025 CloudSecProTools                     #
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
$OutputDir = "C:\ProgramData\CrowdStrike\Diagnostics"
$LogFile = "$OutputDir\falcon_lite.log"

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

function Log {
    param ($Message)
    $Message | Tee-Object -FilePath $LogFile -Append
}

Log "Starting CrowdStrike Falcon Lite Diagnostic"

# Service check
$service = Get-Service -Name CSAgent -ErrorAction SilentlyContinue
if ($service -and $service.Status -eq "Running") {
    Log "Falcon sensor service is running"
} else {
    Log "Falcon sensor service is NOT running"
}

# Agent version
$falconctl = "C:\Program Files\CrowdStrike\falconctl.exe"
if (Test-Path $falconctl) {
    & $falconctl -g --version | Tee-Object -FilePath $LogFile -Append
}

# OS info
Get-ComputerInfo | Out-File "$OutputDir\system-info.txt"

# Limited logs
$logPath = "C:\ProgramData\CrowdStrike\Logs"
if (Test-Path $logPath) {
    Copy-Item $logPath "$OutputDir\Logs" -Recurse -Force
}

# ZIP
Compress-Archive -Path "$OutputDir\*" -DestinationPath "$OutputDir\falcon-diagnostic-lite.zip" -Force

Log "Lite diagnostic completed"
Log "Output: $OutputDir"
