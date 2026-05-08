#ifndef CODEGEN_LLVM_H
#define CODEGEN_LLVM_H
#include "ast.h"
#include <stdio.h>
void codegen_program_llvm(Program *p, FILE *out);
#endif
