# 2026-05-09T15:48:29.092272100
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_Workspaces")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../system_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.create_app_component(name="Memory_Benchmark",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_0")

status = platform.build()

comp = client.get_component(name="Memory_Benchmark")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

