// This file is part of SymCC.
//
// SymCC is free software: you can redistribute it and/or modify it under the
// terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// SymCC is distributed in the hope that it will be useful, but WITHOUT ANY
// WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
// A PARTICULAR PURPOSE. See the GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License along with
// SymCC. If not, see <https://www.gnu.org/licenses/>.

#include <llvm/IR/LegacyPassManager.h>
#if LLVM_VERSION_MAJOR <= 15
#include <llvm/Transforms/IPO/PassManagerBuilder.h>
#endif
#include <llvm/Transforms/Scalar.h>
#include <llvm/Transforms/Scalar/Scalarizer.h>
#include "CreateGlobalArrayPass.h"
#include "SymbolizePass.h"
#include "ForceInlinePass.h"
using namespace llvm;

//
// Legacy pass registration (up to LLVM 13)
//

#if LLVM_VERSION_MAJOR <= 15

void addSymbolizeLegacyPass(const PassManagerBuilder & /* unused */,
                            legacy::PassManagerBase &PM) {
  PM.add(createScalarizerPass());
  PM.add(createLowerAtomicPass());
  PM.add(new ForceInlinePass());
  PM.add(new CreateGlobalArrayPass());
  PM.add(new SymbolizePass());
}

// Make the pass known to opt.
static RegisterPass<SymbolizePass> X("symbolize", "Symbolization Pass");
// Tell frontends to run the pass automatically.
static struct RegisterStandardPasses Y(PassManagerBuilder::EP_VectorizerStart,
                                       addSymbolizeLegacyPass);
static struct RegisterStandardPasses
    Z(PassManagerBuilder::EP_EnabledOnOptLevel0, addSymbolizeLegacyPass);

#endif

