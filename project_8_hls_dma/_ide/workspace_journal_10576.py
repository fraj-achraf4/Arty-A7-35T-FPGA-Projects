# 2026-05-13T11:20:06.762878800
import vitis

client = vitis.create_client()
client.set_workspace(path="projet_hls_dma")

comp = client.create_hls_component(name = "fir_filter",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="fir_filter")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

