cmake_minimum_required(VERSION 3.16)

project(StellarControl VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

# Определяем имя исполняемого файла
qt_add_executable(StellarControl
    main.cpp
)

# Определяем QML-модуль с уникальным именем таргета
qt_add_qml_module(StellarControl_qml_module
    URI StellarControl.UI
    QML_FILES
        Main.qml
)

# Связываем исполняемый файл с QML-модулем
target_link_libraries(StellarControl
    PRIVATE Qt6::Quick
    PRIVATE StellarControl_qml_module
)

set_target_properties(StellarControl PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

include(GNUInstallDirs)
install(TARGETS StellarControl
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)