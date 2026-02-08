# Prison Empire Lockdown - Unity Project Generator
# Run this script to create the complete project

Write-Host "Creating Prison Empire Lockdown Project..." -ForegroundColor Green

# Create directory structure
$projectRoot = "PrisonEmpireLockdown"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Core"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Building"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Building/BuildingTypes"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Combat"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Gang"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/UI"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scripts/Network"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Prefabs/Buildings"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Prefabs/Gangsters"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Prefabs/UI"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Prefabs/Effects"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Scenes"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Materials"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Textures"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Audio"
New-Item -ItemType Directory -Force -Path "$projectRoot/Assets/Resources"
New-Item -ItemType Directory -Force -Path "$projectRoot/ProjectSettings"
New-Item -ItemType Directory -Force -Path "$projectRoot/Packages"

Write-Host "Directory structure created!" -ForegroundColor Green

# Create README
$readmeContent = @"
# Prison Empire: Lockdown

A prison-gang strategy MMO mobile game.

## Getting Started
1. Open this folder in Unity Hub
2. Use Unity 2022.3 LTS or newer
3. Open the MainMenu scene to start

## Project Structure
- Assets/Scripts/ - All game code
- Assets/Scenes/ - Game scenes
- Assets/Prefabs/ - Reusable objects
- Assets/Resources/ - Game assets

## Development
To build for Android/iOS:
1. Install platform modules in Unity Hub
2. Set build settings for target platform
3. Configure player settings

## Credits
Game Design: Your Name
Programming: Your Team
Art: Your Artists

"@
Set-Content -Path "$projectRoot/README.md" -Value $readmeContent

# Create manifest.json
$manifestContent = @'
{
  "dependencies": {
    "com.unity.collab-proxy": "2.0.5",
    "com.unity.ide.rider": "3.0.24",
    "com.unity.ide.visualstudio": "2.0.18",
    "com.unity.test-framework": "1.1.33",
    "com.unity.textmeshpro": "3.0.6",
    "com.unity.timeline": "1.7.4",
    "com.unity.ugui": "1.0.0",
    "com.unity.modules.ai": "1.0.0",
    "com.unity.modules.androidjni": "1.0.0",
    "com.unity.modules.animation": "1.0.0",
    "com.unity.modules.assetbundle": "1.0.0",
    "com.unity.modules.audio": "1.0.0",
    "com.unity.modules.cloth": "1.0.0",
    "com.unity.modules.director": "1.0.0",
    "com.unity.modules.imageconversion": "1.0.0",
    "com.unity.modules.imgui": "1.0.0",
    "com.unity.modules.jsonserialize": "1.0.0",
    "com.unity.modules.particlesystem": "1.0.0",
    "com.unity.modules.physics": "1.0.0",
    "com.unity.modules.physics2d": "1.0.0",
    "com.unity.modules.screencapture": "1.0.0",
    "com.unity.modules.terrain": "1.0.0",
    "com.unity.modules.terrainphysics": "1.0.0",
    "com.unity.modules.tilemap": "1.0.0",
    "com.unity.modules.ui": "1.0.0",
    "com.unity.modules.uielements": "1.0.0",
    "com.unity.modules.umbra": "1.0.0",
    "com.unity.modules.unityanalytics": "1.0.0",
    "com.unity.modules.unitywebrequest": "1.0.0",
    "com.unity.modules.unitywebrequestassetbundle": "1.0.0",
    "com.unity.modules.unitywebrequestaudio": "1.0.0",
    "com.unity.modules.unitywebrequesttexture": "1.0.0",
    "com.unity.modules.unitywebrequestwww": "1.0.0",
    "com.unity.modules.vehicles": "1.0.0",
    "com.unity.modules.video": "1.0.0",
    "com.unity.modules.vr": "1.0.0",
    "com.unity.modules.wind": "1.0.0",
    "com.unity.modules.xr": "1.0.0"
  }
}
'@
Set-Content -Path "$projectRoot/Packages/manifest.json" -Value $manifestContent

Write-Host "Project files created!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Open Unity Hub" -ForegroundColor Cyan
Write-Host "2. Click 'Add' and select the '$projectRoot' folder" -ForegroundColor Cyan
Write-Host "3. Open the project with Unity 2022.3 LTS or newer" -ForegroundColor Cyan
Write-Host "4. Start adding the C# scripts from the design document" -ForegroundColor Cyan