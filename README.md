# lazer-but-fast for iPad

An experimental iPadOS build of [shavitush/lazer-but-fast](https://github.com/shavitush/lazer-but-fast), a set of performance patches for osu!lazer.

**Status: work in progress.** Nothing has been tested on a real iPad yet, and there is no release to download. An Android build may come later.

Looking for Windows, Linux or macOS? Use the [original project](https://github.com/shavitush/lazer-but-fast/releases/latest).

This is an unofficial build. It is not affiliated with, endorsed by, or supported by ppy Pty Ltd or shavitush, and it cannot submit scores to the official osu! leaderboards.

## What's in it

| | iPad build |
| --- | --- |
| CPU, allocation and stutter patches | Included |
| Song select and storyboard patches | Included |
| Input and timing patches | Included |
| Generic "lazer" branding and free fonts | Included |
| New SDL_GPU renderer | Not included |

The game still draws through osu!'s existing Metal renderer. The new one needs two shader libraries, shaderc and SDL_shadercross, that the packages used here don't provide for iOS. It may be added later if it turns out to be measurably faster on an iPad.

The benchmarks published by the original project were measured on desktop, so don't expect the same numbers here. There are no iPad benchmarks yet.

Every patch is described in the [original README](https://github.com/shavitush/lazer-but-fast#patches).

## Test device

| | |
| --- | --- |
| Model | iPad Pro 10.5-inch, 2017 (`iPad7,4`) |
| Chip | Apple A10X Fusion |
| Memory | 4 GB |
| Display | 2224 x 1668, up to 120 Hz |
| System | iPadOS 17.7.11, not jailbroken |

This is the only iPad planned for testing right now. Results will be added here once the first build runs on it.

## Requirements

- iPadOS 15 or later.
- A way to sideload apps, such as [iloader](https://github.com/nab138/iloader) or [SideStore](https://github.com/SideStore/SideStore). No jailbreak needed.

Apps signed with a free Apple ID stop opening after 7 days until you refresh them. Deleting the app also deletes its maps, skins and scores.

The app has its own name and ID, so it is meant to install next to official osu! and keep separate data.

## Building

The [iOS workflow](.github/workflows/ios.yml) builds two unsigned IPAs on a GitHub macOS runner:

- `patched`: the iPad build described above
- `baseline`: the same osu! version without the performance patches, for comparison

To prepare the patched source yourself, with git, jq and the .NET 10 SDK installed:

```bash
mobile/prepare.sh /path/to/workdir patched
```

This downloads osu! and osu-framework at the commits the patches are based on, applies the patches, and links the two together. Building the app after that needs a Mac with Xcode.

## Repository layout

- `patches/`: the original patches, unchanged
- `mobile/patches/`: changes needed only for the iPad build
- `mobile/prepare.sh`: downloads and patches the source

## Credits

The performance work is by [shavitush](https://github.com/shavitush). As the original project states, those patches were AI-assisted. The iPad port is AI-assisted too.

Please do not report problems with this build to shavitush or ppy.

## Licence and trademark

The patches are licensed under the MIT licence ([LICENSE](LICENSE)). osu!, osu-framework and the other bundled components keep their own licences, listed in [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt) and the [original README](https://github.com/shavitush/lazer-but-fast#licence-and-trademark). Some of them, including BASS and osu-resources, allow non-commercial use only.

"osu!" and "ppy" are trademarks of ppy Pty Ltd and are not covered by the MIT licence.
