{ lib, python3, hyprland }:

python3.pkgs.buildPythonApplication {
  pname = "hyprland-keyboard-changer";
  version = "0.0.5";

  src = ./.;
  format = "other";

  propagatedBuildInputs = [ hyprland ];

  installPhase = ''
    install -Dm755 hyprland-change-keyboard-layout $out/bin/hyprland-change-keyboard-layout
    install -Dm755 hyprland-get-keyboard-layout    $out/bin/hyprland-get-keyboard-layout
  '';

  meta = {
    description = "Monitors and changes the keyboard layout on Hyprland";
    homepage    = "https://pagure.io/checkupdate";
    license     = lib.licenses.gpl3Only;
    maintainers = [ ];
    platforms   = lib.platforms.linux;
    mainProgram = "hyprland-change-keyboard-layout";
  };
}
