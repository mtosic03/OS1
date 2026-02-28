# 🧠 OS Kernel — RISC-V Multithreaded Kernel

A small but fully functional **multithreaded operating system kernel** with time-sharing support, implemented in C++ and RISC-V assembly. Built as a university project at the School of Electrical Engineering, University of Belgrade (ETF).

---

## 📌 About the Project

The goal of this project is to implement a **library kernel** — the kernel and user application share the same address space and are statically linked into a single executable. This is typical of **embedded systems**, where the OS and application are bundled together.

The kernel runs on the **RISC-V (RV64IMA)** architecture and is executed inside a **QEMU emulator** running on top of a stripped-down xv6 host OS. It supports:

- **Memory allocation** — custom heap allocator
- **Threads** — creation, scheduling, and context switching
- **Semaphores** — synchronization primitives
- **Time-sharing** — preemptive multitasking via timer interrupt
- **Console I/O** — async keyboard input and screen output via serial (UART)

---

## 🏗️ Architecture Overview

The kernel exposes a layered interface to user programs:

```
┌─────────────────────────────────┐
│       User Program (app.lib)    │
├─────────────────────────────────┤
│         C++ OO API              │  ← Thread, Semaphore, PeriodicThread, Console
├─────────────────────────────────┤
│           C API                 │  ← mem_alloc, thread_create, sem_wait, getc, ...
├─────────────────────────────────┤
│           ABI                   │  ← ecall-based syscall interface (via registers)
├─────────────────────────────────┤
│           KERNEL                │  ← Implemented here
├─────────────────────────────────┤
│       HW Access (hw.lib)        │  ← Timer, console, PLIC (provided)
└─────────────────────────────────┘
```

All layers are statically linked into one binary. Code **below** the thick line runs in **supervisor (privileged) mode**, while user code runs in **user mode**.

---

## 🔧 Key Components

### Memory Allocator (`MemoryAllocator`)
- Implements continuous allocation (first-fit or best-fit) on the heap
- Heap range: `HEAP_START_ADDR` to `HEAP_END_ADDR - 1`
- Allocation granularity: `MEM_BLOCK_SIZE` (64–1024 bytes)
- Exposed via `mem_alloc` / `mem_free` syscalls

### Thread Management (`Thread` / PCB)
- Each thread has its own stack and execution context
- Context saved/restored in assembly during context switches
- Synchronous dispatch via `thread_dispatch()` syscall
- Thread wrapper function ensures `thread_exit()` is called automatically

### Scheduler
- Maintains a ready queue of threads
- Default: **FIFO (FCFS)** scheduling
- Selects next thread to run on each `dispatch` or timer tick

### Semaphores (`Semaphore`)
- Classic counting semaphores
- `sem_wait` blocks the calling thread when value is 0
- `sem_signal` unblocks a waiting thread (if any)

### Interrupt Handler (Trap Routine)
- Single entry point for **all** interrupts, exceptions, and syscalls (via `stvec`)
- Distinguishes: timer interrupt, external (console) interrupt, `ecall` from user/supervisor mode
- Saves full processor context on entry, restores it on exit
- Enables **preemptive context switching** on timer tick

### Console I/O
- **Input**: Characters from keyboard are buffered in the interrupt handler; `getc()` blocks if buffer is empty
- **Output**: Characters written to `putc()` are buffered; a dedicated kernel thread drains the buffer to the UART controller
- Uses **semaphore-based synchronization** between producer/consumer threads

### Periodic Threads (`PeriodicThread`)
- Subclass of `Thread` with automatic re-activation every `period` timer ticks
- User overrides `periodicActivation()` to define the periodic task

---

## 📁 Project Structure

```
.
├── src/                    # All .cpp and .S source files
│   ├── main.cpp            # Kernel main() — initializes and launches userMain()
│   ├── MemoryAllocator.cpp
│   ├── Thread.cpp
│   ├── Scheduler.cpp
│   ├── Semaphore.cpp
│   ├── Console.cpp
│   ├── syscall_c.cpp       # C API wrappers (ecall glue)
│   ├── syscall_cpp.cpp     # C++ API class implementations
│   └── trap.S              # RISC-V trap/interrupt handler in assembly
├── inc/                    # All .h / .hpp header files
│   ├── syscall_c.hpp       # C API declarations
│   ├── syscall_cpp.hpp     # C++ API class declarations
│   └── ...
├── lib/
│   ├── hw.lib              # HW access stubs (provided)
│   ├── mem.lib             # Optional: pre-built memory allocator
│   └── console.lib         # Optional: pre-built console I/O
└── Makefile
```

---

## 🚀 How to Build and Run

### Build and run in QEMU

```bash
make qemu
```

### Build and run in debug mode (GDB)

```bash
make qemu-gdb
# Then attach GDB in CLion or terminal on the port shown
```

### Clean build artifacts

```bash
make clean
```

> **Note:** The project is built with the **RISC-V GCC cross-compiler**. `.cpp` files are compiled as C++, `.S` files as assembly. All output is linked into a single `kernel` binary for RISC-V.

---

## 🖥️ Platform Details

| Property | Value |
|----------|-------|
| Processor | RISC-V RV64IMA (64-bit, no FPU) |
| Emulator | QEMU |
| Host OS | Stripped xv6 |
| Timer frequency | 10 Hz (used for time-sharing & `time_sleep`) |
| Console | UART serial; keyboard triggers IRQ 10 via PLIC |
| Stack direction | Grows downward; `sp` must be 16-byte aligned |

---

## 📐 Syscall Interface (ABI)

Syscalls are made via the `ecall` instruction. Arguments are passed in registers:

| Register | Role |
|----------|------|
| `a0` | Syscall code |
| `a1`, `a2`, ... | Arguments (left to right) |
| `a0` | Return value |

Key syscall codes:

| Code | Function | Description |
|------|----------|-------------|
| `0x01` | `mem_alloc(size)` | Allocate heap memory |
| `0x02` | `mem_free(ptr)` | Free allocated memory |
| `0x11` | `thread_create(...)` | Create a new thread |
| `0x12` | `thread_exit()` | Terminate current thread |
| `0x13` | `thread_dispatch()` | Yield the CPU |
| `0x21` | `sem_open(handle, init)` | Create semaphore |
| `0x22` | `sem_close(handle)` | Destroy semaphore |
| `0x23` | `sem_wait(handle)` | Wait on semaphore |
| `0x24` | `sem_signal(handle)` | Signal semaphore |
| `0x31` | `time_sleep(ticks)` | Sleep for N timer ticks |
| `0x41` | `getc()` | Read char from console |
| `0x42` | `putc(char)` | Write char to console |

---

