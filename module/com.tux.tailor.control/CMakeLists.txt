cmake_minimum_required(VERSION 3.20)
project(tailord-control VERSION 1.0 LANGUAGES CXX)

find_package(ECM REQUIRED NO_MODULE)
set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH})

find_package(Qt6 6.5 REQUIRED COMPONENTS Core DBus Qml Quick)
find_package(KF6 6.0 REQUIRED COMPONENTS Kirigami)

include(ECMQmlModule)
include(GNUInstallDirs)

set(QML_FILES
    plugin/ProfileGrid.qml
    plugin/profileVisuals.js
)

ecm_add_qml_module(tailordcontrol
    URI com.tux.tailor.control
    VERSION 1.0
    GENERATE_PLUGIN_SOURCE
    QML_FILES ${QML_FILES}
)
target_include_directories(tailordcontrol PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/plugin)
target_sources(tailordcontrol PRIVATE
    plugin/TailordControl.h
    plugin/TailordControl.cpp
)
target_link_libraries(tailordcontrol PRIVATE
    Qt6::Core Qt6::DBus Qt6::Qml Qt6::Quick
    KF6::Kirigami
)

set(KDE_INSTALL_QMLDIR "${CMAKE_INSTALL_LIBDIR}/qt6/qml")
ecm_finalize_qml_module(tailordcontrol
    DESTINATION ${KDE_INSTALL_QMLDIR}
)
