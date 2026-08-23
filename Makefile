# SPDX-License-Identifier: GPL-3.0-or-later

#    ----------------------------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    ----------------------------------------------------------------------
#
#    This program is free software: you can redistribute it and/or modify
#    it under the terms of the GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of the License, or
#    (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU Affero General Public License for more details.
#
#    You should have received a copy of the GNU Affero General Public License
#    along with this program.  If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
PREFIX ?= /usr/local
_PROJECT=evm-chains-info
_PROJECT_NPM=$(_PROJECT)
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man
NODE_DIR=$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)

_MAKE_LINK=\
  ln \
    -s
_MAKE_EXE=\
  chmod \
    755
_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755

DOC_FILES=\
  $(wildcard \
      *.rst)
SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)

all:

build-npm:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  build-npm

check: shellcheck

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(SCRIPT_FILES)

install: install-npm install-scripts install-doc install-man

install-scripts: install-node-scripts install-bash-scripts

install-bash-scripts:

	$(_INSTALL_EXE) \
	  "$(_PROJECT)/bash/$(_PROJECT)" \
	  "$(BIN_DIR)/$(_PROJECT)"

install-node-scripts:

	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  install-scripts


install-npm:

	cd \
	  "$(_PROJECT)/node"; \
	make \
	  "install-npm"
	$(_INSTALL_DIR) \
	  "$(BIN_DIR)"
	$(_MAKE_LINK) \
	  "$(BIN_DIR)/$(_PROJECT).js"
	  "$(BIN_DIR)/$(_PROJECT)" || \
	true
	$(_INSTALL_DIR) \
	  "$(LIB_DIR)"
	$(_MAKE_LINK) \
	  "$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" \
	  "$(LIB_DIR)/nodejs" || \
	true; \

install-doc:

	$(_INSTALL_FILE) \
	  $(DOC_FILES) \
	  -t \
	  "$(DOC_DIR)"

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	rst2man \
	  "man/$(_PROJECT).1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT).1"

uninstall-scripts:

	rm \
	 -rf \
	"$(DESTDIR)$(PREFIX)/bin/$(_PROJECT)"{"",".js"} \
	"$(LIB_DIR)" \
	"$(LIB_DIR)" \
	"$(NODE_DIR)"

.PHONY: check install install-doc install-man install-scripts shellcheck
