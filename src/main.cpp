#include <iostream>
#include <string>

#include "build_info.pb.h"
#include "math.h"
#include "version.h"

int main(int argc, char* argv[]) {
  int x = 'A';
  std::cout << x;
  std::cout << static_cast<char>(x);
  //   if (argc > 1 && std::string(argv[1]) == "--version") {
  //     std::cout << "myapp " << MYCPPPROJECT_VERSION << std::endl;
  //     return 0;
  //   }

  //   std::cout << "Hello from CppTemplateWithGTestAndProto!" << std::endl;
  //   std::cout << "Version: " << MYCPPPROJECT_VERSION << std::endl;

  //   mycppproject::proto::BuildInfo build_info;
  //   build_info.set_app_name("myapp");
  //   build_info.set_version(MYCPPPROJECT_VERSION);
  // #ifdef NDEBUG
  //   build_info.set_build_type("Release");
  // #else
  //   build_info.set_build_type("Debug");
  // #endif

  //   std::cout << "Proto build info: " << build_info.ShortDebugString() << std::endl;
  //   std::cout << "Math library demo:" << std::endl;
  //   std::cout << "5 + 3 = " << add(5, 3) << std::endl;
  //   std::cout << "5 - 3 = " << sub(5, 3) << std::endl;
  //   std::cout << "5 * 3 = " << mul(5, 3) << std::endl;
  //   std::cout << "10 / 3 = " << divide(10, 3) << std::endl;
  //   std::cout << "10 % 3 = " << mod(10, 3) << std::endl;
  //   std::string s =
  //       R"(I am write anything I want in this string literal, including "quotes" and
  //       \backslashes\.)";

  return 0;
}
