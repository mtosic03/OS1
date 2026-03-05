#ifndef SYSCALL_C_HPP
#define SYSCALL_C_HPP

#include "../lib/hw.h"

enum CALLS
{
    MEM_ALLOC = 0x1, MEM_FREE,MEM_GET_FREE_SPACE,MEM_GET_LARGEST_FREE_BLOCK,
    THREAD_CREATE = 0x11, THREAD_EXIT, THREAD_DISPATCH,GET_THREAD_ID, THREAD_JOIN,
    SEM_OPEN = 0x21, SEM_CLOSE, SEM_WAIT, SEM_SIGNAL,
    TIME_SLEEP = 0x31,
    GETC = 0x41, PUTC
};

void* mem_alloc(size_t size);

int mem_free(void*);

size_t mem_get_free_space();

size_t mem_get_largest_free_block();

class _thread;
typedef _thread *thread_t;

int thread_create(thread_t* handle, void(*start_routine)(void*), void* arg);

int thread_exit();

void thread_dispatch();


class _sem;
typedef _sem* sem_t;

int sem_open(sem_t* handle,unsigned init);

int sem_close(sem_t handle);

int sem_wait(sem_t handle);

int sem_signal(sem_t handle);

typedef unsigned long time_t;
int time_sleep(time_t time);

const int EOF = -1;

char getc();

void putc(char c);

int getThreadId();

void join(thread_t thread);
#endif //SYSCALL_C_HPP