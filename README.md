[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (-------------------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026  Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (-------------------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the GNU Affero)
[comment]: <> (General Public License as published by the Free)
[comment]: <> (Software Foundation, either version 3 of the License.)

[comment]: <> (This program is distributed in the hope that it will be useful,)
[comment]: <> (but WITHOUT ANY WARRANTY; without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the)
[comment]: <> (GNU Affero General Public License for more details.)

[comment]: <> (You should have received a copy of the GNU Affero General Public)
[comment]: <> (License along with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# EVM Chains Info

Returns information about EVM chains.

```bash
  evm-chains-info \
    [options] \
    <target-chain>
```

This program is a dependency for the
[EVM Contracts Tools](
  https://evm-contracts-tools.humaninstrumentalityproject.org)
and the
[EVM Library](
  https://libevm.humaninstrumentalityproject.org)
(`libevm`).

This program has two reference implementation,
one in Bash using the
[Crash Bash](
  https://crash-bash.humaninstrumentalityproject.org)
library and one in Javascript using the
[Crash Javascript](
  https://crash-js.humaninstrumentalityproject.org)
library.

## Installation

The program in this source repo
can be installed from source using GNU Make.

```bash
make \
  install
```

It has officially been published on the
the uncensorable
[Ur](
  https://ur.humaninstrumentalityproject.org)
user repository and application store as
`evm-chains-info`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://github.com/themartiancompany/evmfs)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  evm-chains-info
```

A censorable HTTP Github mirror (
[`gur`](
  https://github.com/themartiancompany/gur)
of the
[universal recipe](
  https://ur.docs.humaninstrumentalityproject.org/UniversalRecipes.md)
published there is hosted on
[themartiancompany/evm-chains-info-ur](
  https://github.com/themartiancompany/evm-chains-info-ur).
Be aware it could go offline any time.

The package has also been published
on the NPM Registry as
[NPM Registry](
  https://www.npmjs.com/package/evm-chains-info)
as `evm-chains-info` and so it can be installed
from there by typing

```bash
npm \
  install \
    "evm-chains-info"
```

A mirror of the program is source is available on
The Martian Company's Github namespace on
[`themartiancompany/evm-chains-info`](
  https://github.com/themartiancompany/evm-chains-info).

# Documentation

The manual can be consulted with

```bash
man \
  evm-chains-info
```

### Documentation

LibEVM software development library
can be consulted on the
[`libevm-docs`](
  https://github.com/themartiancompany/libevm-docs)
repository's
[Github Pages](
  https://themartiancompany.github.io/libevm-docs).


#### Manuals

Manual entries for the `evm-chains-info` program
can be consulted using the `man` utility and are
automatically installed with the program.

```bash
man \
  evm-chains-info
```

The program manuals can be browsed in HTML format on
[`evm-chains-info.man.humaninstrumentalityproject.org`](
  https://evm-chains-info.man.humaninstrumentalityproject.org).

A mirror of the
[`man`](
  https://github.com/themartiancompany/evm-chains-info-man)
submodule repository containing manuals' source
code is on The Martian Company's
[Github Pages](
  https://themartiancompany.github.io/evm-chains-info-man). 


## License

EVM Chains Info is released by Pellegrino Prevete under the terms of the
[GNU Affero General Public License version 3](
  COPYING).

- [Program authors](
    AUTHORS.rst)
