{ pkgs, lib, ... }:

{
  programs.vscode = {
    enable = true;

    argvSettings = {
      enable-crash-reporter = true;
      crash-reporter-id = "8fda5cae-0e3d-4fd9-a983-8a584b6c53ea";
      password-store = "gnome-libsecret";
      locale = "zh-tw";
    };

    profiles.default = {
      userSettings = {
        "terminal.integrated.initialHint" = false;
        "files.autoSave" = "onFocusChange";
        "explorer.confirmDragAndDrop" = false;
        "telemetry.telemetryLevel" = "error";
        "update.mode" = "none";

        "git.autofetch" = true;
        "git.confirmSync" = false;
        "git.openRepositoryInParentFolders" = "always";

        "editor.formatOnSave" = true;
        "editor.formatOnPaste" = true;
        "editor.formatOnType" = true;
        "editor.wordWrap" = "on";
        "editor.bracketPairColorization.independentColorPoolPerBracketType" = true;

        "workbench.secondarySideBar.defaultVisibility" = "hidden";
        "workbench.editorAssociations" = {
          "{git,gitlens,chat-editing-snapshot-text-model,copilot,git-graph,git-graph-3}:/**/*.qrc" =
            "default";
          "*.qrc" = "qt-core.qrcEditor";
        };

        "python.defaultInterpreterPath" = lib.getExe pkgs.python3;

        "markdown.updateLinksOnFileMove.enabled" = "always";

        "qt-core.showWelcomePageOnActivation" = false;

        "qt-qml.qmlls.customExePath" = lib.getExe' pkgs.kdePackages.qtdeclarative "qmlls";
        "qt-qml.doNotAskForQmllsDownload" = true;
        "qt-qml.qmlls.useQmlImportPathEnvVar" = true;
        "qt-qml.qmlls.customArgs" = [ "-E" ];

        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.hiddenLanguageServerErrors" = [
          "textDocument/definition"
          "textDocument/formatting"
        ];
        "nix.serverSettings" = {
          "nixd" = {
            "formatting" = {
              "command" = [ "nixfmt" ];
            };
          };
        };

        "platformio-ide.useBuiltinPython" = false;
        "platformio-ide.customPATH" = "${pkgs.python3}/bin:${pkgs.platformio}/bin";
        "platformio-ide.disablePIOHomeStartup" = true;
      };

      extensions = with pkgs.vscode-marketplace; [
        ms-ceintl.vscode-language-pack-zh-hant

        ms-vscode-remote.remote-ssh
        ms-vscode.vscode-serial-monitor

        datakurre.devenv
        usernamehw.errorlens

        jnoortheen.nix-ide
        leanprover.lean4
        ms-python.python
        ms-python.black-formatter
        rust-lang.rust-analyzer
        ms-vscode.cpptools-extension-pack
        ms-vscode.cpptools

        myriad-dreamin.tinymist
        mechatroner.rainbow-csv
        theqtcompany.qt-core
        theqtcompany.qt-qml
        tamasfe.even-better-toml
        tomoki1207.pdf

        platformio.platformio-ide
      ];
    };
  };
}
