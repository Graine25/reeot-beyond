// Makes beyond.pkz from assets/

#include <cstdio>

#include "Package/PKChunkBuilders.h"
#include "Package/PKPackage.h"
#include "Resource/RZModelFiles.h"

using namespace PKChunkBuilders;

int main(int argc, char** argv) try {
  PKPackage pak = PKPackage();
  pak.insert(PackageRoot(0, "Beyond"));

  // Textures first, the models look for them
  pak.last().insert(EmptyLibrary(Gen_TextureLibrary, 2));
  for (const CMChunk& texture : RZModelFiles::LoadTextures(argv[1])) {
    pak.last().last().insert(texture);
  }

  pak.last().insert(EmptyLibrary(Gen_GeometryLibrary, 3));
  for (const CMChunk& model : RZModelFiles::LoadModels(argv[1])) {
    pak.last().last().insert(model);
  }

  Link(pak);
  pak.WriteToFile(argv[2], true);
  return 0;
} catch (const std::exception& error) {
  std::puts(error.what());
  return 1;
}
