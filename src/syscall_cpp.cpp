#include "../h/syscall_c.hpp"
#include "../h/syscall_cpp.hpp"


void* operator new(size_t size)
{
    return mem_alloc(size);
}

void* operator new[](size_t size)
{
    return mem_alloc(size);
}

void operator delete(void* ptr)
{
    mem_free(ptr);
}

void operator delete[](void* ptr){
    mem_free(ptr);
}

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    Thread* thread = (Thread*)arg;
    thread->run();
}

void Thread::dispatch(){
    thread_dispatch();
}

int Thread::sleep(time_t time){
    // Not implemented
    return 0;
}

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    sem_close(handle);
}

int Semaphore::wait(){
    return sem_wait(handle);
}

int Semaphore::signal(){
    return sem_signal(handle);
}

char Console::getc() {
    return ::getc();  
}

void Console::putc(char c) {
    ::putc(c);        
}

Resource::Resource(int N):N(N){
    sem=new Semaphore(0);
    mutex=new Semaphore(1);
}

void Resource::take(int num_of_instances){
    mutex->wait();
    while(num_of_instances>N){
        waiting++;
        mutex->signal();
        sem->wait();
        mutex->wait();
    }

    this->N-=num_of_instances;
    mutex->signal();
}

int Resource::give_back(int num_of_instances){
    mutex->wait();
    this->N+=num_of_instances;
    while(waiting>0){
        waiting--;
        sem->signal();
    }

    mutex->signal();
    return num_of_instances;
}