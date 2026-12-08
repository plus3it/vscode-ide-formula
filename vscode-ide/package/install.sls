# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - vscode-ide.package.lin_install
{%- elif grains.kernel == "Windows" %}
  - vscode-ide.package.winrepo
  - vscode-ide.package.win_install
{%- endif %}

Avoid being a null-router (package/install) - VSCode IDE:
  test.nop: []
