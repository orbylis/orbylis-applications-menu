# orbylis-desktop-shell-v1, served by Orbylis Gala. The XML is a copy of orbylis-gala's protocol/.
wayland_scanner = find_program(dependency('wayland-scanner', native: true).get_variable(pkgconfig: 'wayland_scanner'))
protocol_file = files('orbylis-desktop-shell-v1.xml')

desktop_shell_sources = [
    custom_target(
        'orbylis-desktop-shell-v1-client-protocol.h',
        command: [wayland_scanner, 'client-header', '@INPUT@', '@OUTPUT@'],
        input: protocol_file,
        output: 'orbylis-desktop-shell-v1-client-protocol.h',
    ),
    custom_target(
        'orbylis-desktop-shell-v1-protocol.c',
        command: [wayland_scanner, 'private-code', '@INPUT@', '@OUTPUT@'],
        input: protocol_file,
        output: 'orbylis-desktop-shell-v1-protocol.c',
    ),
]

desktop_shell_dep = declare_dependency(
    dependencies: [
        meson.get_compiler('vala').find_library('orbylis-desktop-shell-client', dirs: meson.current_source_dir()),
        dependency('wayland-client'),
        dependency('gtk4-wayland'),
    ],
    include_directories: include_directories('.'),
    sources: desktop_shell_sources,
)
