# 2026-05-15T22:44:39.610658500
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis_workspaces")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../system_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0")

platform = client.get_component(name="platform")
domain = platform.get_domain(name="standalone_microblaze_0")

status = domain.set_lib(lib_name="lwip220", path="C:\Users\fraj\Vitis\2024.2\data\embeddedsw\ThirdParty\sw_services\lwip220_v1_1")

status = platform.build()

comp = client.create_app_component(name="app_3_hls",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_0")

status = platform.build()

comp = client.get_component(name="app_3_hls")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

