# 2026-05-14T15:31:53.088332400
import vitis

client = vitis.create_client()
client.set_workspace(path="hls_3_final")

comp = client.get_component(name="Normalize")
comp.run(operation="SYNTHESIS")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="SYNTHESIS")

comp = client.get_component(name="Classifier")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.get_component(name="Feature_Extractor")
comp.run(operation="PACKAGE")

comp = client.get_component(name="Normalize")
comp.run(operation="PACKAGE")

