# 2026-05-12T15:38:40.344170900
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis_workspace")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../system_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0")

platform = client.get_component(name="platform")
domain = platform.get_domain(name="standalone_microblaze_0")

status = domain.set_lib(lib_name="lwip220", path="C:\Users\fraj\Vitis\2024.2\data\embeddedsw\ThirdParty\sw_services\lwip220_v1_1")

client.delete_component(name="platform")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../system_wrapper.xsa",os = "freertos",cpu = "microblaze_0",domain_name = "freertos_microblaze_0")

domain = platform.get_domain(name="freertos_microblaze_0")

status = domain.set_lib(lib_name="lwip220", path="C:\Users\fraj\Vitis\2024.2\data\embeddedsw\ThirdParty\sw_services\lwip220_v1_1")

status = domain.set_config(option = "lib", param = "lwip220_api_mode", value = "SOCKET_API", lib_name="lwip220")

status = platform.build()

comp = client.create_app_component(name="lwip_socket",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "freertos_microblaze_0")

status = platform.build()

comp = client.get_component(name="lwip_socket")
comp.build()

status = domain.regenerate()

status = platform.build()

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

