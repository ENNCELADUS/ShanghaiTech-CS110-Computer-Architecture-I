# Lab 12

- Status: prepared
- Release: Longan Nano lab sequence
- Checkoff: during the corresponding lab session
- Source page: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/lab12.html>
- Canonical course links: see `course/links.md`

## Goals

- Set up PlatformIO as the compile environment for Longan Nano
- Patch PlatformIO with the CA1 Longan development kit so RISC-V firmware can be built
- Compile the provided starter project into `firmware.bin`
- Modify both C and RISC-V assembly code for the Longan Nano screen demo

## Local artifacts

- This `README.md` is the required local document for Lab 12.
- Keep the starter project under this folder only after PlatformIO has been patched.
- Add extra artifact directories only if they are needed for actual code, build output, or final handoff files.

## Task breakdown

1. PlatformIO setup
   - Install PlatformIO, preferably through the VSCode extension.
   - Apply the Longan development kit workaround before opening the starter project.
   - Download or reuse `lab12-longan-nano-starter.tar.gz`.
   - Build the starter project and produce `.pio/build/sipeed-longan-nano/firmware.bin`.
2. C code change
   - Modify the C code so the on-screen text `Test` becomes red when the joystick is pushed up.
3. RISC-V code change
   - Modify the RISC-V code under the starter project's `assembly/` directory so a rectangle appears on screen.

## Suggested workflow

1. Install PlatformIO and complete the CA1 Longan development kit patch.
2. Only then unpack or open the starter project under `labs/lab-12/`, using a subdirectory only if it helps keep the starter files organized.
3. Build once and save the compiler log for checkoff.
4. Implement the C screen-color behavior.
5. Implement the assembly rectangle drawing behavior.
6. Build a final `firmware.bin` and verify it on the Longan Nano board.

## Important notes

- Do not open the code template before applying the PlatformIO workaround.
- The intended PlatformIO installation path is the VSCode extension, not `pip`.
- On Ubuntu 22.04 or 24.04, install `python3-venv` first if PlatformIO reports an invalid Python installation.
- The expected build output is `<lab root>/.pio/build/sipeed-longan-nano/firmware.bin`.

## Remote WSL build environment

- Host: `richard@10.20.237.118 -p 2222`
- PlatformIO: `/home/richard/.local/bin/pio`
- PlatformIO core: `/home/richard/.platformio`
- Starter project: `/home/richard/CS110-Computer-Architecture-I/labs/lab-12/lab-longan-nano-starter`
- Task 1/2 build log: `/home/richard/CS110-Computer-Architecture-I/labs/lab-12/lab12-task1-task2-build.log`
- Task 1/2/3 build log: `/home/richard/CS110-Computer-Architecture-I/labs/lab-12/lab12-task1-task2-task3-build.log`
- Build command:

```sh
ssh -p 2222 richard@10.20.237.118
cd ~/CS110-Computer-Architecture-I/labs/lab-12/lab-longan-nano-starter
~/.local/bin/pio run
```

## Current progress

- Task 1: complete. The starter project builds successfully and produces `.pio/build/sipeed-longan-nano/firmware.bin`.
- Task 2: complete in `src/main.c`. When `JOY_UP` is pressed, the code redraws `TEST` in `RED`.
- Task 3: complete in `src/assembly/example.S`. The RISC-V `draw` function calls `LCD_DrawRectangle`.
- Combined firmware copied to the Mac at `labs/lab-12/firmware.bin`.

## Checkoff

- 1 point: Show TA the compiler log after compiling the source code.
- 1 point: Show that `Test` turns red when the joystick is pushed up.
- 1 point: Show a rectangle on screen, and show the RISC-V source code proving the rectangle was implemented in assembly rather than C.

The lab page encourages combining the C and RISC-V changes into one final `firmware.bin` and showing it to the TA once.
