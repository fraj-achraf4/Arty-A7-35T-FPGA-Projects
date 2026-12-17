# 2026-05-13T11:17:43.782625400
import vitis

client = vitis.create_client()
client.set_workspace(path="projet_hls")

comp = client.create_hls_component(name = "fir_hls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="fir_hls")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

vitis.dispose()

