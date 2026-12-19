# AI packages and modules
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama
    codex
    claude
    hermes
  ];
}