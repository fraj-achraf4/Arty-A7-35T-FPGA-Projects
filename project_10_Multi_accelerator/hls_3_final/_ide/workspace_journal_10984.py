# 2026-05-14T12:32:10.336087100
import vitis

client = vitis.create_client()
client.set_workspace(path="hls_3_final")

comp = client.create_hls_component(name = "Normalize",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="Normalize")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "Feature_Extractor",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "Classifier",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="Classifier")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.get_component(name="Normalize")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.get_component(name="Classifier")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="SYNTHESIS")

comp = client.get_component(name="Normalize")
comp.run(operation="SYNTHESIS")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="PACKAGE")

comp = client.get_component(name="Normalize")
comp.run(operation="PACKAGE")

