--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: data/HardwareKeys.lua
--~ Description: Default key sequences sent by the bundled mouse profiles
--~ Copyright (C) 2012 Mad Catz Inc.
--~ Author: Christopher Hooks
--~ Modifications: Malaofu

--~ This program is free software; you can redistribute it and/or
--~ modify it under the terms of the GNU General Public License
--~ as published by the Free Software Foundation; either version 2
--~ of the License, or (at your option) any later version.

--~ This program is distributed in the hope that it will be useful,
--~ but WITHOUT ANY WARRANTY; without even the implied warranty of
--~ MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--~ GNU General Public License for more details.

--~ You should have received a copy of the GNU General Public License
--~ along with this program; if not, write to the Free Software
--~ Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

CyborgMMO.Data.HardwareKeys = {
	Modes = {
		"ALT-CTRL-E",
		"ALT-CTRL-F",
		"ALT-CTRL-[",
	},
	Buttons = {
		-- Mode 1
		"ALT-CTRL-NUMPAD1",
		"ALT-CTRL-NUMPAD2",
		"ALT-CTRL-NUMPAD3",
		"ALT-CTRL-NUMPAD4",
		"ALT-CTRL-NUMPAD5",
		"ALT-CTRL-NUMPAD6",
		"ALT-CTRL-NUMPAD7",
		"ALT-CTRL-NUMPAD8",
		"ALT-CTRL-NUMPAD9",
		"ALT-CTRL-NUMPAD0",
		"ALT-CTRL-1",
		"ALT-CTRL-2",
		"ALT-CTRL-3",

		-- Mode 2
		"ALT-CTRL-4",
		"ALT-CTRL-5",
		"ALT-CTRL-6",
		"ALT-CTRL-7",
		"ALT-CTRL-8",
		"ALT-CTRL-9",
		"ALT-CTRL-0",
		"ALT-CTRL-F1",
		"ALT-CTRL-F2",
		"ALT-CTRL-F3",
		"ALT-CTRL-F4",
		"ALT-CTRL-F5",
		"ALT-CTRL-F6",

		-- Mode 3
		"ALT-CTRL-F7",
		"ALT-CTRL-F8",
		"ALT-CTRL-F9",
		"ALT-CTRL-F10",
		"ALT-CTRL-F11",
		"ALT-CTRL-F12",
		"ALT-CTRL--",
		"ALT-CTRL-H",
		"ALT-CTRL-A",
		"ALT-CTRL-B",
		"ALT-CTRL-C",
		"ALT-CTRL-D",
		"ALT-CTRL-END",
	},
	Overrides = {
		esES = {
			Modes = { [3] = "ALT-CTRL-`" },
			Buttons = { [33] = "ALT-CTRL-'" },
		},
		esMX = {
			Modes = { [3] = "ALT-CTRL-´" },
			Buttons = { [33] = "ALT-CTRL-'" },
		},
		deDE = {
			Modes = { [3] = "ALT-CTRL-ü" },
			Buttons = { [33] = "ALT-CTRL-ß" },
		},
		frFR = {
			Modes = { [3] = "ALT-CTRL-^" },
			Buttons = { [33] = "ALT-CTRL-)", [35] = "ALT-CTRL-Q" },
		},
	},
}
