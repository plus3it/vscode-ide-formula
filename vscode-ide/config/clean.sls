# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - vscode-ide.config.lin_clean
{%- elif grains.kernel == "Windows" %}
  - vscode-ide.config.win_clean
{%- endif %}

Avoid being a null-router (config/clean) - VSCode IDE:
  test.nop: []
