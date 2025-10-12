//
// Created by os on 7/19/24.
//

#ifndef PROJECT_BASE_MEMORYALLOC_HPP
#define PROJECT_BASE_MEMORYALLOC_HPP

#include "../lib/hw.h"
#include "../h/MemoryAlloc.hpp"

class MemoryAlloc{
private :
    struct Chunk{
        Chunk *next;
        size_t size;
    };
    static Chunk *head;

    static size_t freeMemory;

    static size_t largestFreeBlock;

    MemoryAlloc();

    MemoryAlloc(const MemoryAlloc&) = delete;

    MemoryAlloc& operator=(const MemoryAlloc&) = delete;

    static void updateLargest();
public:
    static MemoryAlloc &getInstance();

    void* mem_alloc(size_t size);

    static int mem_free(void* mem);

    static size_t mem_get_free_space();

    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
        head = (Chunk*)memStart;
        head->next = nullptr;
        head->size = ((char*)memEnd - (char*)memStart);

        freeMemory = head->size;
        largestFreeBlock = head->size;
    };
};


#endif 
