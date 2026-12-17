# 2026-05-13T17:07:41.957235100
import vitis

client = vitis.create_client()
client.set_workspace(path="projet_hls_dma")

comp = client.create_hls_component(name = "fir_dma_0",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="fir_dma_0")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

vitis.dispose()

vitis.dispose()

