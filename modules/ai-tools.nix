# AI packages and modules
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    codex
    # claude
    aider-chat
  ];

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;

    # Enable the browser dashboard and keep it local until authentication and
    # a reverse proxy are configured.
    environment = {
      HERMES_DASHBOARD = "1";
      HERMES_DASHBOARD_HOST = "127.0.0.1";
      HERMES_DASHBOARD_PORT = "9119";
    };

    settings.kanban.dispatch_in_gateway = true;
  };

  # Hardware acceleration is selected by each host through services.ollama.package.
  services.ollama = {
    enable = true;
  };

  # Browser UI for the local Ollama service; keep it local until access control
  # and a reverse proxy are configured.
  services.open-webui = {
    enable = true;
    host = "127.0.0.1";
    port = 8080;
    environment.OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
  };
}
