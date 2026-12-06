Registerer
=======

**Registerer (c) 2013-2026 Mike Bergmann**

<https://blog.mdb977.de/easily-counting-bits-for-registers/>

[![CI Linux](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-linux.yml/badge.svg)](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-linux.yml)
[![CI (Windows)](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-windows.yml/badge.svg)](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-windows.yml)
[![CI (macOS)](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-macos.yml/badge.svg)](https://github.com/MikeBergmann/Registerer/actions/workflows/ci-macos.yml)

Registerer is a Hex/Bin/Dec converter aimed at embedded developers who have to deal with hardware 
registers a lot. It's developed using the Qt Framework.

![Screenshot](./registerer.png)

**Build:**

Needs Qt 6.3 or newer and a C++20 compiler.

    cmake -B build && cmake --build build && ctest --test-dir build

**Install:**

Each tagged release (`v1.2.3`) provides, built by `.github/workflows/release.yml`:

- Windows: `Registerer-<version>-setup.exe` installer, or the portable `.zip`
- macOS: `Registerer-<version>-macos.dmg` (Apple Silicon; not signed/notarized, so right-click > Open the first time)
- Linux: `registerer_<version>_amd64.deb` (`sudo apt install ./registerer_*.deb`)

**License:**

Registerer is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 2 of the License, or (at your option) any later version.

Registerer is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more details.

You should have received a copy of the GNU General Public License along with Registerer. If not, see <http://www.gnu.org/licenses/>.


**Usage:**
(is pretty simple)

Enter a number in the number field and press Enter. Prefix the number with 0b in case you enter a binary, or 0x if you enter a hex number. CTRL-d (or the d[isplay] button) will toggle through dec-hex-bin.
	
You may show a bit-position pointer by entering the position in the pos field. CTRL-t (or the t[oggle] button) will toggle the bit at the position pointed by 'Pos'.

**Examples:**

* Convert binary 10101010 to hex:
  
  *Enter 0b10101010 into 'Number' and press CTRL-d twice.*

* Create a hex number with bit 31 set to one:

  *Enter 0x0 into 'Number' to indicate you want a hex.*
  *Enter 31 into 'Pos' and press CTRL-t (or the t button).*

* Create a binary number with bit 15 set to one:

  *Enter 0b0 into 'Number' to indicate you want a binary.*
  *Enter 15 into 'Pos' and press CTRL-t (or the t button).*
