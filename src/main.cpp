#include "opela/ui/application.hpp"

int main(int argc, char* argv[]) {
  return opela::ui::run_application(argc, argv,
                                    {.id = QStringLiteral("opela-launcher"),
                                     .display_name = QStringLiteral("Lanceur"),
                                     .qml_module = QStringLiteral("Opela.Launcher")});
}
