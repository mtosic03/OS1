// #include "../../h/syscall_cpp.hpp"
// #include "../../h/syscall_c.hpp"
// #include "../../h/tcb.hpp"

// #include "printing.hpp"
// static  bool finishedA;
// static  bool finishedB;
// static  bool finishedC;


// void workerBodyA(void *args){
//     int id=getThreadId();
//     for(int i=0;i<10;i++){
//         printString("A: ");
//         printInt(id);
//         printString("\n");
//         for(int j=0;j<1000000;j++);
//         thread_dispatch();
//     }
//     finishedA=true;
// }
// void workerBodyB(void *args){
//     int id=getThreadId();
//     for(int i=0;i<10;i++){
//         printString("B: ");
//         printInt(id);
//         printString("\n");
//         for(int j=0;j<1000000;j++);
//         thread_dispatch();
//     }
//     finishedB=true;
// }
// void workerBodyC(void *args){
//     int id=getThreadId();
//     for(int i=0;i<10;i++){
//         printString("C: ");
//         printInt(id);
//         printString("\n");
//         for(int j=0;j<1000000;j++);
//         thread_dispatch();
//     }
//     finishedC=true;
// }

// void thread_id_test(){
//     thread_t threads[3];
//     thread_create(&threads[0],workerBodyA,nullptr);
//     thread_create(&threads[1],workerBodyB,nullptr);
//     thread_create(&threads[2],workerBodyC,nullptr);
//     while (!(finishedA && finishedB && finishedC)) {
//         thread_dispatch();
//     }
// }