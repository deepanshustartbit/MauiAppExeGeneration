# .NET MAUI Windows EXE Generation Guide

## 📌 Overview

This guide explains how to generate a working **.NET MAUI Windows EXE application** and package it into a **single installer (.exe)** for client distribution.

---

## 🚀 Step 1: Create New .NET MAUI Project (.NET 8)

* Currently, **.NET MAUI is stable with .NET 8**
* Create a new MAUI project
* Modify the `.csproj` file to target **Windows only**

---

## ⚙️ Update `.csproj` File

Replace your existing `.csproj` with the following:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <TargetFramework>net8.0-windows10.0.19041.0</TargetFramework>

    <OutputType>Exe</OutputType>
    <UseMaui>true</UseMaui>
    <SingleProject>true</SingleProject>

    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>

    <ApplicationTitle>MyMauiApp</ApplicationTitle>
    <ApplicationId>com.companyname.mymauiapp</ApplicationId>

    <ApplicationDisplayVersion>1.0</ApplicationDisplayVersion>
    <ApplicationVersion>1</ApplicationVersion>

    <SupportedOSPlatformVersion>10.0.17763.0</SupportedOSPlatformVersion>
    <TargetPlatformMinVersion>10.0.17763.0</TargetPlatformMinVersion>

    <RuntimeIdentifier>win-x64</RuntimeIdentifier>
    <WindowsPackageType>None</WindowsPackageType>
  </PropertyGroup>

  <ItemGroup>
    <MauiIcon Include="Resources\AppIcon\appicon.svg" />
    <MauiImage Include="Resources\Images\*" />
    <MauiFont Include="Resources\Fonts\*" />
    <MauiAsset Include="Resources\Raw\**" LogicalName="%(RecursiveDir)%(Filename)%(Extension)" />
  </ItemGroup>

  <ItemGroup>
    <PackageReference Include="Microsoft.Maui.Controls" Version="8.0.3" />
    <PackageReference Include="Microsoft.Extensions.Logging.Debug" Version="8.0.0" />
  </ItemGroup>

</Project>
```

---

## 🧹 Remove Unnecessary Platforms

Delete the following folders:

```
Platforms/Android
Platforms/iOS
Platforms/MacCatalyst
Platforms/Tizen
```

Keep only:

```
Platforms/Windows
```

---

## 🏗️ Build the Application

Run the following commands:

```bash
dotnet clean
dotnet restore
dotnet publish -c Release -r win-x64 --self-contained false
```

---

## 📁 Output Location

```
bin\Release\net8.0-windows10.0.19041.0\win-x64\publish\
```

Run the application:

```
YourApp.exe
```

### ⚠️ Note:

* The EXE requires all files in the `publish` folder
* You must share the **entire folder** for the app to work

---

## 📦 Create Single Installer (.exe)

To distribute as a single file, use **Inno Setup**

### 🔽 Download:

https://jrsoftware.org/isdl.php

---

## 📝 Create Installer Script

Create a file: `setup.iss`

```ini
[Setup]
AppName=MauiApp2
AppVersion=1.0
DefaultDirName={pf}\MauiApp2
DefaultGroupName=MauiApp2
OutputDir=.
OutputBaseFilename=setup
Compression=lzma
SolidCompression=yes

[Files]
Source: "C:\Path\To\Your\publish\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
Name: "{group}\MauiApp2"; Filename: "{app}\MauiApp2.exe"
Name: "{commondesktop}\MauiApp2"; Filename: "{app}\MauiApp2.exe"

[Run]
; Install Windows App Runtime (REQUIRED)
Filename: "https://aka.ms/windowsappsdk/1.4/latest/windowsappruntimeinstall-x64.exe"; Flags: shellexec waituntilterminated

; Launch app after install
Filename: "{app}\MauiApp2.exe"; Description: "Launch App"; Flags: nowait postinstall
```

---

## ⚙️ Generate Installer

1. Open **Inno Setup Compiler**
2. Open `setup.iss`
3. Press **F9 (Compile)**

---

## 🎯 Final Output

```
setup.exe
```

---

## ✅ How Client Uses It

1. Double-click `setup.exe`
2. Runtime installs automatically
3. App installs
4. App launches successfully

---

## 📌 Summary

| Step                | Result                     |
| ------------------- | -------------------------- |
| Build MAUI app      | Working EXE (folder-based) |
| Use Inno Setup      | Single installer (.exe)    |
| Add runtime install | Works on any system        |

---

## 🎉 Final Result

* ✔ Professional installer
* ✔ No manual dependency setup
* ✔ Works on any Windows system
* ✔ Easy for client use

---
