#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    if(size==0) return nullptr;
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));

    asm volatile("ecall");

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int mem_free(void *mem) {
    if(mem==nullptr) return -1;
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    asm volatile("ecall");
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

size_t mem_get_free_space() {
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    asm volatile("ecall");
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

size_t mem_get_largest_free_block() {
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    asm volatile("ecall");
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    void *stack_space = nullptr;
    if (start_routine) {
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));

    asm volatile("ecall");

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int thread_exit() {
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    asm volatile("ecall");

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

void thread_dispatch() {
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    asm volatile("ecall");
}

int sem_open(sem_t *handle, unsigned init) {
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    asm volatile("ecall");
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int sem_close(sem_t handle) {
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    asm volatile("ecall");
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int sem_wait(sem_t handle) {
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    asm volatile("ecall");
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int sem_signal(sem_t handle) {
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    asm volatile("ecall");
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    return ret;
}

int time_sleep(time_t ms) {
    return 0;
}

char getc() {
    asm volatile("mv a0, %0" :: "r"(GETC));
    asm volatile("ecall");
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    return c;
}

void putc(char c) {
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    asm volatile("mv a0, %0" :: "r"(PUTC));
    asm volatile("ecall");
}

int getThreadId(){
    asm volatile("mv a0, %0" :: "r"(GET_THREAD_ID));
    asm volatile("ecall");
    int id;
    asm volatile("mv %[id], a0" : [id] "=r"(id));
    return id;
}

void join(thread_t thread){
    asm volatile("mv a1, %[thread]" : : [thread] "r"(thread));
    asm volatile("mv a0, %0" :: "r"(THREAD_JOIN));
    asm volatile("ecall");
}