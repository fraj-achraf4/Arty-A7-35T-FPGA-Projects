# 2026-05-14T10:02:38.164540400
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis_workspace")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.create_app_component(name="app_rtos_hls_dma",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "freertos_microblaze_0")

status = platform.build()

comp = client.get_component(name="app_rtos_hls_dma")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

