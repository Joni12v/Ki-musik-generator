# KI Musik – Standalone Edition 0.8.0

Eigenständige Edition des KI-Musik-Projekts. Sie ist von Home Assistant unabhängig und bietet eine lokale Weboberfläche.

## Projektdateien

Der vollständige Quellbaum liegt im Archiv **KI-Musik-Standalone-v0.8.0-source.zip** im Repository-Stamm. Das Archiv enthält außerdem das ursprüngliche Home-Assistant-Add-on separat unter `homeassistant-addon-original/`; dieses wird durch die Standalone-Portierung nicht ersetzt.

## Windows-Build

Im Tab **Actions** den Workflow **KI Musik Windows Installer** öffnen und **Run workflow** ausführen. Der Workflow entpackt das Quellarchiv in den Runner, installiert die Build-Abhängigkeiten, führt die Tests aus und versucht anschließend, den Windows-x64-Installer zu bauen.

Bei erfolgreichem Lauf wird das Artefakt **KI-Musik-Windows-x64** bereitgestellt. Der Installer ist erst erstellt, wenn der GitHub-Actions-Lauf erfolgreich abgeschlossen und das Artefakt vorhanden ist.

## Build- und Teststatus

Der Commit enthält Quellcode und Build-Skripte, keinen fertig kompilierten Installer. Der native Windows-Engine-Build und ein vollständiger Musikgenerierungs-Test müssen noch durch den Windows-Workflow beziehungsweise auf echter Zielhardware bestätigt werden.

## GPU-Unterstützung

Der Standalone-Code ist auf CUDA (NVIDIA), Vulkan (geeignete AMD-/Intel-GPUs) und CPU-Rückfall ausgelegt. Verwendet werden kann nur ein Backend, das tatsächlich in die jeweilige Engine-Binärdatei eingebaut wurde und zur Laufzeit verfügbar ist.
